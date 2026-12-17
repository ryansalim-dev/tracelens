import Foundation

/// User-editable classification settings (Settings → Module Classification).
public struct ClassificationSettings: Sendable, Codable, Hashable {
    /// Module names or prefixes that count as app code, in addition to the main executable.
    public var appModulePrefixes: [String]
    /// Module names or prefixes forced to 3rd-party SDK.
    public var thirdPartyModulePrefixes: [String]
    /// Exact module name → tier overrides set from a frame's context menu.
    public var moduleOverrides: [String: FrameTier]

    public init(appModulePrefixes: [String] = [], thirdPartyModulePrefixes: [String] = [], moduleOverrides: [String: FrameTier] = [:]) {
        self.appModulePrefixes = appModulePrefixes
        self.thirdPartyModulePrefixes = thirdPartyModulePrefixes
        self.moduleOverrides = moduleOverrides
    }
}

/// Assigns App / 3rd-Party / System / Unsymbolicated tiers to frames.
///
/// The binary path of each image (from `xctrace export`) decides most cases: images under
/// system or simulator-runtime paths are System, the app bundle's main executable is App, and
/// other images embedded in the app bundle are 3rd-Party unless a prefix marks them as App.
public struct FrameClassifier: Sendable {
    public var settings: ClassificationSettings
    public var mainExecutableName: String?
    private var imagesByName: [String: BinaryImage]

    public init(settings: ClassificationSettings = .init(), mainExecutableName: String?, binaryImages: [BinaryImage]) {
        self.settings = settings
        self.mainExecutableName = mainExecutableName
        var byName: [String: BinaryImage] = [:]
        for image in binaryImages { byName[image.name] = image }
        self.imagesByName = byName
    }

    private static let systemPathMarkers = [
        "/System/", "/usr/lib/", "/usr/libexec/", "/Library/Apple/", "RuntimeRoot/", "/Xcode.app/",
        "/Library/Developer/CoreSimulator/Volumes/", "/private/preboot/Cryptexes/",
    ]

    private static let knownSystemModules: Set<String> = [
        "Foundation", "CoreFoundation", "UIKitCore", "UIKit", "SwiftUI", "SwiftUICore", "AttributeGraph",
        "QuartzCore", "CoreGraphics", "CoreText", "ImageIO", "GraphicsServices", "UpdateCycle", "Combine",
        "CoreData", "AppKit", "Metal", "CoreAnimation", "WebKit", "JavaScriptCore", "Network", "CFNetwork",
        "Security", "CoreML", "Accelerate", "AVFoundation", "MapKit", "RealityKit", "SceneKit", "dyld", "dyld_sim",
        "Observation", "FrontBoardServices", "BaseBoard", "RunningBoardServices", "BackBoardServices",
    ]

    public func tier(module: String, symbol: String) -> FrameTier {
        var module = module
        if SymbolNormalizer.isAddress(symbol) {
            // "0x... (MyApp +0x...)" keeps its binary name; bare addresses have none.
            if let binary = SymbolNormalizer.binaryName(inAddressLabel: symbol) { module = binary }
            return .unsymbolicated
        }
        if module.isEmpty || module == "<unknown>" { return .system }
        if let override = settings.moduleOverrides[module] { return override }
        if settings.thirdPartyModulePrefixes.contains(where: { module.hasPrefix($0) }) { return .thirdParty }
        if module == mainExecutableName { return .app }
        if settings.appModulePrefixes.contains(where: { module.hasPrefix($0) }) { return .app }

        if let image = imagesByName[module], !image.path.isEmpty {
            if Self.systemPathMarkers.contains(where: { image.path.contains($0) }) { return .system }
            if image.path.contains(".app/") {
                if let main = mainExecutableName, module.hasPrefix(main) { return .app }
                return .thirdParty
            }
            return .thirdParty
        }
        if Self.isLikelySystemModule(module) { return .system }
        // Without a binary path, an unknown module is most likely a private Apple framework.
        return .system
    }

    /// The module an unsymbolicated frame belongs to, when the label names it.
    public func effectiveModule(module: String, symbol: String) -> String {
        SymbolNormalizer.binaryName(inAddressLabel: symbol) ?? module
    }

    public static func isLikelySystemModule(_ module: String) -> Bool {
        if knownSystemModules.contains(module) { return true }
        return module.hasPrefix("lib") && module.hasSuffix(".dylib")
            || module.hasPrefix("libswift") || module.hasPrefix("libsystem_") || module.hasPrefix("dyld")
    }

    /// Returns `tree` with tiers and normalized modules assigned to every frame. The process and
    /// thread nodes (levels 1 and 2) keep tier `.system` and an empty module.
    public func classify(_ tree: CallTreeNode) -> CallTreeNode {
        func visit(_ node: CallTreeNode, depth: Int) -> CallTreeNode {
            var copy = node
            if depth >= 2 {
                copy.moduleName = effectiveModule(module: node.moduleName, symbol: node.symbolName)
                copy.tier = tier(module: node.moduleName, symbol: node.symbolName)
            }
            copy.children = node.children.map { visit($0, depth: depth + 1) }
            return copy
        }
        return visit(tree, depth: 0)
    }
}

/// How much of a call tree is symbolicated.
public struct SymbolicationStats: Sendable, Hashable {
    public var appSymbolicatedMs: Double = 0
    public var appUnsymbolicatedMs: Double = 0
    public var symbolicatedSelfMs: Double = 0
    public var unsymbolicatedSelfMs: Double = 0
    /// Binary names seen in unsymbolicated app-bundle labels, e.g. `MyApp`.
    public var unsymbolicatedBinaries: Set<String> = []

    /// Share of app-binary frame weight that has symbol names (1 when there are no app frames).
    public var appRatio: Double {
        let total = appSymbolicatedMs + appUnsymbolicatedMs
        return total > 0 ? appSymbolicatedMs / total : 1
    }

    /// Share of sampled self time whose leaf frame has a symbol name.
    public var overallRatio: Double {
        let total = symbolicatedSelfMs + unsymbolicatedSelfMs
        return total > 0 ? symbolicatedSelfMs / total : 1
    }

    public static func compute(_ tree: CallTreeNode, appModules: Set<String>) -> SymbolicationStats {
        var stats = SymbolicationStats()
        tree.walk { node, ancestors in
            guard ancestors.count >= 2 else { return }
            if node.tier == .unsymbolicated {
                stats.unsymbolicatedSelfMs += node.selfTimeMs
                if appModules.contains(node.moduleName) {
                    stats.appUnsymbolicatedMs += node.totalTimeMs
                    stats.unsymbolicatedBinaries.insert(node.moduleName)
                }
            } else {
                stats.symbolicatedSelfMs += node.selfTimeMs
                if node.tier == .app { stats.appSymbolicatedMs += node.totalTimeMs }
            }
        }
        return stats
    }
}

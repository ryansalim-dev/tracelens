// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "TraceLens",
    platforms: [.macOS(.v26)],
    products: [
        .library(name: "TraceLensCore", targets: ["TraceLensCore"]),
    ],
    targets: [
        .target(
            name: "TraceLensCore",
            linkerSettings: [.linkedLibrary("sqlite3")]
        ),
        .testTarget(
            name: "TraceLensCoreTests",
            dependencies: ["TraceLensCore"],
            resources: [.copy("Fixtures")]
        ),
    ],
    swiftLanguageModes: [.v6]
)

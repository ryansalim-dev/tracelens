// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "TraceLens",
    platforms: [.macOS(.v26)],
    products: [
        .library(name: "TraceLensCore", targets: ["TraceLensCore"]),
        .executable(name: "tracelens", targets: ["tracelens"]),
    ],
    dependencies: [
        .package(url: "https://github.com/apple/swift-argument-parser", from: "1.6.0"),
    ],
    targets: [
        .target(
            name: "TraceLensCore",
            linkerSettings: [.linkedLibrary("sqlite3")]
        ),
        .target(
            name: "TraceLensCLI",
            dependencies: [
                "TraceLensCore",
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
            ]
        ),
        .executableTarget(
            name: "tracelens",
            dependencies: ["TraceLensCLI"]
        ),
        .testTarget(
            name: "TraceLensCoreTests",
            dependencies: ["TraceLensCore", "TraceLensCLI"],
            resources: [.copy("Fixtures")]
        ),
    ],
    swiftLanguageModes: [.v6]
)

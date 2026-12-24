// swift-tools-version: 6.4
import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "JosephDuffyWebsite",
    platforms: [
        .macOS(.v27),
    ],
    products: [
        .library(name: "Server", targets: ["Server"]),
        .executable(name: "Runner", targets: ["Runner"]),
        .executable(name: "Watcher", targets: ["Watcher"]),
    ],
    dependencies: [
        .package(url: "https://github.com/vapor/Vapor.git", from: "4.121.4"),
        .package(url: "https://github.com/elementary-swift/Elementary.git", from: "0.7.1"),
        .package(url: "https://github.com/vapor-community/vapor-elementary.git", from: "0.2.2"),
        .package(url: "https://github.com/swiftlang/swift-markdown.git", from: "0.8.0"),
        .package(url: "https://github.com/jpsim/Yams.git", from: "6.2.2"),
        .package(url: "https://github.com/nmdias/FeedKit.git", from: "10.5.0"),
        .package(url: "https://github.com/apple/swift-algorithms.git", from: "1.2.0"),
        .package(url: "https://github.com/SwiftyLab/MetaCodable.git", from: "1.6.0"),
        .package(url: "https://github.com/JosephDuffy/UseCaseMacro.git", from: "0.1.0"),
        .package(url: "https://github.com/JosephDuffy/DateMacro.git", from: "0.2.0"),
        .package(url: "https://github.com/apple/swift-collections.git", from: "1.6.0"),
        .package(
            url: "https://github.com/swiftlang/swift-subprocess.git",
            .upToNextMinor(from: "0.4.0")
        ),
        .package(url: "https://github.com/okooo5km/FSWatcher.git", from: "0.3.0"),
        .package(url: "https://github.com/swiftlang/swift-syntax", "600.0.0"..<"700.0.0"),
        .package(url: "https://github.com/swiftlang/swift-serialization.git", from: "0.1.1"),
    ],
    targets: [
        .target(
            name: "Server",
            dependencies: [
                .product(name: "Algorithms", package: "swift-algorithms"),
                .product(name: "Vapor", package: "Vapor"),
                .product(name: "Elementary", package: "Elementary"),
                .product(name: "VaporElementary", package: "vapor-elementary"),
                .product(name: "Markdown", package: "swift-markdown"),
                "MetadataMacros",
                .product(name: "Yams", package: "Yams"),
                .product(name: "FeedKit", package: "FeedKit"),
                .product(name: "XMLKit", package: "FeedKit"),
                .product(name: "MetaCodable", package: "MetaCodable"),
                .product(name: "UseCaseMacro", package: "UseCaseMacro"),
                .product(name: "DateMacro", package: "DateMacro"),
                .product(name: "OrderedCollections", package: "swift-collections"),
                .product(name: "Serialization", package: "swift-serialization"),
            ],
            swiftSettings: [.enableExperimentalFeature("Lifetimes")],
            plugins: [
                .plugin(name: "BuildMetadataPlugin"),
            ],
        ),
        .executableTarget(
            name: "Runner",
            dependencies: [
                .target(name: "Server"),
            ],
        ),
        .executableTarget(
            name: "Watcher",
            dependencies: [
                .product(name: "Subprocess", package: "swift-subprocess"),
                .product(name: "FSWatcher", package: "FSWatcher"),
            ],
        ),
        .executableTarget(
            name: "BuildMetadataGenerator",
        ),
        .plugin(
            name: "BuildMetadataPlugin",
            capability: .buildTool,
            dependencies: [
                "BuildMetadataGenerator",
            ],
        ),
        .macro(
            name: "MetadataMacros",
            dependencies: [
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
                .product(name: "SwiftDiagnostics", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxBuilder", package: "swift-syntax"),
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
            ],
        ),
        .testTarget(
            name: "ServerTests",
            dependencies: [
                .target(name: "Server"),
                .product(name: "XCTVapor", package: "vapor"),
            ],
        )
    ]
)

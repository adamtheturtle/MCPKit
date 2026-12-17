// swift-tools-version: 6.2.3
import PackageDescription

let package = Package(
    name: "MCPKit",
    platforms: [
        .macOS(.v15),
        .macCatalyst(.v18),
        .iOS(.v18),
        .watchOS(.v11),
        .tvOS(.v18),
        .visionOS(.v2)
    ],
    products: [
        .library(name: "MCPKit", targets: ["MCPKit"])
    ],
    dependencies: [
        // The official Model Context Protocol Swift SDK, which MCPKit builds on.
        .package(url: "https://github.com/modelcontextprotocol/swift-sdk.git", from: "1.0.0"),
        .package(url: "https://github.com/swiftlang/swift-docc-plugin", from: "1.4.5")
    ],
    targets: [
        .target(
            name: "MCPKit",
            dependencies: [
                .product(name: "MCP", package: "swift-sdk")
            ],
            // The MCP server is actor-based and its handlers are nonisolated `@Sendable`
            // closures, so MCPKit is written against the default (nonisolated) isolation
            // the SDK expects, under the Swift 6 language mode.
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .executableTarget(
            name: "MCPKitStdioFailureFixture",
            dependencies: ["MCPKit"],
            path: "Tests/StdioFailureFixture",
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .executableTarget(
            name: "MCPKitExample",
            dependencies: ["MCPKit"],
            path: "Examples/HostApp",
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .executableTarget(
            name: "JSONLLogAppendFixture",
            dependencies: ["MCPKit"],
            path: "Tests/JSONLLogAppendFixture",
            swiftSettings: [.swiftLanguageMode(.v6)]
        ),
        .testTarget(
            name: "MCPKitTests",
            dependencies: ["MCPKit", "MCPKitStdioFailureFixture", "JSONLLogAppendFixture"],
            swiftSettings: [.swiftLanguageMode(.v6)]
        )
    ]
)

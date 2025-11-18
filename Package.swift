// swift-tools-version:5.3

import Foundation
import PackageDescription

var sources = ["src/parser.c"]
if FileManager.default.fileExists(atPath: "src/scanner.c") {
    sources.append("src/scanner.c")
}

let package = Package(
    name: "TreeSitterOberon2",
    products: [
        .library(name: "TreeSitterOberon2", targets: ["TreeSitterOberon2"]),
    ],
    dependencies: [
        .package(name: "SwiftTreeSitter", url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.9.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterOberon2",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterOberon2Tests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterOberon2",
            ],
            path: "bindings/swift/TreeSitterOberon2Tests"
        )
    ],
    cLanguageStandard: .c11
)

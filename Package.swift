// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "TreeSitterJsonnet",
    platforms: [
        .iOS(.v14),
        .macOS(.v10_15),
    ],
    products: [
        .library(name: "TreeSitterJsonnet", targets: ["TreeSitterJsonnet"]),
        .library(name: "TreeSitterJsonnetQueries", targets: ["TreeSitterJsonnetQueries"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "TreeSitterJsonnet",
            path: ".",
            exclude: [
                "Cargo.toml",
                "LICENSE",
                "Makefile",
                "README.md",
                "binding.gyp",
                "bindings/c",
                "bindings/go",
                "bindings/node",
                "bindings/python",
                "bindings/rust",
                "grammar.js",
                "package.json",
                "pyproject.toml",
                "queries",
                "setup.py",
                "src/grammar.json",
                "src/node-types.json",
                "Tests",
                "test",
                "examples",
                ".editorconfig",
                ".gitignore",
                ".gitattributes",
            ],
            sources: [
                "src/parser.c",
                "src/scanner.c",
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .target(
            name: "TreeSitterJsonnetQueries",
            path: "queries",
            exclude: [
                "locals.scm",
            ],
            sources: [
                "Query.swift",
            ],
            resources: [
                .copy("highlights.scm"),
                .copy("folds.scm"),
            ]
        ),
        .testTarget(
            name: "TreeSitterJsonnetTests",
            dependencies: [
                "TreeSitterJsonnet",
                "TreeSitterJsonnetQueries",
            ],
            path: "Tests/TreeSitterJsonnetTests"
        ),
    ],
    cLanguageStandard: .c11
)

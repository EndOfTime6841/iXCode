// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "iXCode",
    platforms: [.iOS(.v18)],
    products: [.executable(name: "iXCode", targets: ["iXCode"])],
    dependencies: [
        .package(url: "https://github.com/simonbs/Runestone", branch: "main"),
        .package(url: "https://github.com/simonbs/treesitterlanguages", branch: "main"),
    ],

    targets: [
        .executableTarget(
            name: "iXCode",
            dependencies: [
                .product(name: "Runestone", package: "Runestone"),
                .product(name: "TreeSitterSwiftRunestone", package: "treesitterlanguages"),
                .product(name: "TreeSitterPythonRunestone", package: "treesitterlanguages"),
            ],
            path: "Sources",
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)

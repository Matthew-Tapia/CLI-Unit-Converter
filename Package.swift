// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "UnitConverter",
    dependencies: [
        .package(
            url: "https://github.com/apple/example-package-figlet",
            branch: "main"
        ),
        .package(
            url: "https://github.com/apple/swift-argument-parser",
            from: "1.0.0"
        )
    ],
    targets: [
        .target(
            name: "Core"
        ),

        .executableTarget(
            name: "UnitConverter",
            dependencies: [
                "Core",
                .product(
                    name: "Figlet",
                    package: "example-package-figlet"
                ),
                .product(
                    name: "ArgumentParser",
                    package: "swift-argument-parser"
                )
            ],
            path: "Sources/CLI"
        ),

        .testTarget(
            name: "CoreTests",
            dependencies: ["Core"]
        ),

        .testTarget(
            name: "CLITests",
            dependencies: [
                "UnitConverter",
                "Core"
            ]
        )
    ],
    swiftLanguageModes: [.v6]
)

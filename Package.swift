// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "UnitConverter",
    dependencies: [
        .package(
            url: "https://github.com/apple/example-package-figlet",
            branch: "main"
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

// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ReCaptcha",
    platforms: [
        .iOS(.v8)
    ],
    products: [
        .library(
            name: "ReCaptcha",
            targets: ["ReCaptcha"]
        ),
        .library(
            name: "ReCaptcha_RxSwift",
            targets: ["ReCaptcha_RxSwift"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/ReactiveX/RxSwift.git", .upToNextMajor(from: "6.0.0"))
    ],
    targets: [
        .target(
            name: "ReCaptcha",
            dependencies: [],
            path: "ReCaptcha",
            exclude: ["Classes/Rx"],
            sources: ["Classes"],
            resources: [
                .process("Assets")
            ]
        ),
        .target(
            name: "ReCaptcha_RxSwift",
            dependencies: [
                "ReCaptcha",
                .product(name: "RxSwift", package: "RxSwift")
            ],
            path: "ReCaptcha/Classes/Rx"
        )
    ]
)


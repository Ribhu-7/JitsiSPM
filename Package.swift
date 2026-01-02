// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "JitsiSPM",
    platforms: [
        .iOS(.v13)
    ],
    products: [
        .library(
            name: "JitsiWrapper",
            targets: ["JitsiWrapper"]
        ),
    ],
    dependencies: [
        // community WebRTC binaries (SPM) — pick a recent version that matches Jitsi's expectation
        .package(url: "https://github.com/stasel/WebRTC.git", from: "141.0.0")
    ],
    targets: [
        // local binary xcframeworks that come with the Jitsi build
        .binaryTarget(
            name: "JitsiMeetSDK",
            path: "Frameworks/JitsiMeetSDK.xcframework"
        ),
        .binaryTarget(
            name: "hermes",
            path: "Frameworks/hermes.xcframework"
        ),
        .binaryTarget(
            name: "GiphyUISDK",
            path: "Frameworks/GiphyUISDK.xcframework"
        ),

        // Swift wrapper target that links the binaries and SPM deps
        .target(
            name: "JitsiWrapper",
            dependencies: [
                "JitsiMeetSDK",
                "hermes",
                "GiphyUISDK",
                .product(name: "WebRTC", package: "WebRTC")
            ],
            path: "Sources/JitsiWrapper",
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreAudio"),
                .linkedFramework("CoreGraphics"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("VideoToolbox"),
                .linkedFramework("WebKit"),
            ]
        )
    ]
)

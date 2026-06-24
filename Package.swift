// swift-tools-version: 6.0
import PackageDescription

// Wrapper SPM package: vendors the official whisper.cpp XCFramework as a binary
// target (self-hosted in this repo's GitHub release) and bundles the default
// transcription model as a resource. Mindsprout references this package the same
// way it references Rive.
let package = Package(
    name: "WhisperKitLocal",
    platforms: [
        .iOS(.v16),
        .macOS(.v13)
    ],
    products: [
        // The raw whisper.cpp C API (module `whisper`).
        .library(name: "whisper", targets: ["whisper"]),
        // The bundled model + Swift accessor.
        .library(name: "WhisperSupport", targets: ["WhisperSupport"])
    ],
    targets: [
        .binaryTarget(
            name: "whisper",
            // Replace HyperPickle with your GitHub org/user once the release is published.
            url: "https://github.com/HyperPickle/whisper-ios/releases/download/v1.9.1/whisper.xcframework.zip",
            checksum: "5d504baa07a903a0b1f3bd55b605d9139e47b52b39fe0d999d394b4d019dd40e"
        ),
        .target(
            name: "WhisperSupport",
            dependencies: ["whisper"],
            resources: [.copy("Resources/ggml-tiny-q5_1.bin")]
        )
    ]
)

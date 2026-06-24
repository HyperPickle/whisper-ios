import Foundation

/// Locates the transcription model files this package bundles as resources.
/// The default multilingual `tiny-q5_1` model (~30.7 MB) ships here so the app
/// never has to commit large binaries — swap the model by updating this package.
public enum WhisperModels {
    /// On-disk URL of the bundled multilingual `ggml-tiny-q5_1.bin` model.
    public static var tinyQ5_1URL: URL {
        guard let url = Bundle.module.url(forResource: "ggml-tiny-q5_1", withExtension: "bin") else {
            fatalError("ggml-tiny-q5_1.bin missing from WhisperSupport resources")
        }
        return url
    }
}

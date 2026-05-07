import Vision
import CoreML
import UIKit

final class EmotionDetector {

    private let model: VNCoreMLModel

    init() {
        let config = MLModelConfiguration()
        let coreMLModel = try! MindMirrorEmotionClassifier(configuration: config).model
        self.model = try! VNCoreMLModel(for: coreMLModel)
    }

    func detect(from pixelBuffer: CVPixelBuffer, completion: @escaping (Emotion) -> Void) {

        let request = VNCoreMLRequest(model: model) { request, _ in
            guard
                let result = request.results?.first as? VNClassificationObservation
            else {
                return
            }

            let label = result.identifier
            let confidence = result.confidence

            print("ML OUTPUT →", label, confidence)

            DispatchQueue.main.async {
                let normalized = label.lowercased()

                if normalized.contains("focus") {
                    completion(.focused)
                } else if normalized.contains("stress") || normalized.contains("angry") || normalized.contains("sad") {
                    completion(.stressed)
                } else {
                    completion(.neutral)
                }
            }
        }

        let handler = VNImageRequestHandler(cvPixelBuffer: pixelBuffer, options: [:])
        try? handler.perform([request])
    }

}

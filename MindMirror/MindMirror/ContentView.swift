import SwiftUI

struct ContentView: View {

    @StateObject private var cameraManager = CameraManager()
    @State private var emotion: Emotion = .neutral
    @State private var isStudying = false

    private let detector = EmotionDetector()
    private let engine = DecisionEngine()

    var body: some View {
        ZStack {

            AnimatedBackground(color: emotion.color)

            VStack(spacing: 30) {

                Spacer()

                Text("MindMirror")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.white)

                EmotionOrb(
                    emotion: emotion,
                    session: cameraManager.session
                )

                Text(engine.message(for: emotion))
                    .foregroundColor(.white.opacity(0.9))

                Spacer()

                Button {
                    isStudying.toggle()
                } label: {
                    Text(isStudying ? "End Study Session" : "Start Studying")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(.ultraThinMaterial)
                        .cornerRadius(22)
                }
                .padding(.horizontal, 30)

                Spacer(minLength: 30)
            }
        }
        .onAppear {
            cameraManager.onFrame = { pixelBuffer in
                guard isStudying else { return }

                detector.detect(from: pixelBuffer) { detectedEmotion in
                    self.emotion = detectedEmotion
                }
            }
        }
    }
}


import SwiftUI
import AVFoundation

struct EmotionOrb: View {

    let emotion: Emotion
    let session: AVCaptureSession

    var body: some View {
        ZStack {

            CameraPreview(session: session)
                .frame(width: 250, height: 180)
                .scaleEffect(1.5)
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(emotion.color, lineWidth: 4)
                )

            Circle()
                .fill(
                    RadialGradient(
                        colors: [
                            emotion.color.opacity(0.45),
                            .clear
                        ],
                        center: .center,
                        startRadius: 20,
                        endRadius: 120
                    )
                )
        }
        .frame(width: 200, height: 200)
        .shadow(color: emotion.color.opacity(0.6), radius: 22)
    }
}

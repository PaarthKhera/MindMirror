import SwiftUI

struct EmotionDetailView: View {
    var emotion: Emotion

    var body: some View {
        VStack(spacing: 20) {
            Text(emotion.rawValue)
                .font(.largeTitle)
                .bold()

            Text("Emotion detected during study session")
                .opacity(0.7)

            Spacer()
        }
        .padding()
    }
}

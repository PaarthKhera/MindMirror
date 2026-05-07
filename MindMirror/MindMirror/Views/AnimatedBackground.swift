import SwiftUI

struct AnimatedBackground: View {
    var color: Color
    @State private var animate = false

    var body: some View {
        LinearGradient(
            colors: [color.opacity(0.8), .black],
            startPoint: animate ? .topLeading : .bottomTrailing,
            endPoint: animate ? .bottomTrailing : .topLeading
        )
        .ignoresSafeArea()
        .onAppear {
            withAnimation(.easeInOut(duration: 6).repeatForever()) {
                animate.toggle()
            }
        }
    }
}

import SwiftUI

struct WelcomeView: View {

    @State private var navigate = false

    var body: some View {
        NavigationStack {
            ZStack {

                LinearGradient(
                    colors: [.purple, .blue, .black],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 30) {

                    Spacer()

                    Image(systemName: "brain.head.profile")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 90)
                        .foregroundStyle(.white)

                    Text("Welcome to MindMirror")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundStyle(.white)
                        .multilineTextAlignment(.center)

                    Text("Understand your emotional state while studying")
                        .font(.headline)
                        .foregroundStyle(.white.opacity(0.85))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)

                    Spacer()

                    Button {
                        navigate = true
                    } label: {
                        Text("Start Studying")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(.ultraThinMaterial)
                            .cornerRadius(24)
                    }
                    .padding(.horizontal, 40)

                    Spacer(minLength: 40)
                }

                NavigationLink(
                    destination: ContentView(),
                    isActive: $navigate
                ) {
                    EmptyView()
                }
            }
        }
    }
}

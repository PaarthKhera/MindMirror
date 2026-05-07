import SwiftUI

struct CameraTestView: View {

    @StateObject private var cameraManager = CameraManager()

    var body: some View {
        ZStack {
            CameraPreview(session: cameraManager.session)
                .ignoresSafeArea()

            VStack {
                Spacer()
                Text("Camera Live")
                    .padding()
                    .background(.black.opacity(0.6))
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
        }
    }
}


import SwiftUI

struct SplashView: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.07, green: 0.18, blue: 0.36),
                    Color(red: 0.13, green: 0.45, blue: 0.66)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 18) {
                Image(systemName: "bolt.circle.fill")
                    .font(.system(size: 78))
                    .foregroundStyle(.white)

                VStack(spacing: 8) {
                    Text("MicroSkill")
                        .font(.system(size: 34, weight: .bold, design: .rounded))
                        .foregroundStyle(.white)

                    Text("Learn faster in focused micro-lessons.")
                        .font(.headline)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(.white.opacity(0.82))
                }
            }
            .padding(32)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("MicroSkill splash screen")
    }
}

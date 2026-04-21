import SwiftUI

struct HomePlaceholderView: View {
    let userName: String

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "house.fill")
                .font(.system(size: 44))
                .foregroundStyle(Color.accentColor)

            Text("Welcome, \(userName.isEmpty ? "Learner" : userName)")
                .font(.system(size: 28, weight: .bold, design: .rounded))

            Text("Iteration 1 is complete. The next step is building the Home dashboard and lesson system on top of this flow.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 24)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemBackground))
    }
}

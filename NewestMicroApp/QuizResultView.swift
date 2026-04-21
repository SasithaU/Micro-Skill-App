import SwiftUI

struct QuizResultView: View {
    let lessonTitle: String
    let isCorrect: Bool
    let hasNextLesson: Bool
    let onContinue: () -> Void

    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: isCorrect ? "checkmark.seal.fill" : "exclamationmark.triangle.fill")
                .font(.system(size: 72))
                .foregroundStyle(isCorrect ? Color.green : Color.orange)

            VStack(spacing: 10) {
                Text(isCorrect ? "Nice work" : "Almost there")
                    .font(.system(size: 30, weight: .bold, design: .rounded))

                Text(resultMessage)
                    .font(.body)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 24)
            }

            Button {
                onContinue()
            } label: {
                Text(hasNextLesson ? "Continue Learning" : "Back to Home")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.accentColor)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 18))
            }
            .padding(.horizontal, 24)

            Spacer()
        }
        .navigationTitle("Result")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemBackground))
    }

    private var resultMessage: String {
        if isCorrect {
            return "You got the key idea from \(lessonTitle). Keep the momentum going with the next lesson."
        } else {
            return "You can revisit \(lessonTitle) anytime. For now, let’s keep your learning streak moving."
        }
    }
}

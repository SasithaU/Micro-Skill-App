import SwiftUI

struct QuizView: View {
    let lesson: Lesson
    let quiz: Quiz
    let onSubmit: (Bool) -> Void

    @State private var selectedAnswerIndex: Int?

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 12) {
                    Text("Quiz")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color.accentColor)

                    Text(lesson.title)
                        .font(.title2.weight(.bold))

                    Text(quiz.question)
                        .font(.title3.weight(.semibold))
                }

                VStack(spacing: 12) {
                    ForEach(Array(quiz.options.enumerated()), id: \.offset) { index, option in
                        Button {
                            selectedAnswerIndex = index
                        } label: {
                            HStack(spacing: 12) {
                                Image(systemName: selectedAnswerIndex == index ? "largecircle.fill.circle" : "circle")
                                    .foregroundStyle(selectedAnswerIndex == index ? Color.accentColor : .secondary)

                                Text(option)
                                    .foregroundStyle(.primary)

                                Spacer()
                            }
                            .padding(16)
                            .background(
                                RoundedRectangle(cornerRadius: 18)
                                    .fill(Color(.secondarySystemBackground))
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }

                Button {
                    onSubmit(selectedAnswerIndex == quiz.correctAnswerIndex)
                } label: {
                    Text("Submit Answer")
                        .font(.headline)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(selectedAnswerIndex == nil ? Color.gray.opacity(0.3) : Color.accentColor)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 18))
                }
                .disabled(selectedAnswerIndex == nil)
            }
            .padding(24)
        }
        .background(Color(.systemBackground))
        .navigationTitle("Quiz")
        .navigationBarTitleDisplayMode(.inline)
    }
}

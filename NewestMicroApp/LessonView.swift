import SwiftUI

struct LessonView: View {
    let lesson: Lesson
    let onComplete: () -> Void
    let onStartQuiz: () -> Void

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 12) {
                    Text(lesson.category.uppercased())
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color.accentColor)

                    Text(lesson.title)
                        .font(.system(size: 30, weight: .bold, design: .rounded))

                    Text("About \(lesson.durationInMinutes) minute read")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                Text(lesson.content)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .lineSpacing(8)

                VStack(spacing: 12) {
                    Button {
                        onComplete()
                    } label: {
                        Text(lesson.isCompleted ? "Lesson Completed" : "Complete Lesson")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(lesson.isCompleted ? Color.green : Color.accentColor)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                    .disabled(lesson.isCompleted)

                    Button {
                        onStartQuiz()
                    } label: {
                        Text("Start Quiz")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color(.secondarySystemBackground))
                            .foregroundStyle(.primary)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                }
            }
            .padding(24)
        }
        .background(Color(.systemBackground))
        .navigationTitle("Lesson")
        .navigationBarTitleDisplayMode(.inline)
    }
}

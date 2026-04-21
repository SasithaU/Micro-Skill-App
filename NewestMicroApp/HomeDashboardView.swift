import SwiftUI

struct HomeDashboardView: View {
    let userName: String
    let lessons: [Lesson]
    let onSelectLesson: (UUID) -> Void

    private var nextLesson: Lesson? {
        lessons.first(where: { !$0.isCompleted }) ?? lessons.first
    }

    private var completedLessonsCount: Int {
        lessons.filter(\.isCompleted).count
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                header
                continueLearningCard
                lessonSection
            }
            .padding(24)
        }
        .background(Color(.systemGroupedBackground))
        .navigationBarTitleDisplayMode(.inline)
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Hi, \(userName.isEmpty ? "Learner" : userName)")
                .font(.system(size: 32, weight: .bold, design: .rounded))

            Text("Pick up where you left off with fast lessons that fit into your day.")
                .font(.body)
                .foregroundStyle(.secondary)

            HStack(spacing: 12) {
                statCard(title: "Completed", value: "\(completedLessonsCount)/\(lessons.count)")
                statCard(title: "Focus", value: "~1 min")
            }
        }
    }

    private var continueLearningCard: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Continue Learning")
                .font(.title3.weight(.semibold))

            if let nextLesson {
                VStack(alignment: .leading, spacing: 10) {
                    Text(nextLesson.category.uppercased())
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Color(red: 0.11, green: 0.40, blue: 0.65))

                    Text(nextLesson.title)
                        .font(.title2.weight(.bold))

                    Text(nextLesson.content)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(2)

                    Button {
                        onSelectLesson(nextLesson.id)
                    } label: {
                        Text(nextLesson.isCompleted ? "Review Lesson" : "Start Lesson")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color(red: 0.11, green: 0.40, blue: 0.65))
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                }
            } else {
                Text("Your lessons will appear here.")
                    .foregroundStyle(.secondary)
            }
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 28)
                .fill(.white)
        )
    }

    private var lessonSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Today’s Lessons")
                .font(.title3.weight(.semibold))

            ForEach(lessons) { lesson in
                Button {
                    onSelectLesson(lesson.id)
                } label: {
                    HStack(alignment: .top, spacing: 14) {
                        VStack(alignment: .leading, spacing: 8) {
                            Text(lesson.title)
                                .font(.headline)
                                .foregroundStyle(.primary)

                            Text("\(lesson.category) • \(lesson.durationInMinutes) min")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        Image(systemName: lesson.isCompleted ? "checkmark.circle.fill" : "chevron.right.circle.fill")
                            .font(.title3)
                            .foregroundStyle(lesson.isCompleted ? Color.green : Color.accentColor)
                    }
                    .padding(18)
                    .background(
                        RoundedRectangle(cornerRadius: 22)
                            .fill(.white)
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func statCard(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
            Text(value)
                .font(.headline.weight(.semibold))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(.white)
        )
    }
}

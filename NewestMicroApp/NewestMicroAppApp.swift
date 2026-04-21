import SwiftUI

@main
struct NewestMicroAppApp: App {
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @AppStorage("userName") private var userName = ""
    @AppStorage("userGoal") private var userGoal = ""
    @State private var phase: AppPhase = .splash
    @State private var lessons = Lesson.sampleData
    @State private var lessonPath: [AppRoute] = []
    private let quizzes = [
        Quiz(
            lessonID: UUID(uuidString: "11111111-1111-1111-1111-111111111111")!,
            question: "What is React mainly used for?",
            options: [
                "Building user interfaces",
                "Managing SQL databases",
                "Editing videos"
            ],
            correctAnswerIndex: 0
        ),
        Quiz(
            lessonID: UUID(uuidString: "22222222-2222-2222-2222-222222222222")!,
            question: "What is the standard Pomodoro work block?",
            options: [
                "10 minutes",
                "25 minutes",
                "60 minutes"
            ],
            correctAnswerIndex: 1
        ),
        Quiz(
            lessonID: UUID(uuidString: "33333333-3333-3333-3333-333333333333")!,
            question: "What helps recall new information more easily?",
            options: [
                "Studying only once",
                "Avoiding associations",
                "Linking it to existing knowledge"
            ],
            correctAnswerIndex: 2
        )
    ]

    var body: some Scene {
        WindowGroup {
            Group {
                switch phase {
                case .splash:
                    SplashView()
                case .onboarding:
                    OnboardingView(
                        userName: userName,
                        selectedGoal: userGoal
                    ) { name, goal in
                        completeOnboarding(name: name, goal: goal)
                    }
                case .home:
                    NavigationStack(path: $lessonPath) {
                        HomeDashboardView(
                            userName: userName,
                            lessons: lessons
                        ) { lessonID in
                            openLesson(lessonID)
                        }
                        .navigationTitle("MicroSkill")
                        .navigationDestination(for: AppRoute.self) { route in
                            switch route {
                            case .lesson(let lessonID):
                                if let lesson = lesson(for: lessonID) {
                                    LessonView(
                                        lesson: lesson,
                                        onComplete: {
                                            completeLesson(lessonID)
                                        },
                                        onStartQuiz: {
                                            openQuiz(for: lessonID)
                                        }
                                    )
                                }
                            case .quiz(let lessonID):
                                if let lesson = lesson(for: lessonID),
                                   let quiz = quiz(for: lessonID) {
                                    QuizView(
                                        lesson: lesson,
                                        quiz: quiz
                                    ) { isCorrect in
                                        openQuizResult(for: lessonID, isCorrect: isCorrect)
                                    }
                                }
                            case .quizResult(let lessonID, let isCorrect):
                                if let lesson = lesson(for: lessonID) {
                                    QuizResultView(
                                        lessonTitle: lesson.title,
                                        isCorrect: isCorrect,
                                        hasNextLesson: nextLesson(after: lessonID) != nil,
                                        onContinue: {
                                            continueAfterQuiz(for: lessonID)
                                        }
                                    )
                                }
                            }
                        }
                    }
                }
            }
            .task {
                await start()
            }
        }
    }

    @MainActor
    private func start() async {
        guard phase == .splash else { return }

        try? await Task.sleep(for: .seconds(1.5))
        phase = hasCompletedOnboarding ? .home : .onboarding
    }

    private func completeOnboarding(name: String, goal: String) {
        let trimmedName = name.trimmingCharacters(in: .whitespacesAndNewlines)

        userName = trimmedName.isEmpty ? "Learner" : trimmedName
        userGoal = goal
        hasCompletedOnboarding = true
        phase = .home
    }

    private func lesson(for lessonID: UUID) -> Lesson? {
        lessons.first(where: { $0.id == lessonID })
    }

    private func quiz(for lessonID: UUID) -> Quiz? {
        quizzes.first(where: { $0.lessonID == lessonID })
    }

    private func completeLesson(_ lessonID: UUID) {
        guard let index = lessons.firstIndex(where: { $0.id == lessonID }) else { return }
        lessons[index].isCompleted = true
    }

    private func nextLesson(after lessonID: UUID) -> Lesson? {
        guard let currentIndex = lessons.firstIndex(where: { $0.id == lessonID }) else { return nil }
        let nextIndex = lessons.index(after: currentIndex)
        guard lessons.indices.contains(nextIndex) else { return nil }
        return lessons[nextIndex]
    }

    private func openLesson(_ lessonID: UUID) {
        lessonPath.append(.lesson(lessonID))
    }

    private func openNextLesson(after lessonID: UUID) {
        guard let nextLesson = nextLesson(after: lessonID) else { return }
        lessonPath.append(.lesson(nextLesson.id))
    }

    private func openQuiz(for lessonID: UUID) {
        lessonPath.append(.quiz(lessonID))
    }

    private func openQuizResult(for lessonID: UUID, isCorrect: Bool) {
        completeLesson(lessonID)
        lessonPath.append(.quizResult(lessonID, isCorrect: isCorrect))
    }

    private func continueAfterQuiz(for lessonID: UUID) {
        if let nextLesson = nextLesson(after: lessonID) {
            lessonPath = [.lesson(nextLesson.id)]
        } else {
            lessonPath.removeAll()
        }
    }
}

private enum AppRoute: Hashable {
    case lesson(UUID)
    case quiz(UUID)
    case quizResult(UUID, isCorrect: Bool)
}

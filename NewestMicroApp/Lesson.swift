import Foundation

struct Lesson: Identifiable, Hashable {
    let id: UUID
    let title: String
    let category: String
    let durationInMinutes: Int
    let content: String
    var isCompleted: Bool

    init(
        id: UUID = UUID(),
        title: String,
        category: String,
        durationInMinutes: Int,
        content: String,
        isCompleted: Bool = false
    ) {
        self.id = id
        self.title = title
        self.category = category
        self.durationInMinutes = durationInMinutes
        self.content = content
        self.isCompleted = isCompleted
    }
}

extension Lesson {
    static let sampleData: [Lesson] = [
        Lesson(
            id: UUID(uuidString: "11111111-1111-1111-1111-111111111111")!,
            title: "Intro to React",
            category: "Tech",
            durationInMinutes: 1,
            content: "React is a JavaScript library for building user interfaces. Think in components, pass data down as props, and update views through state changes."
        ),
        Lesson(
            id: UUID(uuidString: "22222222-2222-2222-2222-222222222222")!,
            title: "Pomodoro Technique",
            category: "Productivity",
            durationInMinutes: 1,
            content: "Work in focused 25-minute sessions followed by short breaks. The structure reduces decision fatigue and makes big tasks feel more approachable."
        ),
        Lesson(
            id: UUID(uuidString: "33333333-3333-3333-3333-333333333333")!,
            title: "Memory Anchors",
            category: "General Knowledge",
            durationInMinutes: 1,
            content: "Connect a new fact to something you already know. The stronger the association, the easier it is to recall the concept later."
        )
    ]
}

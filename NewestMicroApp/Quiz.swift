import Foundation

struct Quiz: Identifiable, Hashable {
    let id: UUID
    let lessonID: UUID
    let question: String
    let options: [String]
    let correctAnswerIndex: Int

    init(
        id: UUID = UUID(),
        lessonID: UUID,
        question: String,
        options: [String],
        correctAnswerIndex: Int
    ) {
        self.id = id
        self.lessonID = lessonID
        self.question = question
        self.options = options
        self.correctAnswerIndex = correctAnswerIndex
    }
}

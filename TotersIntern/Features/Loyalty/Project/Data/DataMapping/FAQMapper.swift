import Foundation

extension FAQDTO {
    func toQuestionItem() -> QuestionItem {
        QuestionItem(
            question: question,
            answer: answer
        )
    }
}

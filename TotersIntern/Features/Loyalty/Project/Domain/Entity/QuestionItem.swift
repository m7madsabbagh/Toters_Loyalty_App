import Foundation

public struct QuestionItem: Identifiable {
    public let id = UUID()
    public let question: String
    public let answer: String
}


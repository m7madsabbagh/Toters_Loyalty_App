import Foundation

public enum OfferCategory: String, Codable, CaseIterable, Identifiable {
    case food, groceries
    public var id: String { rawValue }
    var displayName: String { self == .food ? "Food" : "Groceries" }
}

import Foundation

struct LoyaltyTierDTO: Decodable {
  let id: Int
  let points: String
  let qualifyingOrderCount: Int
  let completedOrderCount: Int
  let currentTierMessage: String
  let completionMessage: String
  let expiringMessage: String

  private enum CodingKeys: String, CodingKey {
    case id, points
    case qualifyingOrderCount = "qualifying_order_count"
    case completedOrderCount = "completed_order_count"
    case currentTierMessage = "current_tier_message"
    case completionMessage = "completion_message"
    case expiringMessage = "expiring_message"
  }
}



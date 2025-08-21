import Foundation

struct TierDTO: Decodable {
  let id: Int
  let title: String
  let image: String?
  let backgroundColor: String
  let weight: Int
  let previousTierID: Int?
  let nextTierID: Int?

  private enum CodingKeys: String, CodingKey {
    case id, title, image, weight
    case backgroundColor = "background_color"
    case previousTierID  = "previous_tier_id"
    case nextTierID      = "next_tier_id"
  }
}

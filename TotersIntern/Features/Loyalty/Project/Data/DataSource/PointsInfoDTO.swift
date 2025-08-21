
import Foundation

struct PointsInfoDTO: Decodable {
    let totalPoints: Int
    let tier: TierDTO
    let ordersCompleted: Int
    let ordersRequired: Int

}

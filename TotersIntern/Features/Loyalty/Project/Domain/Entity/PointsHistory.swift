import Foundation

enum PointsHistory {
    struct PointTransaction: Identifiable, Hashable {
        let id: Int
        let pointsAmountDisplay: String
        let type: TransactionType
        let date: Date
        let order: Order?
    }

    struct Order: Identifiable, Hashable {
        var id: Int { orderId }
        let orderId: Int
        let orderAmountDisplay: String
        let store: Store
    }
    
    struct Store: Identifiable, Hashable {
        let id: Int
        let name: String
        let imageURL: URL?
    }
    
    enum TransactionType: String, Codable {
        case earned
        case used
        case expired
        case expiringSoon = "expiring_soon"
    }
}

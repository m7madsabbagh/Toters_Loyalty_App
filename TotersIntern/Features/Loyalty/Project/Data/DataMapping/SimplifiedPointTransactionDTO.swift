import Foundation

struct SimplifiedPointTransactionDTO: Decodable {
    let points: Int
    let date: String
    
    func toDomain(type: PointsHistory.TransactionType) -> PointsHistory.PointTransaction {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d, yyyy"

        let pointsDisplay = (type == .expiringSoon) ? "\(points)" : "\(points)"
        
        return .init(
            id: Int.random(in: 1000...9999),
            pointsAmountDisplay: pointsDisplay,
            type: type,
            date: formatter.date(from: self.date) ?? Date(),
            order: nil
        )
    }
}

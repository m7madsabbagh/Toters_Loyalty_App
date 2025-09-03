import Foundation

struct RegularPointTransactionDTO: Decodable {
    let id: Int
    let points: Int
    let date: String
    let type: PointsHistory.TransactionType
    let amount: Double
    let currency: String
    let storeId: Int
    let storeName: String
    let storeImage: String
    
    func toDomain() -> PointsHistory.PointTransaction {
        let pointsDisplay = points > 0 ? "+\(points)" : "\(points)"
        
        let currencyFormatter = NumberFormatter()
        currencyFormatter.numberStyle = .currency
        currencyFormatter.currencyCode = currency
        currencyFormatter.minimumFractionDigits = 0
        currencyFormatter.maximumFractionDigits = 0
        let orderAmountDisplay = currencyFormatter.string(from: NSNumber(value: amount)) ?? "\(amount) \(currency)"

        let store = PointsHistory.Store(
            id: storeId,
            name: storeName,
            imageURL: URL(string: storeImage)
        )
        
        let order = PointsHistory.Order(
            orderId: id,
            orderAmountDisplay: orderAmountDisplay,
            store: store
        )
        
        return .init(
            id: self.id,
            pointsAmountDisplay: pointsDisplay,
            type: self.type,
            date: Formatters.transactionDateFormatter.date(from: self.date) ?? Date(),
            order: order
        )
    }
}

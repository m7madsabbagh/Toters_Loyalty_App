import SwiftUI
import TotersUICore

struct PointsHistoryRowView: View {
    let transaction: PointsHistory.PointTransaction

    private struct Constants {
        static let simplifiedDateFormat = "MMM d, yyyy"
    }
    
    private var pointsColor: Color {
        switch transaction.type {
        case .earned: return Color.Text.Brand.primary
        case .used: return Color.Text.Neutrals.primary
        case .expired: return Color.Text.Default.primary
        case .expiringSoon: return Color.Text.Warning.primary2
        }
    }
    
    private var formattedSimpleDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = Constants.simplifiedDateFormat
        return formatter.string(from: transaction.date)
    }

    private var formattedDate: String {
        Formatters.transactionDateFormatter.string(from: transaction.date)
    }

    var body: some View {
        if let order = transaction.order {
            TransactionRow(
                order: order,
                pointsAmountDisplay: transaction.pointsAmountDisplay,
                formattedDate: formattedDate,
                pointsColor: pointsColor
            )
        } else {
            ExpiryRow(
                formattedSimpleDate: formattedSimpleDate,
                pointsAmountDisplay: transaction.pointsAmountDisplay,
                pointsColor: pointsColor
            )
        }
    }
}

import SwiftUI
import TotersUICore

struct TransactionRow: View {
    let order: PointsHistory.Order
    let pointsAmountDisplay: String
    let formattedDate: String
    let pointsColor: Color

    private struct Constants {
        static let placeholderImageOpacity: Double = 0.1
        static let logoSize: CGFloat = 48
        static let logoShadowColor = Color.black.opacity(0.1)
        static let logoShadowRadius: CGFloat = 3
        static let logoShadowY: CGFloat = 2
        static let pointsSuffix = " Points"
    }

    var body: some View {
        HStack(spacing: Spacing.small) {
            AsyncImage(url: order.store.imageURL) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                Color.Background.Neutrals.secondary.opacity(Constants.placeholderImageOpacity)
            }
            .frame(width: Constants.logoSize, height: Constants.logoSize)
            .clipShape(Circle())
            .shadow(color: Constants.logoShadowColor, radius: Constants.logoShadowRadius, y: Constants.logoShadowY)

            VStack(alignment: .leading, spacing: Spacing.xxSmall) {
                Text(order.store.name)
                    .font(.system(size: FontStyle.body3.size, weight: .semibold))
                    .foregroundColor(Color.Text.Default.primary)
                Text(order.orderAmountDisplay)
                    .font(.system(size: FontStyle.body3.size, weight: .regular))
                    .foregroundStyle(Color.Text.Neutrals.store)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: Spacing.xxSmall) {
                Text(pointsAmountDisplay + Constants.pointsSuffix)
                    .font(.system(size: FontStyle.body3.size, weight: .black))
                    .foregroundStyle(pointsColor)
                Text(formattedDate)
                    .font(.system(size: FontStyle.body3.size, weight: .regular))
                    .foregroundStyle(Color.Text.Neutrals.store)
            }
        }
    }
}

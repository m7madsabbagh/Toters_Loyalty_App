import SwiftUI
import TotersUICore

struct ExpiryRow: View {
    let formattedSimpleDate: String
    let pointsAmountDisplay: String
    let pointsColor: Color

    private struct Constants {
        static let pointsSuffix = " Points"
    }
    
    var body: some View {
        HStack {
            Text(formattedSimpleDate)
                .font(.system(size: FontStyle.body3.size, weight: .semibold))
                .foregroundStyle(Color.Text.Default.primary)
            Spacer()
            Text(pointsAmountDisplay + Constants.pointsSuffix)
                .font(.system(size: FontStyle.body3.size, weight: .black))
                .foregroundStyle(pointsColor)
        }
    }
}

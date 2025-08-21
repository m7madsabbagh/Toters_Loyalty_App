import SwiftUI
import TotersUICore

struct PointsSummaryView: View {
  let userName: String
  let totalPoints: Int
  let tierName: String
  let currentTierMessage: String
  let completionMessage: String
  let expiringMessage: String

  var body: some View {
      VStack(spacing: Spacing.xxxSmall * 2) {
        Text("\(totalPoints.formatted(.number)) Points")
            .font(.title)
            .font(.h2(.black))
            .foregroundColor(Color.Text.Default.primary)
            .bold()
        
        Text(expiringMessage)
              .font(.body3(.semiBold))
            .tracking(0.2)
            .lineSpacing(0)
            .foregroundColor(Color.Text.Error.primary)
        
        Text("\(userName), your current tier is \(tierName)")
            .font(.subheadline)
            .font(.h4(.semiBold))
            .foregroundColor(Color.Text.Default.primary)
        
//        Text(currentTierMessage)
//            .font(.subheadline)
//            .font(.system(size: 18, weight: .semibold, design: .default))
//            .foregroundColor(.black)
        
        
        
    }
  }
}

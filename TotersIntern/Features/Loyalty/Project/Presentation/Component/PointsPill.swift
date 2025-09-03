import SwiftUI
import TotersUICore

struct PointsPill: View {
    let points: Int
    let tierId: String
       
       private var accent: Color {
           switch tierId {
           case "1":
               return Color.Background.Brand.primary
           case "2":
               return Color.Background.Loyalty.primary2
           default:
               return Color.gray.opacity(0.2)
           }
       }
    
    var body: some View {
        HStack(spacing: Spacing.xSmall) {
            ZStack {
                Circle()
                    .fill(accent)
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                    .frame(width: 16, height: 16)
                Image(systemName: "star.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 8, height: 8)
                    .foregroundColor(Color.Text.Default.secondary)
            }
            Text("\(NumberFormatter.localizedString(from: NSNumber(value: points), number: .decimal)) Pts")
                .font(.body3(.bold))
                .foregroundColor(Color.Text.Default.secondary)
        }
        .padding(.horizontal, Spacing.small)
        .padding(.vertical, 6)
        .background(Color.white.opacity(0.2))
        .clipShape(Capsule())
        .frame(width: 112, height: 24)
    }
}

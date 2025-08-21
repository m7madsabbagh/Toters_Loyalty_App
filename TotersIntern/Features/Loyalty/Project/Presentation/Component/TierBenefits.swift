import SwiftUI
import TotersUICore

struct TierBenefits: View {
    let tiers: [Tier]
    let currentTierName: String
    let ordersCompleted: Int
    let ordersRequired: Int

    var body: some View {
        HStack(alignment: .bottom, spacing: Spacing.large) {
            VStack(alignment: .leading, spacing: Spacing.xSmall) {
                gridTitle("Reward Points")
                gridTitle("Exclusive offers")
                gridTitle("Priority support")
            }
            .padding(.vertical, Spacing.medium)
            
            ForEach(tiers) { tier in
                let isCurrent = (ordersCompleted < ordersRequired && tier.name.lowercased() == "green")
                || (ordersCompleted >= ordersRequired && tier.name.lowercased() == "gold")
                
                TierColumn(
                    tier: tier,
                    isCurrent: isCurrent,
                    ordersCompleted: ordersCompleted,
                    ordersRequired:  ordersRequired
                )
            }
        }
        .padding(Spacing.medium)
        .background(Color.Background.Default.secondary)
        .clipShape(RoundedRectangle(cornerRadius: CornerRadius.large))
        .shadow(.card)
    }
    
    private func gridTitle(_ title: String) -> some View {
        Text(title)
            .frame(height: 48)
            .frame(maxWidth: .infinity, alignment: .leading)
            .font(.body3(.semiBold))
            .foregroundColor(Color.Text.Neutrals.primary)
    }
}


//private struct TierColumn: View {
//    let tier: Tier
//    let isCurrent: Bool
//    let ordersCompleted: Int
//    let ordersRequired: Int
//
//    private var goldBackground: Color {
//        Color.Background.Loyalty.secondary2
//    }
//    private var hasPrioritySupport: Bool {
//        tier.name.lowercased() == "gold"
//      }
//
//    var body: some View {
//        VStack(spacing: Spacing.large) {
//            
//            VStack(spacing: Spacing.xxxSmall * 2) {
//                Image(tier.iconName)
//                    .resizable()
//                    .scaledToFit()
//                    .frame(width: 32, height: 32)
//                Text(tier.displayName)
//                    .font(.body3(.semiBold))
//                    .foregroundColor(tier.color)
//            }
//
//            VStack(spacing: Spacing.xSmall) {
//                Group {
//                    Text(tier.rewardPoints)
//                        .font(.body3(.semiBold))
//                        .multilineTextAlignment(.center)
//                    
//                    // exclusive offers
//                    Image(systemName: "checkmark.circle.fill")
//                        .resizable()
//                        .frame(width: 20, height: 20)
//                        .foregroundColor(tier.color)
//                    
//                    // priority support
//                    Image(systemName: hasPrioritySupport ? "checkmark.circle.fill" : "xmark.circle.fill")
//                        .resizable()
//                        .frame(width: 20, height: 20)
//                        .foregroundColor(hasPrioritySupport ? tier.color : Color.Text.Neutrals.primary)
//                }
//                .frame(height: 48)
//            }
//        }
//        .padding(.vertical, Spacing.medium)
//        .frame(width: 96, alignment: .top)
//        .background(
//            isCurrent
//                ? (tier.name.lowercased() == "gold"
//                    ? goldBackground
//                    : tier.color.opacity(0.04))
//                : Color.clear
//        )
//        .cornerRadius(CornerRadius.medium)
//    }
//}
//
//struct TierBenefits_Previews: PreviewProvider {
//    static var previews: some View {
//        TierBenefits()
//    }
//}

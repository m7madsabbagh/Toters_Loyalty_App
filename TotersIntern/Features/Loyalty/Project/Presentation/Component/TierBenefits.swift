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



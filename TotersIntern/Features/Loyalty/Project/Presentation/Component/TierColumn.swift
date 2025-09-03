import SwiftUI
import TotersUICore

struct TierColumn: View {
    let tier: Tier
    let isCurrent: Bool
    let ordersCompleted: Int
    let ordersRequired: Int

    private var goldBackground: Color {
        Color.Background.Loyalty.secondary2
    }
    private var hasPrioritySupport: Bool {
        tier.name.lowercased() == "gold"
    }

    var body: some View {
        VStack(spacing: Spacing.large) {
            
            VStack(spacing: Spacing.xxxSmall * 2) {
                Image(tier.iconName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 32, height: 32)
                Text(tier.displayName)
                    .font(.body3(.semiBold))
                    .foregroundColor(tier.color)
            }

            VStack(spacing: Spacing.xSmall) {
                Group {
                    Text(tier.rewardPoints)
                        .font(.body3(.semiBold))
                        .multilineTextAlignment(.center)
                    
                    // exclusive offers
                    Image(systemName: "checkmark.circle.fill")
                        .resizable()
                        .frame(width: 20, height: 20)
                        .foregroundColor(tier.color)
                    
                    // priority support
                    Image(systemName: hasPrioritySupport ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .resizable()
                        .frame(width: 20, height: 20)
                        .foregroundColor(hasPrioritySupport ? tier.color : Color.Text.Neutrals.primary)
                }
                .frame(height: 48)
            }
        }
        .padding(.vertical, Spacing.medium)
        .frame(width: 96, alignment: .top)
        .background(
            isCurrent
                ? (tier.name.lowercased() == "gold"
                    ? goldBackground
                    : tier.color.opacity(0.04))
                : Color.clear
        )
        .cornerRadius(CornerRadius.medium)
    }
}

//import SwiftUI
//import TotersUICore
//
//struct TierColumn: View {
//    let tier: Tier
//    let rows: [TierBenefitRow]
//    let isCurrent: Bool
//
//    private var goldBackground: Color {
//        Color.Background.Loyalty.secondary2
//    }
//
//    var body: some View {
//        VStack(spacing: Spacing.large) {
//            // Header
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
//            // Rows
//            VStack(spacing: Spacing.xSmall) {
//                ForEach(rows.indices, id: \.self) { idx in
//                    cell(for: rows[idx], tierId: tier.id, color: tier.color)
//                        .frame(height: 48)
//                }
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
//
//    @ViewBuilder
//    private func cell(for row: TierBenefitRow, tierId: Int, color: Color) -> some View {
//        switch row {
//        case .rewardPoints(_, let values):
//            Text(values[tierId] ?? "-")
//                .font(.body3(.semiBold))
//                .multilineTextAlignment(.center)
//
//        case .benefit(_, let tierIds):
//            if tierIds.contains(tierId) {
//                Image(systemName: "checkmark.circle.fill")
//                    .foregroundColor(color)
//            } else {
//                Image(systemName: "xmark.circle.fill")
//                    .foregroundColor(.gray)
//            }
//        }
//    }
//}

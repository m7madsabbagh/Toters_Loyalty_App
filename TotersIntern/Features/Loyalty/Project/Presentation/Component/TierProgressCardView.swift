
import SwiftUI
import TotersUICore

enum TierType: String {
    case green = "Green"
    case gold = "Gold"
    
    var foregroundStyle: Color {
        switch self {
        case .green:
            return Color.Background.Brand.primary
        case .gold:
            return Color.Background.Loyalty.primary2
        }
    }
    
    var image: Image {
        switch self {
        case .green:
            Image("crown")
        case .gold:
            Image("gold crown")
        }
    }
}

struct TierProgressCardView: View {
    public let currentTierName: String
    public let ordersCompleted: Int
    public let ordersRequired: Int
    
    
    private var isGold: Bool { currentTierName.lowercased() == "gold" }
    private var ordersRemaining: Int { max(0, ordersRequired - ordersCompleted) }
    
    var body: some View {
        VStack(spacing: Spacing.xSmall) {
            VStack(spacing: Spacing.small) {
                
                HStack {
                    TierSlotView(type: .green, isUnlocked: true)
                    levelProgress
                    TierSlotView(type: .gold, isUnlocked: ordersCompleted >= ordersRequired)
                }
                .padding(.horizontal, Spacing.medium)
                .frame(maxWidth: .infinity)
                
                HStack {
                    Text(TierType.green.rawValue)
                    Spacer()
                    Text(TierType.gold.rawValue)
                }
                .padding(.horizontal, 30)
                .font(.body2(.semiBold))
                .foregroundColor(Color.Text.Neutrals.primary)
            }
            
            .padding(.vertical, Spacing.small)
            .background(Color.Background.Default.secondary)
            .cornerRadius(CornerRadius.large)
            .shadow(color: Color.black.opacity(0.08), radius: 4, x: 0, y: 2)
            
            Text(footerText)
                .font(.body2(.semiBold))
                .foregroundColor(Color.Text.Neutrals.primary)
                .multilineTextAlignment(.center)
        }
    }
    
    private func tier(_ type: TierType) -> some View {
        type.image
            .resizable()
            .scaledToFit()
            .frame(width: 24, height: 24)
            .frame(width: 40, height: 40)
            .overlay {
                Circle()
                    .strokeBorder(type.foregroundStyle, lineWidth: 3)
            }
    }
    
    private var footerText: String {
        if isGold {
            return "Complete \(ordersRequired) orders by Nov 30 to keep Gold"
        } else {
            return "Complete \(ordersRemaining) orders by Nov 30 to reach Gold"
        }
    }
    
    private var levelProgress: some View {
        HStack(spacing: 2){
            ForEach(1...ordersRequired, id: \.self) { idx in
                Image(idx <= ordersCompleted ? "check" : "dotted ellipse")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
            }
        }
    }
}



#Preview {
    TierProgressCardView(currentTierName: "Green", ordersCompleted: 10, ordersRequired: 10)
}



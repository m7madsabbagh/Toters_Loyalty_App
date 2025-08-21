
import SwiftUI
import TotersUICore

public enum HowItWorksTab: String, CaseIterable {
    case green, gold
    
    var foregroundColor: Color {
        switch self {
        case .green: return Color.Background.Brand.primary
        case .gold:  return Color.Background.Loyalty.primary2
        }
    }
    
    var backgroundColor: Color {
        switch self {
        case .green: return Color.Background.Brand.tertiary2
        case .gold:  return Color.Background.Loyalty.secondary2
        }
    }
}

public struct HowItWorksView: View {
    @State private var selectedTab: HowItWorksTab = .green

    public init() {}

    public var body: some View {
        VStack(spacing: Spacing.medium) {
            HowItWorksPicker(selectedTab: $selectedTab)
            
            ZStack {
                RoundedRectangle(cornerRadius: CornerRadius.large)
                    .fill(Color.Background.Default.secondary)
                    .shadow(.card)
                
                VStack(spacing: Spacing.xSmall) {
                    let items = selectedTab == .green ? HowItWorksData.greenItems : HowItWorksData.goldItems
                    
                    ForEach(items) { item in
                        HowItWorksRow(item: item, backgroundColor: selectedTab.backgroundColor)
                    }
                }
                .padding(Spacing.medium)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, -24)
    }
}

struct HowItWorksView_Previews: PreviewProvider {
    static var previews: some View {
        HowItWorksView()
            .previewLayout(.sizeThatFits)
    }
}


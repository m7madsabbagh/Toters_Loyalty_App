import SwiftUI
import NukeUI
import TotersUICore

public struct BenefitsCarouselView: View {
    public let benefits: [Benefit]
    @StateObject private var viewModel = PointsViewModel()
    @State private var currentIndex: Int = 0
    @State private var showOnboarding: Bool = false
    
    public var body: some View {
        VStack(alignment: .leading, spacing: Spacing.medium) {
            header
            iconsRow
        }
        .padding(.horizontal, Spacing.medium)
        .padding(.vertical, Spacing.large)
        .overlay(
            RoundedRectangle(cornerRadius: CornerRadius.xLarge)
                .stroke(Color.Border.Neutrals.primary, lineWidth: BorderWidth.small)
        )
        .sheet(isPresented: $showOnboarding) {
            OnboardingView(
                pointsInfo: viewModel.pointsInfo,
                currentIndex: $currentIndex,
                isPresented: $showOnboarding
            )
        }
    }
    
    private var header: some View {
        HStack(spacing: Spacing.xSmall) {
            Text("You’ll benefit from")
                .font(.h4(.semiBold))
                .foregroundColor(Color.Text.Default.primary)
            Spacer()
            Image(systemName: "info.circle")
                .resizable()
                .frame(width: Spacing.medium, height: Spacing.medium)
                .foregroundColor(Color.Icon.Neutrals.tertiary)
        }
    }
        
    
    
    private var iconsRow: some View {
        ScrollView(.horizontal){
            HStack(alignment: .top, spacing: Spacing.medium) {
                ForEach(Array(benefits.enumerated()), id: \.element.id) { index, benefit in
                    let isFirst = index == 0
                    let border: Color = isFirst
                    ? Color.Border.Loyalty.primary1
                    : Color.Border.Brand.primary 
                    
                    BenefitCircleView(
                        iconURL: benefit.iconURL,
                        title: benefit.title,
                        borderColor: border
                    )
                    .onTapGesture {
                        currentIndex = index
                        showOnboarding = true
                    }
                }
            }
            .fixedSize(horizontal: true, vertical: false)
        }
    }
        
}

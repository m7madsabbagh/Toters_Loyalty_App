import SwiftUI
import TotersUICore

struct PointsProgressView: View {
    @ObservedObject var viewModel: PointsViewModel
    @State private var  showGoldPopup = false
    
    var body: some View {
        ScrollView {
            VStack {
                PointsHeaderView(viewModel: viewModel)
                
                PointsSummaryView(
                    userName: "Nour",
                    totalPoints: viewModel.pointsInfo.totalPoints,
                    tierName: viewModel.pointsInfo.tier.name,
                    currentTierMessage: viewModel.pointsInfo.currentTierMessage,
                    completionMessage: viewModel.pointsInfo.completionMessage,
                    expiringMessage: viewModel.pointsInfo.expiringMessage
                )
                
                NavigationLink {
                    TierComponentView()
                        .navigationBarBackButtonHidden(true)
                } label: {
                    TierProgressCardView(
                        currentTierName: viewModel.pointsInfo.tier.name,
                        ordersCompleted: viewModel.pointsInfo.ordersCompleted,
                        ordersRequired: viewModel.pointsInfo.ordersRequired
                    )
                    
                }
                .buttonStyle(.plain)
                
                
                BenefitsCarouselView(
                    benefits: viewModel.pointsInfo.benefits
                )
                .padding(.vertical, Spacing.xLarge)
                
                
            }
            
            .padding(.horizontal, Spacing.medium)
            
            DiscountsOffersSection()
                .padding(.top, Spacing.medium)
        }
        .navigationBarBackButtonHidden(true)
        
        .sheet(isPresented: $showGoldPopup) {
            GoldTierReachedView(
                userName:    "Nour",
                tierName:    viewModel.pointsInfo.tier.name,
                onDismiss: { showGoldPopup = false }
            )
            .presentationDetents([.medium])
            .presentationDragIndicator(.visible)
        }
    }
    
}


struct PointsProgressView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            PointsProgressView(viewModel: PointsViewModel())
        }
    }
}

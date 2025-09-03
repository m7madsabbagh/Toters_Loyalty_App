
import Foundation
import SwiftUI
import TotersUICore


@MainActor
final class DiscountsOffersViewModel: ObservableObject {
    @Published var selected: OfferCategory = .food
    @Published var offers: [Offer] = []
    @Published var pointsInfo: PointsInfo? = nil
    
    private let fetchPointsUseCase: FetchPointsUseCase
    
    init(fetchPointsUseCase: FetchPointsUseCase = FetchPointsUseCaseImpl()) {
        self.fetchPointsUseCase = fetchPointsUseCase
        Task { await loadData() }
    }
    
    func loadData() async {
        let info = await fetchPointsUseCase.execute()
        pointsInfo = info
        offers = info.offers
    }
    
    var filtered: [Offer] {
        offers.filter { $0.category == selected }
    }
}


struct DiscountsOffersSection: View {
    @StateObject private var vm = DiscountsOffersViewModel()
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack{
                Text("Discounts & Offers")
                    .font(.h3(.semiBold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, Spacing.xLarge)
                
                Spacer()
                
                ZStack {
                    Circle()
                        .fill(Color.Background.Neutrals.secondary) // background circle
                        .frame(width: 32, height: 32)              // ← circle size
                    
                    Image(systemName: "arrow.right")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16, height: 16)              // ← arrow size
                        .foregroundStyle(Color.Icon.Default.primary)
                }
                .padding(.horizontal, 16)
                
            }
            
            
            CategoryPills(selected: $vm.selected)
                .padding(.horizontal, Spacing.medium)
                .animation(.easeInOut(duration: 0.2), value: vm.selected)
            
            if let info = vm.pointsInfo {
                OffersCarousel(
                    offers: vm.filtered,
                    ordersCompleted: info.ordersCompleted,
                    ordersRequired: info.ordersRequired
                )
                .padding(.vertical, 56)
            } else {
                ProgressView("Loading offers…")
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding()
            }
        }
        
    }
    
}

import Foundation
import Combine


@MainActor
final class PointsViewModel: ObservableObject{
    @Published private(set) var pointsInfo: PointsInfo = PointsInfo(offers: [],totalPoints: 0, tier: Tier(name: "", level: 0, maxLevel: 10), ordersCompleted: 12, ordersRequired: 10, currentTierMessage: "", completionMessage:  "", expiringMessage:    "", benefits: [], faqs: [], howItWorks: [:])
    
    private let fetchPointsUseCase: FetchPointsUseCase
    
    init(fetchPointsUseCase: FetchPointsUseCase = FetchPointsUseCaseImpl())
    {
        self.fetchPointsUseCase = fetchPointsUseCase
        Task {await loadPoints()}
    }
    
    func loadPoints() async
    {
        let info = await fetchPointsUseCase.execute()
            pointsInfo = info
    }
}

import Foundation
import Combine

@MainActor
public final class TierComponentViewModel: ObservableObject {
    @Published public private(set) var pointsInfo: PointsInfo

    private let fetchPointsUseCase: FetchPointsUseCase

    public init(
        fetchPointsUseCase: FetchPointsUseCase = FetchPointsUseCaseImpl()
    ) {
        self.fetchPointsUseCase = fetchPointsUseCase

        let placeholderTier = Tier(name: "Green", level: 0, maxLevel: 10)
        self.pointsInfo = PointsInfo(
            offers: [], totalPoints: 0,
            tier: placeholderTier,
            ordersCompleted: 0,
            ordersRequired: 10,
            currentTierMessage: "",
            completionMessage: "",
            expiringMessage: "",
            benefits: [],
            faqs: [],
            howItWorks: [:]
        )

        Task { await loadPoints() }
    }

    private func loadPoints() async {
        let fetched = await fetchPointsUseCase.execute()
        self.pointsInfo = fetched
    }
}

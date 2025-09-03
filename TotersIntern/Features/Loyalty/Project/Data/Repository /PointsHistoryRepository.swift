import Foundation

class PointsHistoryRepository: PointsHistoryRepositoryProtocol {
    private let service: PointsHistoryServiceProtocol

    init(service: PointsHistoryServiceProtocol) {
        self.service = service
    }

    func fetchPointsHistory(type: PointsHistoryViewModel.FilterType, page: Int) async throws -> PointsHistoryApiResponse {
        try await service.fetchPointsHistory(type: type, page: page)
    }
}

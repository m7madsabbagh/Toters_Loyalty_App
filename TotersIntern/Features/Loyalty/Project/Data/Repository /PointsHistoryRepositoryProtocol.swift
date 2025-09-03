import Foundation

protocol PointsHistoryRepositoryProtocol {
    func fetchPointsHistory(type: PointsHistoryViewModel.FilterType, page: Int) async throws -> PointsHistoryApiResponse
}

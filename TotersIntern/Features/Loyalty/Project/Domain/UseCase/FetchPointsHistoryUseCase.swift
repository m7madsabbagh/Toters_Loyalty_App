import Foundation

protocol FetchPointsHistoryUseCaseProtocol {
    func execute(type: PointsHistoryViewModel.FilterType, page: Int) async throws -> [PointsHistory.PointTransaction]
}

class FetchPointsHistoryUseCase: FetchPointsHistoryUseCaseProtocol {
    private let repository: PointsHistoryRepositoryProtocol

    init(repository: PointsHistoryRepositoryProtocol) {
        self.repository = repository
    }

    func execute(type: PointsHistoryViewModel.FilterType, page: Int) async throws -> [PointsHistory.PointTransaction] {
        let response = try await repository.fetchPointsHistory(type: type, page: page)
        
        switch response {
        case .regular(let dtos):
            return dtos.map { $0.toDomain() }
        case .simplified(let dtos):
            let transactionType: PointsHistory.TransactionType = type == .expired ? .expired : .expiringSoon
            return dtos.map { $0.toDomain(type: transactionType) }
        }
    }
}

extension FetchPointsHistoryUseCase {
    convenience init() {
        let service = MockPointsHistoryService()
        let repository = PointsHistoryRepository(service: service)
        self.init(repository: repository)
    }
}

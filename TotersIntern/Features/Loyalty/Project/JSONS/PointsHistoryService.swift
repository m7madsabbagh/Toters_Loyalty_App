import Foundation

enum PointsHistoryApiResponse {
    case regular([RegularPointTransactionDTO])
    case simplified([SimplifiedPointTransactionDTO])
}

protocol PointsHistoryServiceProtocol {
    func fetchPointsHistory(type: PointsHistoryViewModel.FilterType, page: Int) async throws -> PointsHistoryApiResponse
}

class MockPointsHistoryService: PointsHistoryServiceProtocol {
    enum MockError: Error { case fileNotFound, dataDecodingFailed }
    private let pageSize = 10

    func fetchPointsHistory(type: PointsHistoryViewModel.FilterType, page: Int) async throws -> PointsHistoryApiResponse {
        try await Task.sleep(for: .seconds(1))
        
        return try await Task.detached {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            
            switch type {
            case .all, .earned, .used:
                let fileName = "mock_regular_points"
                guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else { throw MockError.fileNotFound }
                
                let data = try Data(contentsOf: url)
                let apiResponse = try decoder.decode(RegularPointsHistoryResponseDTO.self, from: data)
                var allPoints = apiResponse.data.pointsHistory

                if type != .all {
                    allPoints = allPoints.filter { $0.type.rawValue == type.rawValue.lowercased() }
                }
                
                let startIndex = (page - 1) * self.pageSize
                guard startIndex < allPoints.count else {
                    return .regular([])
                }
                
                let endIndex = min(startIndex + self.pageSize, allPoints.count)
                let pageData = Array(allPoints[startIndex..<endIndex])
                
                return .regular(pageData)
                
            case .expired, .expiringSoon:
                let fileName = type == .expired ? "mock_expired_points" : "mock_expiring_soon_points"
                guard let url = Bundle.main.url(forResource: fileName, withExtension: "json") else { throw MockError.fileNotFound }

                let data = try Data(contentsOf: url)
                let apiResponse = try decoder.decode(SimplifiedPointsHistoryResponseDTO.self, from: data)
                let allPoints = apiResponse.data.pointsHistory
                let startIndex = (page - 1) * self.pageSize
                guard startIndex < allPoints.count else {
                    return .simplified([])
                }
                
                let endIndex = min(startIndex + self.pageSize, allPoints.count)
                let pageData = Array(allPoints[startIndex..<endIndex])

                return .simplified(pageData)
            }
        }.value
    }
}

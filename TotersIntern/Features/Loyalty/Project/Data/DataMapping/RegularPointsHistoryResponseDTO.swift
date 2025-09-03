import Foundation

struct RegularPointsHistoryResponseDTO: Decodable {
    let data: RegularPointsDataDTO
}

struct RegularPointsDataDTO: Decodable {
    let pointsHistory: [RegularPointTransactionDTO]
}

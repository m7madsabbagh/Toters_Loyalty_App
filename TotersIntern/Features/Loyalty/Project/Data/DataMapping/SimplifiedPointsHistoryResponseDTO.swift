import Foundation

struct SimplifiedPointsHistoryResponseDTO: Decodable {
    let data: SimplifiedPointsDataDTO
}

struct SimplifiedPointsDataDTO: Decodable {
    let pointsHistory: [SimplifiedPointTransactionDTO]
}

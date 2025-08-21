import Foundation

struct BackendResponseDTO: Decodable {
  let errors: Bool
  let data: BackendDataDTO
}

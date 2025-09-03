import Foundation

public struct HowItWorksDTO: Decodable {
    public let tierId: Int
    public let details: [HowItWorksDetailDTO]

    private enum CodingKeys: String, CodingKey {
        case tierId = "tier_id"
        case details
    }
}

public struct HowItWorksDetailDTO: Decodable {
    public let image: String
    public let desc: String
}

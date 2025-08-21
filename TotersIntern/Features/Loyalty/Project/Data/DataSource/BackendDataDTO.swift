import Foundation

struct BackendDataDTO: Decodable {
    let tiers: [TierDTO]
    let loyaltyTier: LoyaltyTierDTO
    let benefits: [BenefitDTO]
    let categories: [String]?
    let offers: [OfferDTO]?
    let faqs: [FAQDTO]?
    
    private enum CodingKeys: String, CodingKey {
        case tiers
        case loyaltyTier = "loyalty_tier"
        case benefits
        case categories
        case offers
        case faqs
    }
}

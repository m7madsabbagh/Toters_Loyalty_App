import Foundation

extension BackendResponseDTO {
    func toPointsInfo() -> PointsInfo {
        let loyalty = data.loyaltyTier
        let totalPoints = Int(
            loyalty.points
                .replacingOccurrences(
                    of: "[^0-9]",
                    with: "",
                    options: .regularExpression
                )
        ) ?? 0
        
        guard let tierDTO = data.tiers.first(where: { $0.id == loyalty.id }) else {
            fatalError("No TierDTO matching loyalty id \(loyalty.id)")
        }
        
        let domainTier = Tier(
            name: tierDTO.title,
            level: tierDTO.weight,
            maxLevel: loyalty.qualifyingOrderCount
        )
        
        let domainBenefits = data.benefits.map {$0.toModel()}
        let domainOffers = data.offers?.map {
            $0.toDomain(isComplete: data.loyaltyTier.completedOrderCount >= data.loyaltyTier.qualifyingOrderCount)} ?? []
        let domainFAQs = data.faqs?.map { $0.toQuestionItem() } ?? []
        let domainHowItWorks = Dictionary(
            uniqueKeysWithValues: (data.howItWorks ?? []).map { dto in
                (dto.tierId, dto.toItems())
            }
        )
        
        return PointsInfo(
            offers: domainOffers,
            totalPoints: totalPoints,
            tier: domainTier,
            ordersCompleted: loyalty.completedOrderCount,
            ordersRequired: loyalty.qualifyingOrderCount,
            currentTierMessage: loyalty.currentTierMessage,
            completionMessage: loyalty.completionMessage,
            expiringMessage: loyalty.expiringMessage,
            benefits: domainBenefits,
            faqs: domainFAQs,
            howItWorks: domainHowItWorks
        )
    }
}

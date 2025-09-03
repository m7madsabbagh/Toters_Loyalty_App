public struct PointsInfo {
    public let offers: [Offer]
    public let totalPoints: Int
    public let tier: Tier
    public let ordersCompleted: Int
    public let ordersRequired: Int
    public let currentTierMessage: String
    public let completionMessage: String
    public let expiringMessage: String
    public let benefits: [Benefit]
    public let faqs: [QuestionItem]
    public let howItWorks: [Int: [HowItWorksItem]]
}

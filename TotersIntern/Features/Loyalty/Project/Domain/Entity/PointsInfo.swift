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

    public init(
        offers: [Offer] = [],
        totalPoints: Int,
        tier: Tier,
        ordersCompleted: Int,
        ordersRequired: Int,
        currentTierMessage: String,
        completionMessage: String,
        expiringMessage: String,
        benefits: [Benefit]
    ) {
        self.offers = offers
        self.totalPoints = totalPoints
        self.tier = tier
        self.ordersCompleted = ordersCompleted
        self.ordersRequired = ordersRequired
        self.currentTierMessage = currentTierMessage
        self.completionMessage = completionMessage
        self.expiringMessage = expiringMessage
        self.benefits = benefits
    }
}

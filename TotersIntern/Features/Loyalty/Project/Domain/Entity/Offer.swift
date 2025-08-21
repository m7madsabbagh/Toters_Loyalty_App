import SwiftUI

public struct Offer: Identifiable {
    public let id: String
    public let category: OfferCategory
    public let title: String
    public let subtitle: String
    public let points: Int
    public let cta: String
    public let imageName: String?
    public let primaryColor: Color
}


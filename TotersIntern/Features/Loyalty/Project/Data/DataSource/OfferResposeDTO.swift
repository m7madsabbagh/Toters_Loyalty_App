import SwiftUI

struct OffersResponseDTO: Decodable {
    let categories: [String]
    let offers: [OfferDTO]
}

struct OfferDTO: Decodable {
    let id: String
    let tier_id: String
    let category: String
    let title: String
    let subtitle: String
    let points: Int
    let cta: String
    let image_name: String?
    let primary_color: String
    let description: String
}

extension OfferDTO {
    func toDomain(isComplete: Bool = false) -> Offer {
        Offer(
            id: id,
            tierId: tier_id,
            category: OfferCategory(rawValue: category) ?? .food,
            title: title,
            subtitle: subtitle,
            points: points,
            cta: cta,
            imageName: image_name,
            primaryColor: Color(hex: primary_color) ?? Color(red: 0/255, green: 180/255, blue: 146/255),
            description: description,
            isComplete: isComplete
        )
    }
}

extension Color {
    init?(hex: String) {
        var s = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if s.hasPrefix("#") { s.removeFirst() }
        guard s.count == 6, let v = UInt32(s, radix: 16) else { return nil }
        let r = Double((v >> 16) & 0xFF) / 255.0
        let g = Double((v >> 8) & 0xFF) / 255.0
        let b = Double(v & 0xFF) / 255.0
        self = Color(red: r, green: g, blue: b)
    }
}

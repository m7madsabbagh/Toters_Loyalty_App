

import Foundation

struct BenefitDTO: Decodable {
    let id: Int
    let title: String
    let iconURL: URL
    let onboardingTitle: String
    let onboardingDescription: String
    let onboardingImageURL: URL?
    
    enum CodingKeys: String, CodingKey {
        case id, title
        case iconURL = "icon_url"
        case onboardingTitle = "onboarding_title"
        case onboardingDescription = "onboarding_description"
        case onboardingImageURL = "onboarding_image_url"
    }
    
    func toModel() -> Benefit {
        Benefit(
            id: id,
            title: title,
            iconURL: iconURL,
            onboardingTitle: onboardingTitle,
            onboardingDescription: onboardingDescription,
            onboardingImageURL: onboardingImageURL
        )
    }
}


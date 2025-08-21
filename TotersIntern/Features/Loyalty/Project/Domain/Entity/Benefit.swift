import Foundation

public struct Benefit: Identifiable {
    public let id: Int
    public let title: String
    public let iconURL: URL
    public let onboardingTitle: String
    public let onboardingDescription: String
    public let onboardingImageURL: URL?

}

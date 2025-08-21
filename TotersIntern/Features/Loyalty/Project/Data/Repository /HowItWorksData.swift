import Foundation

public struct HowItWorksItem: Identifiable {
    public let id = UUID()
    public let imageURL: URL
    public let text: String
}

public enum HowItWorksData {
    public static let greenItems: [HowItWorksItem] = [
        HowItWorksItem(
            imageURL: URL(string: "https://icons.iconarchive.com/icons/microsoft/fluentui-emoji-flat/512/Green-Heart-Flat-icon.png")!,
            text: "As a Toters customer, you automatically enter the Green tier."
        ),
        HowItWorksItem(
            imageURL: URL(string: "https://cdn-icons-png.flaticon.com/512/10692/10692961.png")!,
            text: "You earn 60 reward points for every LBP 2,000 you spend."
        ),
        HowItWorksItem(
            imageURL: URL(string: "https://cdn-icons-png.flaticon.com/256/11137/11137678.png")!,
            text: "Complete 10 orders per month to reach Gold tier."
        )
    ]

    public static let goldItems: [HowItWorksItem] = [
        HowItWorksItem(
            imageURL: URL(string: "https://cdn-icons-png.flaticon.com/512/10692/10692961.png")!,
            text: "You earn 120 reward points for every LBP 2,000 you spend."
        ),
        HowItWorksItem(
            imageURL: URL(string: "https://img.freepik.com/premium-photo/3d-left-tilted-view-rendering-illustration-gold-trophy-with-stars-label-coated-good-award_477250-162.jpg?w=360")!,
            text: "Maintain 10 orders per month to stay Gold and unlock exclusive offers."
        )
    ]
}

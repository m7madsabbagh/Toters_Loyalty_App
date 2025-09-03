import Foundation

extension HowItWorksDetailDTO {
    func toItem() -> HowItWorksItem? {
        guard let url = URL(string: image) else { return nil }
        return HowItWorksItem(imageURL: url, text: desc)
    }
}

extension HowItWorksDTO {
    func toItems() -> [HowItWorksItem] {
        details.compactMap { $0.toItem() }
    }
}


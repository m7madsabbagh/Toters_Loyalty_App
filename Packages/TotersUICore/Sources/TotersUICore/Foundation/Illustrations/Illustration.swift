// Generated using SwiftGen — https://github.com/SwiftGen/SwiftGen

import SwiftUI

public enum Illustration : CaseIterable, Equatable, Sendable {
    case approve
    case customerSupport
    case instructions
    case itemReplacement
    case locationPermission
    case notificationPermission
    case orderPicker
    case outOfStock
    case referral
    case selectPayment
    case vote

    public var image: Image {
        switch self {
        case .approve: return Image("approve", bundle: .module)
        case .customerSupport: return Image("customer.support", bundle: .module)
        case .instructions: return Image("instructions", bundle: .module)
        case .itemReplacement: return Image("item.replacement", bundle: .module)
        case .locationPermission: return Image("location.permission", bundle: .module)
        case .notificationPermission: return Image("notification.permission", bundle: .module)
        case .orderPicker: return Image("order.picker", bundle: .module)
        case .outOfStock: return Image("out.of.stock", bundle: .module)
        case .referral: return Image("referral", bundle: .module)
        case .selectPayment: return Image("select.payment", bundle: .module)
        case .vote: return Image("vote", bundle: .module)
        }
    }
}

// Generated using SwiftGen — https://github.com/SwiftGen/SwiftGen

import SwiftUI

public enum Icon : CaseIterable, Equatable, Sendable {
    case accountCircle
    case accountFilled
    case account
    case accountPlusFilled
    case acountPlus
    case butlerFilled
    case butler
    case categoryFilled
    case category
    case homeFilled
    case home
    case ordersFilled
    case orders
    case searchFilled
    case search
    case storeFilled
    case store

    public var image: Image {
        switch self {
        case .accountCircle: return Image("account.circle", bundle: .module)
        case .accountFilled: return Image("account.filled", bundle: .module)
        case .account: return Image("account", bundle: .module)
        case .accountPlusFilled: return Image("account.plus.filled", bundle: .module)
        case .acountPlus: return Image("acount.plus", bundle: .module)
        case .butlerFilled: return Image("butler.filled", bundle: .module)
        case .butler: return Image("butler", bundle: .module)
        case .categoryFilled: return Image("category.filled", bundle: .module)
        case .category: return Image("category", bundle: .module)
        case .homeFilled: return Image("home.filled", bundle: .module)
        case .home: return Image("home", bundle: .module)
        case .ordersFilled: return Image("orders.filled", bundle: .module)
        case .orders: return Image("orders", bundle: .module)
        case .searchFilled: return Image("search.filled", bundle: .module)
        case .search: return Image("search", bundle: .module)
        case .storeFilled: return Image("store.filled", bundle: .module)
        case .store: return Image("store", bundle: .module)
        }
    }
}

import CoreFoundation
import SwiftUI

/// An enumeration representing different font styles and their corresponding sizes.
public enum FontStyle : Sendable {
    
    /// Size 50pts.
    case display1
    
    /// Size 40pts.
    case display2
    
    /// Size 30pts.
    case h1
    
    /// Size 24pts.
    case h2
    
    /// Size 20pts.
    case h3
    
    /// Size 18pts.
    case h4
    
    /// Size 16pts.
    case body1
    
    /// Size 14pts.
    case body2
    
    /// Size 12pts.
    case body3
    
    /// Size 10pts.
    case tiny
    
    /// Size 8pts.
    case micro
    
    case custom(CGFloat, Font.TextStyle)
    
    /// Returns the adjusted font size based on the current font family.
    public var size: CGFloat {
        switch self {
        case .display1:
            return 50
        case .display2:
            return 40
        case .h1:
            return 30
        case .h2:
            return 24
        case .h3:
            return 20
        case .h4:
            return 18
        case .body1:
            return 16
        case .body2:
            return 14
        case .body3:
            return 12
        case .tiny:
            return 10
        case .micro:
            return 8
        case let .custom(size, _):
            return size
        }
    }
    
    /// Returns the best `TextStyle` for dynamic scaling
    public var relativeTo: Font.TextStyle {
        switch self {
        case .display1, .display2:
            return .largeTitle
        case .h1:
            return .title
        case .h2:
            return .title2
        case .h3:
            return .title3
        case .h4:
            return .headline
        case .body1:
            return .body
        case .body2:
            return .subheadline
        case .body3:
            return .caption
        case .tiny, .micro:
            return .caption2
        case let .custom(_, textStyle):
            return textStyle
        }
    }
}

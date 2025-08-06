import CoreFoundation
import SwiftUI

/// An enumeration representing predefined shadow types.
///
/// - Source: https://www.figma.com/design/oGZSqmy9sX0eREw5c1hvWP/Customer-Library?node-id=258-17334&t=aqYcBUYgKzV3LetT-0
public enum ShadowType : Sendable {
    
    /// Shadow for card information, checkout, and account views.
    case card
    /// Shadow for home service elements.
    case service
    /// Shadow for bottom sheets and tab bars.
    case overlay
    /// Shadow for navigation bars.
    case navigation
    /// Shadow for item cards and logos.
    case item
    /// Shadow for kiosk banners.
    case banner

    /// Returns the corresponding shadow settings.
    var properties: (color: Color, radius: CGFloat, x: CGFloat, y: CGFloat) {
        switch self {
        case .card:
            return (color: Color(.Black._1000).opacity(0.05), radius: 4, x: 0, y: 0)
        case .service:
            return (color: Color(.Black._1000).opacity(0.08), radius: 10, x: 0, y: 4)
        case .overlay:
            return (color: Color(.Black._1000).opacity(0.03), radius: 10, x: 0, y: -6)
        case .navigation:
            return (color: Color(.Black._1000).opacity(0.03), radius: 10, x: 0, y: 6)
        case .item:
            return (color: Color(.Black._1000).opacity(0.08), radius: 16, x: 0, y: 2)
        case .banner:
            return (color: Color(.Black._1000).opacity(0.08), radius: 16, x: 0, y: 0)
        }
    }
}

extension View {
    /// Applies a predefined shadow style to the view.
    public func shadow(_ type: ShadowType) -> some View {
        shadow(
            color: type.properties.color,
            radius: type.properties.radius,
            x: type.properties.x,
            y: type.properties.y
        )
    }
}

import SwiftUI

/// An enumeration representing different types of linear gradients with predefined colors and orientations.
///
/// - Source: https://www.figma.com/design/oGZSqmy9sX0eREw5c1hvWP/Customer-Library?node-id=9825-17086&t=aqYcBUYgKzV3LetT-0
public enum GradientType : Sendable {
    
    case green
    case vampire
    case skeleton
    case black
    case white
    
    /// Defines the orientation of the gradient.
    public enum Orientation : Sendable {
        case horizontal
        case vertical
        
        /// The starting point of the gradient.
        var startPoint: UnitPoint {
            self == .horizontal ? .leading  : .top
        }
        
        /// The ending point of the gradient.
        var endPoint: UnitPoint {
            self == .horizontal ? .trailing  : .bottom
        }
    }
    
    /// The colors used in the gradient.
    var colors: [Color] {
        switch self {
        case .green:
            [Color(.JungleGreen._600), Color(.JungleGreen._900)]
        case .vampire:
            [Color(.RomanticVampire._600), Color(.RomanticVampire._800)]
        case .skeleton:
            [Color(.Neutral._300), Color(.Neutral._500)]
        case .black:
            [Color(.Black._600), Color(.Black._800)]
        case .white:
            [.clear, Color(.White._1000)]
        }
    }
    
    /// Creates a linear gradient from a collection of colors.
    ///
    /// - Parameters:
    ///   - orientation: The direction in which the gradient is drawn.
    ///   - flipped: If `true`, swaps the start and end points of the gradient.
    ///
    /// - Returns: A `LinearGradient` using the predefined colors.
    public func linearGradient(
        orientation: Orientation = .vertical,
        flipped: Bool = false
    ) -> LinearGradient {
        LinearGradient(
            colors: colors,
            startPoint: flipped ? orientation.endPoint : orientation.startPoint,
            endPoint: flipped ? orientation.startPoint : orientation.endPoint
        )
    }
}

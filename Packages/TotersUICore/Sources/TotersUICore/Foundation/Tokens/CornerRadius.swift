import CoreFoundation
import Foundation
/// An enumeration representing predefined corner radius values.
///
/// - Source: https://www.figma.com/design/oGZSqmy9sX0eREw5c1hvWP/Customer-Library?node-id=9786-965&t=dyMcZ6o6KVcjTAZo-0
public enum CornerRadius : Sendable {
    
    /// Radius 4 pts.
    public static let xSmall: CGFloat = 4

    /// Radius 8 pts.
    public static let small: CGFloat = 8
    
    /// Radius 12 pts.
    public static let medium: CGFloat = 12
    
    /// Radius 16 pts.
    public static let large: CGFloat = 16
    
    /// Radius 24 pts.
    public static let xLarge: CGFloat = 24
}

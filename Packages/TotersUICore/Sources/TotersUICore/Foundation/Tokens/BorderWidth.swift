import CoreFoundation

/// An enumeration representing predefined border width values
///
/// - Source: https://www.figma.com/design/oGZSqmy9sX0eREw5c1hvWP/Customer-Library?node-id=9786-965&t=dyMcZ6o6KVcjTAZo-0
public enum BorderWidth : Sendable {
    
    /// Border width 1 pt.
    public static let small: CGFloat = 1

    /// Border width 1.5 pts.
    public static let medium: CGFloat = 1.5

    /// Border width 2 pts.
    public static let large: CGFloat = 2
}

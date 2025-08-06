import SwiftUI

extension Color {
    
    /// Converts a `SwiftUI.Color` instance to a `UIKit.UIColor` instance.
    public var uiColor: UIColor {
        UIColor(self)
    }
}

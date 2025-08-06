import Factory
import SwiftUI

/// - Source: https://www.figma.com/design/oGZSqmy9sX0eREw5c1hvWP/Customer-Library?node-id=9700-22912&t=3jCl0wPIepN7xEcZ-0
public extension Font {
    
    static func font(for style: FontStyle, weight: FontWeight) -> Font {
        let fontFamily = Container.shared.fontManager().getCurrentFontFamily()
        let font = fontFamily.font(for: weight)
        let size = fontFamily.adjustedSize(for: style.size)
        return Font.custom(font, size: size, relativeTo: style.relativeTo)
    }
    
    static func display1(_ weight: FontWeight = .black) -> Font {
        font(for: .display1, weight: weight)
    }
    
    static func display2(_ weight: FontWeight = .black) -> Font {
        font(for: .display2, weight: weight)
    }
    
    static func h1(_ weight: FontWeight = .bold) -> Font {
        font(for: .h1, weight: weight)
    }
    
    static func h2(_ weight: FontWeight = .bold) -> Font {
        font(for: .h2, weight: weight)
    }
    
    static func h3(_ weight: FontWeight = .bold) -> Font {
        font(for: .h3, weight: weight)
    }
    
    static func h4(_ weight: FontWeight = .bold) -> Font {
        font(for: .h4, weight: weight)
    }
    
    static func body1(_ weight: FontWeight = .semiBold) -> Font {
        font(for: .body1, weight: weight)
    }
    
    static func body2(_ weight: FontWeight = .semiBold) -> Font {
        font(for: .body2, weight: weight)
    }
    
    static func body3(_ weight: FontWeight = .regular) -> Font {
        font(for: .body3, weight: weight)
    }
    
    static func tiny(_ weight: FontWeight = .regular) -> Font {
        font(for: .tiny, weight: weight)
    }
    
    static func micro(_ weight: FontWeight = .regular) -> Font {
        font(for: .micro, weight: weight)
    }
    
    static func custom(weight: FontWeight, size: CGFloat, relativeTo textStyle: Font.TextStyle) -> Font {
        font(for: .custom(size, textStyle), weight: weight)
    }
}

public extension Font {
    static func custom(_ font: FontConvertible, fixedSize: CGFloat) -> Font {
        return custom(font.name, fixedSize: fixedSize)
    }
    
    static func custom(
        _ font: FontConvertible,
        size: CGFloat,
        relativeTo textStyle: Font.TextStyle
    ) -> Font {
        return custom(font.name, size: size, relativeTo: textStyle)
    }
}

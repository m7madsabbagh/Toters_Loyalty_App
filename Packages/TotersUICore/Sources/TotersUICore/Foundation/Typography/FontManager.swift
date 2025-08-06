public protocol FontManagerProtocol {
    func updateFontFamily(to fontFamily: FontFamilyProtocol)
    func getCurrentFontFamily() -> FontFamilyProtocol
    func registerAllFonts()
}

public final class FontManager : FontManagerProtocol {
    
    /// The currently active font family. Defaults to `.notoSans`.
    private var fontFamily: FontFamilyProtocol = FontType.notoSans.instance

    /// Updates the current font family.
    public func updateFontFamily(to fontFamily: FontFamilyProtocol) {
        self.fontFamily = fontFamily
    }

    /// Retrieves the currently active font family.
    public func getCurrentFontFamily() -> FontFamilyProtocol {
        return fontFamily
    }
    
    /// Registers all custom fonts from every supported font type.
    public func registerAllFonts() {
        for type in FontType.allCases {
            for weight in FontWeight.allCases {
                let fontConvertible = type.instance.font(for: weight)
                fontConvertible.registerIfNeeded()
            }
        }
    }
}

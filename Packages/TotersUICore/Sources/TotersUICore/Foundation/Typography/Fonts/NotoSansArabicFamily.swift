import CoreFoundation

public struct NotoSansArabicFamily : FontFamilyProtocol {
    public func font(for weight: FontWeight) -> FontConvertible {
        let weightName = weight.rawValue
        return FontConvertible(
            name: "NotoSansArabic-\(weightName)",
            familyName: "Noto Sans Arabic",
            path: "NotoSansArabic-\(weightName).ttf"
        )
    }

    public func adjustedSize(for baseSize: CGFloat) -> CGFloat {
        return baseSize + 1
    }
}

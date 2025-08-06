import CoreFoundation

public struct IBMPlexSansArabicFamily : FontFamilyProtocol {
    public func font(for weight: FontWeight) -> FontConvertible {
        switch weight {
        case .bold, .black:
            return FontConvertible(
                name: "IBMPlexSansArabic-\(FontWeight.bold.rawValue)",
                familyName: "IBM Plex Sans Arabic",
                path: "IBMPlexSansArabic-\(FontWeight.bold.rawValue).ttf"
            )
        default:
            return FontConvertible(
                name: "IBMPlexSansArabic-\(weight.rawValue)",
                familyName: "IBM Plex Sans Arabic",
                path: "IBMPlexSansArabic-\(weight.rawValue).ttf"
            )
        }
    }

    public func adjustedSize(for baseSize: CGFloat) -> CGFloat {
        return baseSize + 1
    }
}

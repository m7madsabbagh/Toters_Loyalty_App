import CoreFoundation

public struct NotoSansFamily : FontFamilyProtocol {
    public func font(for weight: FontWeight) -> FontConvertible {
        let weightName = weight.rawValue
        return FontConvertible(
            name: "NotoSans-\(weightName)",
            familyName: "Noto Sans",
            path: "NotoSans-\(weightName).ttf"
        )
    }

    public func adjustedSize(for baseSize: CGFloat) -> CGFloat {
        return baseSize
    }
}

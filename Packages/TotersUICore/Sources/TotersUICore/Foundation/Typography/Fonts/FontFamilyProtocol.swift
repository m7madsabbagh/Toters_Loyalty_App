import CoreFoundation

public protocol FontFamilyProtocol {
    /// Returns a `FontConvertible` based on the weight
    func font(for weight: FontWeight) -> FontConvertible
    
    /// Adjusts the base font size for this font family
    func adjustedSize(for baseSize: CGFloat) -> CGFloat
}

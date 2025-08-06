/// An enumeration representing different font families available in the application.
public enum FontType : CaseIterable, Sendable {
    
    case notoSans
    case notoSansArabic
    case ibmPlexSansArabic

    /// Returns an instance of a type conforming to `FontFamilyProtocol`.
    public var instance: FontFamilyProtocol {
        switch self {
        case .notoSans:
            return NotoSansFamily()
        case .notoSansArabic:
            return NotoSansArabicFamily()
        case .ibmPlexSansArabic:
            return IBMPlexSansArabicFamily()
        }
    }
}

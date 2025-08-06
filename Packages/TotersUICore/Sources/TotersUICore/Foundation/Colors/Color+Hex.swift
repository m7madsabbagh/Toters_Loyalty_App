import SwiftUI

extension Color {
    
    /// Initializes a `Color` using a hexadecimal integer.
    public init(hex: Int, opacity: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: opacity
        )
    }

    /// Initializes a `Color` using a hexadecimal string.
    public init(hex: String, opacity: Double = 1.0, defaultColor: Color = .clear) {
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
                              .replacingOccurrences(of: "#", with: "")

        if hexSanitized.count == 3 {
            hexSanitized = hexSanitized.map { "\($0)\($0)" }.joined()
        }

        guard let hexNumber = Int(hexSanitized, radix: 16) else {
            self = defaultColor
            return
        }

        self.init(hex: hexNumber, opacity: opacity)
    }
}

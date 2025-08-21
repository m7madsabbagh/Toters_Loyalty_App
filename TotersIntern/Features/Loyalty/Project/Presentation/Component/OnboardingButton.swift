import SwiftUI
import TotersUICore

public enum OnboardingButtonStyle: Equatable {
    case green
    case gold
    case auto(ordersCompleted: Int, ordersRequired: Int)
    private var resolvedTone: Tone {
        switch self {
        case .green: return .green
        case .gold:  return .gold
        case .auto(let completed, let required):
            return (required > 0 && completed >= required) ? .gold : .green
        }
    }
    public var backgroundColor: Color { resolvedTone.brand }
    public var lightBackground: Color { resolvedTone.light }
    public var foregroundColor: Color { Color.Text.Default.secondary }
    
    private enum Tone {
        case green, gold
        
        var brand: Color {
            switch self {
            case .green: return Color.Background.Brand.primary
            case .gold:  return Color.Background.Loyalty.primary2
            }
        }
        
        var light: Color {
            switch self {
            case .green: return Color.Background.Brand.tertiary2
            case .gold:  return Color.Background.Loyalty.secondary2
            }
        }
    }
}

public struct OnboardingButton: View {
    public let title: String
    public let style: OnboardingButtonStyle
    public let action: () -> Void
    public var height: CGFloat
    public var cornerRadius: CGFloat
    
    public init(
        _ title: String,
        style: OnboardingButtonStyle = .green,
        height: CGFloat = 44,
        cornerRadius: CGFloat = CornerRadius.small,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.style = style
        self.action = action
        self.height = height
        self.cornerRadius = cornerRadius
    }
    
    public var body: some View {
        Button(action: action) {
            Text(title)
                .font(.body2(.semiBold))
                .frame(maxWidth: .infinity)
                .frame(height: height)
        }
        .background(style.backgroundColor)
        .foregroundColor(style.foregroundColor)
        .cornerRadius(cornerRadius)
    }
}

public extension OnboardingButtonStyle {
    static func auto(from points: PointsInfo) -> OnboardingButtonStyle {
        .auto(
            ordersCompleted: points.ordersCompleted,
            ordersRequired: points.ordersRequired
        )
    }
}

import SwiftUI
import TotersUICore

struct FilterButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    private struct Constants {
        static let expiringSoonTitle = "Expiring soon"
        static let expiringSoonIcon = "exclamationmark.circle"
        static let buttonHeight: CGFloat = 36
        static let selectedBackgroundOpacity: Double = 0.1
        static let shadowColor = Color.black.opacity(0.05)
        static let shadowRadius: CGFloat = 2
        static let shadowY: CGFloat = 2
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: Spacing.xxSmall) {
                if title == Constants.expiringSoonTitle {
                    Image(systemName: Constants.expiringSoonIcon)
                        .font(.system(size: FontStyle.body2.size, weight: .medium))
                        .foregroundStyle(isSelected ? Color.Icon.Brand.primary : Color.Icon.Rating.primary1)
                }
                Text(title)
                    .font(.system(size: FontStyle.body2.size, weight: .medium))
            }
            .padding(.horizontal, Spacing.small)
            .frame(height: Constants.buttonHeight)
            .foregroundStyle(isSelected ? Color.Text.Brand.primary : Color.Text.Default.primary)
            .background(
                RoundedRectangle(cornerRadius: CornerRadius.medium)
                    .fill(isSelected ? Color.Background.Brand.secondary : Color.Background.Default.secondary)
                    .overlay(
                        RoundedRectangle(cornerRadius: CornerRadius.medium)
                            .strokeBorder(isSelected ? Color.Border.Brand.primary : Color.Border.Neutrals.primary, lineWidth: 1)
                    )
            )
            .shadow(
                color: Constants.shadowColor,
                radius: Constants.shadowRadius,
                y: Constants.shadowY
            )
        }
    }
}

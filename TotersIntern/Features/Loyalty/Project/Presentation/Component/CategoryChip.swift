import SwiftUI
import TotersUICore

struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.body2(.semiBold))
                .padding(.horizontal, Spacing.medium)
                .frame(height: 36)
                .background(
                    Capsule().fill(
                        isSelected
                        ? Color.Neutral._200
                        : Color.Background.Default.secondary
                    )
                )
                .overlay(
                    RoundedRectangle(cornerRadius: CornerRadius.medium, style: .continuous)
                        .stroke(Color.Border.Neutrals.primary, lineWidth: BorderWidth.small)
                )
                .foregroundColor(Color.Text.Default.primary)
                .contentShape(Capsule())
                
        }
        .buttonStyle(.plain)
       
    }
        
}

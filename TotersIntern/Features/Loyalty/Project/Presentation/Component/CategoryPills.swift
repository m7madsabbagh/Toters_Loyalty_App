import SwiftUI
import TotersUICore

struct CategoryPills: View {
    @Binding var selected: OfferCategory

    var body: some View {
        HStack(spacing: Spacing.xSmall) {
            pill(.food)
            pill(.groceries)
        }
        .padding(.horizontal, Spacing.medium)
    }

    @ViewBuilder
    private func pill(_ cat: OfferCategory) -> some View {
        CategoryChip(
            title: cat.displayName,
            isSelected: selected == cat,
            action: { selected = cat }
        )
        .id(cat.rawValue)
    }
}

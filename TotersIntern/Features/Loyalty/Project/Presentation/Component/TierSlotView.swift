

import SwiftUI

struct TierSlotView: View {
    let type: TierType
    let isUnlocked: Bool

    var body: some View {
        type.image
            .resizable()
            .scaledToFit()
            .frame(width: 24, height: 24)
            .opacity(isUnlocked ? 1.0 : 0.5)
            .frame(width: 40, height: 40)
            .overlay(
                Circle()
                    .strokeBorder(type.foregroundStyle, lineWidth: 3)
                    .opacity(isUnlocked ? 1.0 : 0.4)
            )
    }
}

struct TierSlotView_Previews: PreviewProvider {
    static var previews: some View {
        HStack(spacing: 20) {
            TierSlotView(type: .gold, isUnlocked: true)
            TierSlotView(type: .gold,  isUnlocked: false)
        }
        .padding()
        .previewLayout(.sizeThatFits)
    }
}

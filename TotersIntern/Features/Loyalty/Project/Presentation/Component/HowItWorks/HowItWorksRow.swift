import SwiftUI
import NukeUI
import TotersUICore

struct HowItWorksRow: View {
    let item: HowItWorksItem
    let backgroundColor: Color
    
    var body: some View {
        HStack(spacing: Spacing.xSmall) {
            ZStack {
                RoundedRectangle(cornerRadius: CornerRadius.medium)
                    .fill(backgroundColor)
                    .frame(width: 60, height: 60)
                
                LazyImage(url: item.imageURL) { state in
                    if let image = state.image {
                        image
                            .resizable()
                            .scaledToFit()
                    } else if state.error != nil {
                        Color.Background.Neutrals.secondary
                    } else {
                        ProgressView()
                    }
                }
                .frame(width: 40, height: 40)
            }
            
            Text(item.text)
                .font(.body3(.regular))
        }
        .padding(Spacing.small)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(white: 0.96).cornerRadius(CornerRadius.medium))
    }
}

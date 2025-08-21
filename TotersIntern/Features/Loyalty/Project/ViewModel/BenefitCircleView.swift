
import SwiftUI
import NukeUI
import TotersUICore

struct BenefitCircleView: View {
    let iconURL: URL
    let title: String
    let borderColor: Color
    
    var body: some View {
        VStack(spacing: Spacing.xSmall) {
            ZStack {
                Circle()
                    .strokeBorder(borderColor, lineWidth: 3)
                    .frame(width: 68, height: 68)
                Circle()
                    .fill(Color(red: 33/255, green: 27/255, blue: 63/255))
                    .frame(width: 56, height: 56)
                
                LazyImage(url: iconURL) { state in
                    if let image = state.image {
                        image
                            .resizable()
                            .scaledToFit()
                    } else if state.error != nil {
                        Image(systemName: "photo")
                            .resizable()
                            .scaledToFit()
                    } else {
                        ProgressView()
                    }
                }
                .frame(width: 40, height: 40)
            }
            .frame(width: 68, height: 68)
            
            Text(title)
                .font(.body3(.regular))
                .lineLimit(2)
                .multilineTextAlignment(.center)
                .foregroundColor(Color.Text.Default.primary)
                .frame(width: 68)
        }
    }
}

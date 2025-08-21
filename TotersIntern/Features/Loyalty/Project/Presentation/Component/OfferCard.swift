import SwiftUI
import TotersUICore


struct OfferCard: View {
    let offer: Offer
    var ordersCompleted: Int
    var ordersRequired: Int
    private var isComplete: Bool { ordersCompleted >= ordersRequired }
    
    private var bgColor: Color {
        isComplete
        ? Color.Background.Loyalty.primary2
        : Color.Background.Brand.primary
    }
    
    var body: some View {
        ZStack(alignment: .top) {
            RoundedRectangle(cornerRadius: 32, style: .continuous)
                .fill(bgColor)
                .overlay(
                    VStack {
                        Spacer()
                        Rectangle()
                            .fill(Color.white.opacity(0.2))
                            .frame(height: 56)
                            .overlay(
                                Text(offer.cta)
                                    .font(.body3(.bold))
                                    .foregroundColor(Color.Text.Default.secondary)
                            )
                    }
                )
            
            VStack {
                ZStack(alignment: .top) {
                    if let name = offer.imageName, !name.isEmpty {
                        Image(name)
                            .resizable()
                            .scaledToFit()
                            .frame(height: 160)
                            .padding(.top, -30)
                            .padding(.horizontal, Spacing.large)
                    }
                    
                    PointsPill(points: offer.points, isComplete: isComplete)
                        .padding(.top, 128)
                        .padding(.horizontal, 64)
                        .padding(.vertical, 8)
                }
                
                Text(offer.title)
                    .font(.body1(.bold))
                    .foregroundColor(Color.Text.Default.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Spacing.medium)
                    .padding(.vertical, 4)
                
                Text(offer.subtitle)
                    .font(.body3(.regular))
                    .foregroundColor(Color.Text.Default.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Spacing.medium)
            }
        }
        .frame(width: 225, height: 300)
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
        .animation(.easeInOut(duration: 0.25), value: ordersCompleted >= ordersRequired)
    }
}



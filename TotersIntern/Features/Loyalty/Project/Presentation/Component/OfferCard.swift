import SwiftUI
import TotersUICore

struct OfferCard: View {
    let offer: Offer
    var ordersCompleted: Int
    var ordersRequired: Int
    @State private var showDetails = false
    
    private var isComplete: Bool { ordersCompleted >= ordersRequired }
    
//    private var bgColor: Color {
//        isComplete
//        ? Color.Background.Loyalty.primary2
//        : Color.Background.Brand.primary
//    }
    private var bgColor: Color {
            switch offer.tierId {
            case "1":
                return Color.Background.Brand.primary      
            case "2":
                return Color.Background.Loyalty.primary2
            default:
                return Color.gray.opacity(0.2)
            }
        }
    
    var body: some View {
        ZStack(alignment: .top) {
            RoundedRectangle(cornerRadius: 32, style: .continuous)
                .fill(bgColor)
                .overlay(
                    VStack{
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
                                
                                PointsPill(points: offer.points, tierId: offer.tierId)
                                    .padding(.top, 128)
                                    .padding(.horizontal, 64)
                                    .padding(.vertical, Spacing.xSmall)
                            }
                            
                            Text(offer.title)
                                .font(.body1(.bold))
                                .foregroundColor(Color.Text.Default.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, Spacing.medium)
                                .padding(.vertical, Spacing.xxSmall)
                            
                            Text(offer.subtitle)
                                .font(.body3(.regular))
                                .foregroundColor(Color.Text.Default.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, Spacing.medium)
                        }
                        .contentShape(Rectangle())
                        .onTapGesture {
                            showDetails = true
                        }
                        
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
        }
        .frame(width: 225, height: 300)
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
        .animation(.easeInOut(duration: 0.25), value: isComplete)
        
        .sheet(isPresented: $showDetails) {
            OfferDetailsView(
                offer: offer,
                tierColor: bgColor,
                onDismiss: { showDetails = false }
            )
        }
    }
}

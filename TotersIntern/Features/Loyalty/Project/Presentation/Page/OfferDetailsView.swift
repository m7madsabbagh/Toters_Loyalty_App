import SwiftUI
import TotersUICore

struct OfferDetailsView: View {
    let offer: Offer
    let tierColor: Color
    let onDismiss: () -> Void
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            tierColor
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 0) {
                
                HStack {
                    Button(action: onDismiss) {
                        Image(systemName: "xmark")
                            .font(.h4(.bold))
                            .foregroundColor(.white)
                    }
                    Spacer()
                }
                .padding(.top, Spacing.medium)
                .padding(.horizontal, Spacing.medium)
                
                Image("scooter.image")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 220)
                    .padding(.top, 160)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                PointsPill(points: offer.points, tierId: offer.tierId)
                    .padding(.top, 88)
                    .padding(.leading, Spacing.medium)
                
                Text(offer.title)
                    .font(.h2(.bold))
                    .foregroundColor(.white)
                    .padding(.top, Spacing.xSmall)
                    .lineLimit(2)
                    .padding(.horizontal, Spacing.medium)
                
                Text(offer.description)
                    .font(.body2(.regular))
                    .foregroundColor(.white)
                    .padding(.top, Spacing.medium)
                    .padding(.horizontal, Spacing.medium)
                
                Spacer(minLength: 0)
                
                Button {
                } label: {
                    Text("Redeem points")
                        .font(.body2(.semiBold))
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity, minHeight: 48)
                        .background(Color.white.opacity(0.2)) 
                        .cornerRadius(CornerRadius.medium)
                        .padding(.horizontal, Spacing.medium)
                }
            }
        }
    }
}





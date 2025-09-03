import SwiftUI
import TotersUICore

struct OffersCarousel: View {
    let offers: [Offer]
    let ordersCompleted: Int
    let ordersRequired: Int
    
    var body: some View {
        GeometryReader { geo in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Spacing.xxLarge) {
                    ForEach(Array(offers.enumerated()), id: \.offset) { idx, offer in
                        GeometryReader { cardGeo in
                            let cardMidX = cardGeo.frame(in: .global).midX
                            let screenMidX = geo.size.width / 2
                            let distance = cardMidX - screenMidX
                            let relative = distance / screenMidX
                            let rotation = relative * 12
                            
                            OfferCard(
                                offer: offer,
                                ordersCompleted: ordersCompleted,
                                ordersRequired: ordersRequired
                            )
                            .rotationEffect(.degrees(rotation))
                            .scaleEffect(1 - abs(relative) * 0.1)
                        }
                        .frame(width: 225, height: 300)
                    }
                }
                .padding(.horizontal, (geo.size.width - 225) / 2)
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.viewAligned)
            .scrollClipDisabled()
        }
        .frame(height: 320)
    }
}

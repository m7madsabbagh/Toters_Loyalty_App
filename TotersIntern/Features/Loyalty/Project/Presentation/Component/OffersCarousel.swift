import SwiftUI

struct OffersCarousel: View {
    let offers: [Offer]
    let ordersCompleted: Int
    let ordersRequired: Int
    @State private var currentIndex: Int = 0

    var body: some View {
        GeometryReader { geo in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 48) {
                    ForEach(Array(offers.enumerated()), id: \.offset) { idx, offer in
                        OfferCard(
                            offer: offer,
                            ordersCompleted: ordersCompleted,
                            ordersRequired: ordersRequired
                        )
                        .id(idx)
                    }
                }
                .padding(.horizontal, (geo.size.width - 225) / 2)
                .scrollTargetLayout()
            }
            .scrollTargetBehavior(.viewAligned)
            .padding(.horizontal, -2)
        }
        .frame(height: 300)
    }
}

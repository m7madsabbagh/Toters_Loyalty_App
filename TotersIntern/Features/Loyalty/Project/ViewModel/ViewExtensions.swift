import SwiftUI

extension View {
    func cornerRadius(_ radius: CGFloat, corners: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corners))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(roundedRect: rect, byRoundingCorners: corners, cornerRadii: CGSize(width: radius, height: radius))
        return Path(path.cgPath)
    }
}

struct DashedBorderModifier: ViewModifier {
    let color: Color
    let cornerRadius: CGFloat

    func body(content: Content) -> some View {
        content
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius)
                    .stroke(style: StrokeStyle(lineWidth: 1, dash: [2]))
                    .foregroundStyle(color)
            )
    }
}

extension View {
    func dashedBorder(color: Color, cornerRadius: CGFloat = 12) -> some View {
        self.modifier(DashedBorderModifier(color: color, cornerRadius: cornerRadius))
    }
}

private struct ShimmerView: View {
    @State private var progress: CGFloat = 0
    private let speed: Double = 1.5
    private var gradient: LinearGradient {
        LinearGradient(
            gradient: Gradient(stops: [
                .init(color: .clear, location: 0),
                .init(color: .white.opacity(0.4), location: 0.45),
                .init(color: .white.opacity(0.4), location: 0.55),
                .init(color: .clear, location: 1)
            ]),
            startPoint: .top,
            endPoint: .bottom
        )
    }
    
    var body: some View {
        GeometryReader { geometry in
            gradient
                .mask(Rectangle())
                .offset(y: progress * (geometry.size.height * 2) - geometry.size.height)
                .onAppear {
                    withAnimation(.linear(duration: speed).repeatForever(autoreverses: false)) {
                        progress = 1.0
                    }
                }
        }
        .allowsHitTesting(false)
    }
}

extension View {
    @ViewBuilder
    func shimmering(active: Bool = true) -> some View {
        if active {
            self
//                .redacted(reason: .placeholder)
                .overlay(ShimmerView())
        } else {
            self
        }
    }
}

private struct OnLastItemAppearedModifier<Item: Identifiable>: ViewModifier {
    let item: Item
    let items: [Item]
    let canLoadMore: Bool
    let action: () -> Void

    func body(content: Content) -> some View {
        content
            .onAppear {
                if canLoadMore, item.id == items.last?.id {
                    action()
                }
            }
    }
}

extension View {
    func onLastItemAppeared<Item: Identifiable>(
        _ item: Item,
        in items: [Item],
        canLoadMore: Bool,
        perform action: @escaping () -> Void
    ) -> some View {
        modifier(OnLastItemAppearedModifier(
            item: item,
            items: items,
            canLoadMore: canLoadMore,
            action: action
        ))
    }
}




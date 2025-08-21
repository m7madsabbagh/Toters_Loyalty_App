import SwiftUI
import TotersUICore

public struct ExpandableView<Header: View, Content: View>: View {
    @Binding private var isExpanded: Bool
    private let header: (Bool) -> Header
    private let content: () -> Content
    
    public init(
        isExpanded: Binding<Bool>,
        @ViewBuilder header: @escaping (_ isExpanded: Bool) -> Header,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self._isExpanded = isExpanded
        self.header     = header
        self.content    = content
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: Spacing.xSmall) {
            header(isExpanded)
                .contentShape(Rectangle())
                .onTapGesture {
                    withAnimation(.easeInOut(duration: 0.2)) {
                        isExpanded.toggle()
                    }
                }
            
            if isExpanded {
                content()
                    .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(Spacing.medium) 
        .background(Color.Background.Default.secondary)
        .cornerRadius(CornerRadius.medium)
        .shadow(.card)
    }
}

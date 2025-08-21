import SwiftUI
import PagerTabStripView
import TotersUICore

struct HowItWorksPicker: View {
    @Binding var selectedTab: HowItWorksTab
    @Namespace private var underlineNamespace
    
    var body: some View {
        VStack(spacing: Spacing.medium) {
            HStack {
                ForEach(HowItWorksTab.allCases, id: \.self) { tab in
                    Button(action: {
                        withAnimation(.easeInOut) {
                            selectedTab = tab
                        }
                    }) {
                        Text(tab.rawValue.capitalized)
                            .font(.body3(.semiBold))
                            .foregroundColor(selectedTab == tab ? tab.foregroundColor : Color.Text.Default.primary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, Spacing.xSmall)
                            .overlay(alignment: .bottom) {
                                if selectedTab == tab {
                                    Rectangle()
                                        .fill(tab.foregroundColor)
                                        .frame(height: 4)
                                        .cornerRadius(18)
                                        .matchedGeometryEffect(id: "underline", in: underlineNamespace)
                                }
                            }
                    }
                }
            }
            .frame(height: 44)
            .cornerRadius(CornerRadius.medium)
            .padding(.horizontal)
            
            
        }
    }
}



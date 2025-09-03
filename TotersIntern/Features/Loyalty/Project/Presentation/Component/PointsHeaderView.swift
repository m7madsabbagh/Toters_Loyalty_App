import SwiftUI
import TotersUICore

struct PointsHeaderView: View {
    @ObservedObject var viewModel: PointsViewModel
    
    var body: some View {
        let tierType: TierType = viewModel.pointsInfo.ordersCompleted >= viewModel.pointsInfo.ordersRequired
            ? .gold
            : (TierType(rawValue: viewModel.pointsInfo.tier.name) ?? .green)
        
        ZStack {
            Image("rectangle")
                .resizable()
                .frame(width: 405, height: 206)
                .position(x: 185, y: 40)
                .ignoresSafeArea(edges: .top)
            
            HStack {
                Button {
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.h4(.bold))
                        .foregroundColor(Color.Icon.Default.secondary)
                }
                
                Spacer()
                
                Text("My Points")
                    .font(.h4(.semiBold))
                    .foregroundColor(Color.Icon.Default.secondary)
                
                Spacer()
                
                NavigationLink(destination: PointsHistoryScreen()) {
                    Image("history")
                        .resizable()
                        .frame(width: Spacing.xLarge, height: Spacing.xLarge)
                }
            }
            .frame(maxWidth: .infinity)
            .position(x:185, y: 30)
            
            tierType.image
                .resizable()
                .scaledToFit()
                .frame(width: 160, height: 160)
                .position(x: 185, y: 120)
            
            Image("ellipse")
                .resizable()
                .scaledToFit()
                .frame(width: 109, height: 12)
                .position(x: 185, y: 185)
        }
    }
}

struct PointsHeaderView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView { // wrap preview in NavigationView to test NavigationLink
            PointsHeaderView(viewModel: PointsViewModel())
        }
        .previewLayout(.sizeThatFits)
    }
}

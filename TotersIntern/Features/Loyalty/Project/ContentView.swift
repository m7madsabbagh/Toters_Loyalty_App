import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = PointsViewModel()

    var body: some View {
        NavigationStack{
            PointsProgressView(viewModel: viewModel)
        }
    }
}

#Preview {
    ContentView()
}

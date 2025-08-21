import SwiftUI

struct ContentView: View {
    // Create the VM once
    @StateObject private var viewModel = PointsViewModel()

    var body: some View {
        PointsProgressView(viewModel: viewModel)
    }
}

#Preview {
    ContentView()
}

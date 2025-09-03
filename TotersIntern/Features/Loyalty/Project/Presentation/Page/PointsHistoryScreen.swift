import SwiftUI
import TotersUICore

struct PointsHistoryScreen: View {
    @State private var selectedFilter: PointsHistoryViewModel.FilterType = .all
    @State private var searchText: String = ""
    @Environment(\.dismiss) private var dismiss

    private struct Constants {
        static let screenTitle = "Points History"
        static let searchPlaceholder = "Search for a store name"
        static let backIcon = "arrow.left"
        static let searchIcon = "magnifyingglass"
    }

    private var shouldShowSearchBar: Bool {
        switch selectedFilter {
        case .all, .earned, .used: return true
        case .expired, .expiringSoon: return false
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            // Custom header
            HStack {
                Button(action: { dismiss() }) {
                    Image(systemName: Constants.backIcon)
                        .font(.system(size: FontStyle.h3.size))
                        .foregroundStyle(Color.Icon.Default.primary)
                        .contentShape(Rectangle())     // bigger tap target
                }

                Spacer()

                Text(Constants.screenTitle)
                    .font(.system(size: FontStyle.body1.size, weight: .semibold))
                    .foregroundColor(Color.Text.Default.primary)

                Spacer()
            }
            .padding(Spacing.medium)
            .background(Color.Background.Default.secondary)

            
            VStack(spacing: 0) {
                if shouldShowSearchBar {
                    HStack {
                        Image(systemName: Constants.searchIcon)
                            .foregroundStyle(Color.Icon.Neutrals.primary)
                        TextField(Constants.searchPlaceholder, text: $searchText)
                            .font(.system(size: FontStyle.body2.size, weight: .regular))
                            .foregroundStyle(Color.Text.Neutrals.primary)
                    }
                    .padding(Spacing.small)
                    .background(
                        RoundedRectangle(cornerRadius: CornerRadius.medium)
                            .fill(Color.Background.Default.secondary)
                            .overlay(
                                RoundedRectangle(cornerRadius: CornerRadius.medium)
                                    .stroke(Color.Border.Neutrals.primary, lineWidth: 1)
                            )
                    )
                    .shadow(color: .black.opacity(0.08), radius: 16)
                    .padding(.horizontal, Spacing.medium)
                    .padding(.top, Spacing.medium)
                    .padding(.bottom, Spacing.medium)
                    .transition(.move(edge: .top).combined(with: .opacity))
                }

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack {
                        ForEach(PointsHistoryViewModel.FilterType.allCases, id: \.self) { filter in
                            FilterButton(
                                title: filter.rawValue,
                                isSelected: selectedFilter == filter
                            ) {
                                withAnimation(.smooth) {
                                    self.selectedFilter = filter
                                }
                            }
                        }
                    }
                    .padding(.horizontal, Spacing.medium)
                    .padding(.bottom, Spacing.large)
                    .padding(.top, shouldShowSearchBar ? 0 : Spacing.medium)
                }
            }
            .background(Color.Background.Default.primary)

            // Pages
            TabView(selection: $selectedFilter) {
                ForEach(PointsHistoryViewModel.FilterType.allCases, id: \.self) { filter in
                    PointsListView(filterType: filter, searchText: $searchText)
                        .tag(filter)
                }
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
        }
        .background(Color.Background.Default.primary)
        .onChange(of: selectedFilter) { newFilter in
            if !shouldShowSearchBar(for: newFilter) { searchText = "" }
        }
        .navigationBarBackButtonHidden(true)        // ← OUTSIDE the onChange
        .toolbar(.hidden, for: .navigationBar)      // optional: hide entire nav bar
    }

    private func shouldShowSearchBar(for filter: PointsHistoryViewModel.FilterType) -> Bool {
        switch filter {
        case .all, .earned, .used: return true
        case .expired, .expiringSoon: return false
        }
    }
}

#Preview {
    NavigationStack {                  // ensure a navigation context in preview
        PointsHistoryScreen()
    }
}

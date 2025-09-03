import SwiftUI
import TotersUICore

struct PointsListView: View {
    
    @StateObject private var viewModel: PointsListViewModel
    @Binding private var searchText: String
    
    init(filterType: PointsHistoryViewModel.FilterType, searchText: Binding<String>) {
        _viewModel = StateObject(wrappedValue: PointsListViewModel(
            filterType: filterType,
            initialSearchText: searchText.wrappedValue
        ))
        self._searchText = searchText
    }
    
    var body: some View {
        content
            .onChange(of: searchText) { newSearchText in
                viewModel.searchTextDidChange(to: newSearchText)
            }
    }
    
    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading {
            ProgressView()
        } else if viewModel.sections.isEmpty {
            Color.clear
        } else {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0, pinnedViews: [.sectionHeaders]) {
                    ForEach(viewModel.sections) { section in
                        Section(header: sectionHeader(for: section)) {
                            transactionList(for: section)
                        }
                    }
                }
                .padding(.top, Spacing.xSmall)
            }
        }
    }

    @ViewBuilder
    private func sectionHeader(for section: TransactionSection) -> some View {
        if !section.title.isEmpty {
            Text(section.title)
                .font(.system(size: FontStyle.body3.size, weight: .semibold))
                .foregroundStyle(Color.Text.Neutrals.primary)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, Spacing.medium)
                .padding(.vertical, Spacing.small)
                .background(Color.Background.Default.primary)
        }
    }
    
    @ViewBuilder
    private func transactionList(for section: TransactionSection) -> some View {
        VStack(spacing: Spacing.medium) {
            ForEach(section.transactions) { transaction in
                PointsHistoryRowView(transaction: transaction)
                    .onLastItemAppeared(transaction, in: section.transactions, canLoadMore: section.isPaginated) {
                        viewModel.loadMoreContent()
                    }
            }
        }
        .padding(Spacing.medium)
        .background(Color.Background.Default.secondary)
        .cornerRadius(CornerRadius.medium)
        .padding(.horizontal, Spacing.medium)
        .padding(.bottom, Spacing.large)

        if section.isPaginated {
            if viewModel.paginationLoader {
                ProgressView()
                    .padding(.vertical, Spacing.medium)
                    .frame(maxWidth: .infinity)
            }
        }
    }
}

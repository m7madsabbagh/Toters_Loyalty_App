import Foundation
import Combine
import SwiftUI

@MainActor
class PointsListViewModel: ObservableObject {
    @Published var sections: [TransactionSection] = []
    @Published var isLoading = false
    @Published var paginationLoader = false
    
    @Published private var internalSearchText: String
    private let filterType: PointsHistoryViewModel.FilterType
    
    private var transactions: [PointsHistory.PointTransaction] = []
    private var currentPage = 1
    private var canLoadMorePages = true
    private var isFetchingMore = false
    
    private let fetchUseCase: FetchPointsHistoryUseCaseProtocol
    private let pageSize = 10
    private var cancellables = Set<AnyCancellable>()

    init(
        filterType: PointsHistoryViewModel.FilterType,
        initialSearchText: String,
        fetchUseCase: FetchPointsHistoryUseCaseProtocol = FetchPointsHistoryUseCase()
    ) {
        self.filterType = filterType
        self.internalSearchText = initialSearchText
        self.fetchUseCase = fetchUseCase
        
        $internalSearchText
            .dropFirst()
            .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.processAndSetSections()
            }
            .store(in: &cancellables)
        
        loadInitialHistory()
    }
    
    func searchTextDidChange(to newText: String) {
        internalSearchText = newText
    }
    
    private func loadInitialHistory() {
        guard transactions.isEmpty, !isLoading else { return }
        
        Task {
            isLoading = true
            await fetchHistory(page: 1)
            isLoading = false
        }
    }
    
    func loadMoreContent() {
        guard !isFetchingMore, canLoadMorePages, !isLoading else { return }
        isFetchingMore = true
        
        Task {
            paginationLoader = true
            await fetchHistory(page: currentPage + 1)
            paginationLoader = false
            isFetchingMore = false
        }
    }

    private func fetchHistory(page: Int) async {
        do {
            let newTransactions = try await fetchUseCase.execute(type: filterType, page: page)
            
            self.transactions.append(contentsOf: newTransactions)
            self.currentPage = page
            if newTransactions.count < pageSize {
                self.canLoadMorePages = false
            }
            
            processAndSetSections()
        } catch {
            print("Error loading points history: \(error)")
            self.canLoadMorePages = false
        }
    }
    
    private func processAndSetSections() {
        self.sections = getSections()
    }
    
    private func getSections() -> [TransactionSection] {
        let sorted = transactions.sorted(by: { $0.date > $1.date })
        
        let searchFiltered: [PointsHistory.PointTransaction]
        if shouldShowSearchBar(for: filterType) && !internalSearchText.isEmpty {
            let searchLowercased = internalSearchText.lowercased()
            searchFiltered = sorted.filter {
                guard let order = $0.order else { return false }
                return order.store.name.lowercased().contains(searchLowercased)
            }
        } else {
            searchFiltered = sorted
        }
        
        switch filterType {
        case .all, .earned, .used:
            let today = searchFiltered.filter { Calendar.current.isDateInToday($0.date) }
            let allOther = searchFiltered.filter { !Calendar.current.isDateInToday($0.date) }
            
            var sections: [TransactionSection] = []
            if !today.isEmpty {
                sections.append(.init(id: "today", title: "Today", transactions: today, isPaginated: false))
            }
            if !allOther.isEmpty {
                sections.append(.init(id: "all", title: "All", transactions: allOther, isPaginated: true))
            }
            return sections
            
        case .expired, .expiringSoon:
            if searchFiltered.isEmpty { return [] }
            return [.init(id: "all", title: "", transactions: searchFiltered, isPaginated: true)]
        }
    }
    
    private func shouldShowSearchBar(for filter: PointsHistoryViewModel.FilterType) -> Bool {
        switch filter {
        case .all, .earned, .used:
            return true
        case .expired, .expiringSoon:
            return false
        }
    }
}

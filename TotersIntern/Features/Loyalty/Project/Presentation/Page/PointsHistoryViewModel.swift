import Foundation
import Combine

struct TransactionSection: Identifiable {
    let id: String
    let title: String
    let transactions: [PointsHistory.PointTransaction]
    let isPaginated: Bool
}

@MainActor
class PointsHistoryViewModel: ObservableObject {
    
    enum FilterType: String, CaseIterable {
        case all = "All"
        case earned = "Earned"
        case used = "Used"
        case expired = "Expired"
        case expiringSoon = "Expiring soon"
    }
    
    struct FilterState {
        var transactions: [PointsHistory.PointTransaction] = []
        var currentPage = 1
        var canLoadMorePages = true
    }
    
    @Published var searchText = ""
    @Published var selectedFilter: FilterType = .all
    @Published private(set) var dataState: [FilterType: FilterState]
    
    @Published var isLoading = false
    @Published var paginationLoader = false
    
    @Published private(set) var sections: [TransactionSection] = []

    private var processingTask: Task<Void, Never>?
    private var isFetchingMore = false
    
    private let fetchUseCase: FetchPointsHistoryUseCaseProtocol
    private let pageSize = 10
    private var cancellables = Set<AnyCancellable>()

    var shouldShowSearchBar: Bool {
        switch selectedFilter {
        case .all, .earned, .used:
            return true
        case .expired, .expiringSoon:
            return false
        }
    }

    init(fetchUseCase: FetchPointsHistoryUseCaseProtocol = FetchPointsHistoryUseCase()) {
        self.fetchUseCase = fetchUseCase
        
        var initialState = [FilterType: FilterState]()
        for filterType in FilterType.allCases {
            initialState[filterType] = FilterState()
        }
        self.dataState = initialState
        
        $searchText
            .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
            .sink { [weak self] _ in
                self?.processAndSetSections()
            }
            .store(in: &cancellables)
            
        $selectedFilter
            .sink { [weak self] filter in
                if self?.shouldShowSearchBar == false {
                    self?.searchText = ""
                }
            }
            .store(in: &cancellables)
    }
    
    func filterDidChange(to newFilter: FilterType) {
        let isCached = !((dataState[newFilter]?.transactions.isEmpty) ?? true)
        
        if isCached {
            processAndSetSections()
            return
        }
        
        guard !isLoading else { return }
        
        Task {
            isLoading = true
            await fetchHistory(for: newFilter, page: 1)
            isLoading = false
        }
    }
    
    func loadMoreContent() {
        guard !isFetchingMore, dataState[selectedFilter]?.canLoadMorePages == true else { return }
        isFetchingMore = true
        
        Task {
            paginationLoader = true
            let nextPage = (dataState[selectedFilter]?.currentPage ?? 1) + 1
            await fetchHistory(for: selectedFilter, page: nextPage)
            paginationLoader = false
            isFetchingMore = false
        }
    }

    private func fetchHistory(for filter: FilterType, page: Int) async {
        do {
            let newTransactions = try await fetchUseCase.execute(type: filter, page: page)
            
            dataState[filter]?.transactions.append(contentsOf: newTransactions)
            dataState[filter]?.currentPage = page
            if newTransactions.count < pageSize {
                dataState[filter]?.canLoadMorePages = false
            }
            
            processAndSetSections()
        } catch {
            print("Error loading points history: \(error)")
            dataState[filter]?.canLoadMorePages = false
        }
    }
    
    private func processAndSetSections() {
        self.sections = sections(for: self.selectedFilter)
    }
    
    func sections(for filter: FilterType) -> [TransactionSection] {
        guard let currentTransactions = dataState[filter]?.transactions else { return [] }
        
        let sorted = currentTransactions.sorted(by: { $0.date > $1.date })
        
        let searchFiltered: [PointsHistory.PointTransaction]
        if shouldShowSearchBar(for: filter) && !searchText.isEmpty {
            let searchLowercased = searchText.lowercased()
            searchFiltered = sorted.filter {
                guard let order = $0.order else { return false }
                return order.store.name.lowercased().contains(searchLowercased)
            }
        } else {
            searchFiltered = sorted
        }
        
        switch filter {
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
    
    private func shouldShowSearchBar(for filter: FilterType) -> Bool {
        switch filter {
        case .all, .earned, .used:
            return true
        case .expired, .expiringSoon:
            return false
        }
    }
}

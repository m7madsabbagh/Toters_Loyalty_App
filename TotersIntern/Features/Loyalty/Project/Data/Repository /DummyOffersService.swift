import Foundation
import SwiftUI

protocol OffersService { func load() -> [Offer] }

final class OffersFromBackendService: OffersService {
    func load() -> [Offer] {
        #if SWIFT_PACKAGE
        let bundle = Bundle.module
        #else
        let bundle = Bundle.main
        #endif

        guard
            let url = bundle.url(forResource: "BackendResponse", withExtension: "json"),
            let data = try? Data(contentsOf: url),
            let envelope = try? JSONDecoder().decode(BackendResponseDTO.self, from: data),
            let raw = envelope.data.offers
        else {
            #if DEBUG
            print("⚠️ Could not load offers from BackendResponse.json")
            #endif
            return []
        }

        let mapped = raw.map { $0.toDomain() }
        #if DEBUG
        if let first = mapped.first {
            print("✅ Offers loaded: \(mapped.count). First title:", first.title)
        }
        #endif
        return mapped
    }
}

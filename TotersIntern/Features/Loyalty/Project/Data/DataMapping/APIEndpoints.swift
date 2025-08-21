import Foundation

enum API {
  static let baseURL = URL(string: "https://api.myapp.com")!

  static var homeTierBenefits: URL {
    baseURL.appendingPathComponent("/loyalty/v1/home/client-tiers-benefits")
  }
}


import Foundation

public final class FetchPointsUseCaseImpl: FetchPointsUseCase {
  public init() {}

  public func execute() async -> PointsInfo {
    #if SWIFT_PACKAGE
    let bundle = Bundle.module
    #else
    let bundle = Bundle.main
    #endif

    guard let url = bundle.url(forResource: "BackendResponse", withExtension: "json"),
          let data = try? Data(contentsOf: url)
    else {
      fatalError("BackendResponse.json not found")
    }

    let dto = try! JSONDecoder().decode(BackendResponseDTO.self, from: data)
    return dto.toPointsInfo()
  }
}

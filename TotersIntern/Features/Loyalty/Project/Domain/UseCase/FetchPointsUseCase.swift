
import Foundation

public protocol FetchPointsUseCase{
    func execute() async -> PointsInfo
}

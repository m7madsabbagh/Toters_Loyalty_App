import Foundation
import SwiftUI

public struct Tier: Identifiable {
    public let id = UUID()
    
    public let name: String
    public let level: Int
    public let maxLevel: Int
    
    public init(name: String, level: Int, maxLevel: Int)
    {
        self.name = name
        self.level = level
        self.maxLevel = maxLevel
    }
}


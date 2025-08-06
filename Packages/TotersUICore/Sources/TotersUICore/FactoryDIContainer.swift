import Factory
import Foundation

extension Container {
    
    /// A factory for creating and managing a singleton instance of `FontManager`.
    public var fontManager: Factory<FontManagerProtocol> {
        self { FontManager() }.singleton
    }
}

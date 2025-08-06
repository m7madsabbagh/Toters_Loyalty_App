#if os(macOS)
import AppKit.NSFont
#elseif os(iOS) || os(tvOS) || os(watchOS)
import UIKit.UIFont
#endif

import SwiftUI

public struct FontConvertible {
    
    public let name: String
    public let familyName: String
    public let path: String
    
    #if os(macOS)
    public typealias Font = NSFont
    #elseif os(iOS) || os(tvOS) || os(watchOS)
    public typealias Font = UIFont
    #endif
    
    /// Registers the font.
    public func register() {
        guard let url else {
            assertionFailure("❌ Font file \(path) not found in bundle!")
            return
        }
        let success = CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        if !success {
            assertionFailure("❌ Failed to register font: \(name)")
        }
    }
    
    /// Registers the font if not already registered.
    func registerIfNeeded() {
        #if os(iOS) || os(tvOS) || os(watchOS)
        if !UIFont.fontNames(forFamilyName: familyName).contains(name) {
            register()
        }
        #elseif os(macOS)
        if let url, CTFontManagerGetScopeForURL(url as CFURL) == .none {
            register()
        }
        #endif
    }
    
    /// Retrieves the font file URL.
    fileprivate var url: URL? {
        Bundle.module.url(forResource: path, withExtension: nil)
    }
}

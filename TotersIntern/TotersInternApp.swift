//
//  TotersInternApp.swift
//  TotersIntern
//
//  Created by AhmadBarakat on 05/08/2025.
//

import Factory
import SwiftUI
import TotersUICore

@main
struct TotersInternApp: App {
    
    init() {
        Container.shared.fontManager().registerAllFonts()
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

//
//  ContentView.swift
//  TotersIntern
//
//  Created by AhmadBarakat on 05/08/2025.
//

import SwiftUI
import TotersUICore

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
                .foregroundStyle(Color.Text.Default.primary)
                .font(.body3(.regular))
        }
        .padding()
        .background(Color.JungleGreen._200)
    }
}

#Preview {
    ContentView()
}

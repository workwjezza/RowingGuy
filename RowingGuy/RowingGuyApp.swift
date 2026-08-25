//
//  RowingGuyApp.swift
//  RowingGuy
//

import SwiftUI

@main
struct RowingGuyApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.light)
        }
    }
}

// Preview for iPhone 17 Pro Max to verify layout
#Preview("iPhone 17 Pro Max") {
    ContentView()
        .preferredColorScheme(.light)
}

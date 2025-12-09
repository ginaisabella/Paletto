//
//  PalettoApp.swift
//  Paletto
//
//  Created by Gina Mahaz on 11/24/25.
//

import SwiftUI
import TipKit

@main
struct PalettoApp: App {
@AppStorage("hasSeenWelcome") var hasSeenWelcome: Bool = false
    
    init() {
            try? Tips.configure()
        }
    
    var body: some Scene {
        WindowGroup {
            if hasSeenWelcome {
                ContentView()
            } else {
            WelcomePage()
            }
        }
    }
}

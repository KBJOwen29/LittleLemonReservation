//
//  LittleLemonApp.swift
//  LittleLemon
//
//  Created by STUDENT on 11/19/25.
//

import SwiftUI

@main
struct LittleLemonApp: App {
    @StateObject private var appState = AppState()
    var body: some Scene {
        WindowGroup {
            MainView()
                .environmentObject(appState)
                .preferredColorScheme(.light)
        }
    }
}

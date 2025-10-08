//
//  menu_bar_spacersApp.swift
//  menu-bar-spacers
//
//  Created by Richard Cong on 10/7/25.
//

import SwiftUI

@main
struct menu_bar_spacersApp: App {
    @StateObject private var spacerManager = SpacerManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(spacerManager)
        }
    }
}

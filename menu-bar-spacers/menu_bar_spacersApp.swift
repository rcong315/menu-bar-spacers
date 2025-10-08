//
//  menu_bar_spacersApp.swift
//  menu-bar-spacers
//
//  Created by Richard Cong on 10/7/25.
//

import SwiftUI
import AppKit

@main
struct menu_bar_spacersApp: App {
    @StateObject private var spacerManager = SpacerManager()

    var body: some Scene {
        MenuBarExtra("Menu Bar Spacers", systemImage: "slider.horizontal.3") {
            Button("Settings...") {
                NSApp.activate(ignoringOtherApps: true)
                if let window = NSApp.windows.first(where: { $0.title == "Settings" }) {
                    window.makeKeyAndOrderFront(nil)
                } else {
                    // Create and show settings window
                    let settingsWindow = NSWindow(
                        contentRect: NSRect(x: 0, y: 0, width: 300, height: 300),
                        styleMask: [.titled, .closable],
                        backing: .buffered,
                        defer: false
                    )
                    settingsWindow.title = "Settings"
                    settingsWindow.center()
                    settingsWindow.contentView = NSHostingView(rootView: ContentView().environmentObject(spacerManager))
                    settingsWindow.makeKeyAndOrderFront(nil)
                }
            }

            Divider()

            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
        }
    }
}

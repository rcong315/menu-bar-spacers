//
//  SpacerManager.swift
//  menu-bar-spacers
//
//  Created by Richard Cong on 10/7/25.
//

import AppKit
import SwiftUI

class SpacerManager: ObservableObject {
    @Published private(set) var spacerCount: Int = 0
    private var spacers: [NSStatusItem] = []
    private let spacerWidth: CGFloat = 30
    private let userDefaultsKey = "spacerCount"

    init() {
        restoreSpacer()
    }

    func addSpacer() {
        let statusItem = NSStatusBar.system.statusItem(withLength: spacerWidth)
        statusItem.button?.title = ""
        spacers.append(statusItem)
        spacerCount = spacers.count
        saveCount()
    }

    func removeSpacer() {
        guard !spacers.isEmpty else { return }
        let item = spacers.removeLast()
        NSStatusBar.system.removeStatusItem(item)
        spacerCount = spacers.count
        saveCount()
    }

    func removeAllSpacers() {
        for item in spacers {
            NSStatusBar.system.removeStatusItem(item)
        }
        spacers.removeAll()
        spacerCount = 0
        saveCount()
    }

    private func saveCount() {
        UserDefaults.standard.set(spacerCount, forKey: userDefaultsKey)
    }

    private func restoreSpacer() {
        let count = UserDefaults.standard.integer(forKey: userDefaultsKey)
        for _ in 0..<count {
            addSpacer()
        }
    }
}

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
    @Published var spacerWidth: CGFloat = 30 {
        didSet {
            saveWidth()
            recreateSpacers()
        }
    }
    private var spacers: [NSStatusItem] = []
    private let spacerCountKey = "spacerCount"
    private let spacerWidthKey = "spacerWidth"

    init() {
        restoreWidth()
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
        UserDefaults.standard.set(spacerCount, forKey: spacerCountKey)
    }

    private func saveWidth() {
        UserDefaults.standard.set(spacerWidth, forKey: spacerWidthKey)
    }

    private func restoreWidth() {
        let savedWidth = UserDefaults.standard.double(forKey: spacerWidthKey)
        if savedWidth > 0 {
            spacerWidth = savedWidth
        }
    }

    private func restoreSpacer() {
        let count = UserDefaults.standard.integer(forKey: spacerCountKey)
        for _ in 0..<count {
            addSpacer()
        }
    }

    private func recreateSpacers() {
        let count = spacerCount
        // Remove all existing spacers
        for item in spacers {
            NSStatusBar.system.removeStatusItem(item)
        }
        spacers.removeAll()

        // Recreate with new width
        for _ in 0..<count {
            let statusItem = NSStatusBar.system.statusItem(withLength: spacerWidth)
            statusItem.button?.title = ""
            spacers.append(statusItem)
        }
        spacerCount = spacers.count
    }
}

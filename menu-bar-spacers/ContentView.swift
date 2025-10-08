//
//  ContentView.swift
//  menu-bar-spacers
//
//  Created by Richard Cong on 10/7/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var spacerManager: SpacerManager

    var body: some View {
        VStack(spacing: 20) {
            Text("Menu Bar Spacers")
                .font(.title)
                .fontWeight(.bold)

            Text("Active Spacers: \(spacerManager.spacerCount)")
                .font(.headline)

            VStack(spacing: 8) {
                HStack {
                    Text("Spacer Width:")
                    Spacer()
                    Text("\(Int(spacerManager.spacerWidth)) pt")
                        .foregroundColor(.secondary)
                }
                Slider(value: $spacerManager.spacerWidth, in: 10...100, step: 5)
            }
            .padding(.horizontal)

            VStack(spacing: 12) {
                Button("Add Spacer") {
                    spacerManager.addSpacer()
                }
                .buttonStyle(.borderedProminent)

                Button("Remove Last Spacer") {
                    spacerManager.removeSpacer()
                }
                .disabled(spacerManager.spacerCount == 0)

                Button("Remove All Spacers") {
                    spacerManager.removeAllSpacers()
                }
                .disabled(spacerManager.spacerCount == 0)
                .foregroundColor(.red)
            }
        }
        .padding(40)
        .frame(minWidth: 300, minHeight: 250)
    }
}

#Preview {
    ContentView()
        .environmentObject(SpacerManager())
}

//
    // Project: SwiftUIMenus
    //  File: ToolbarMenuView.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    


import SwiftUI

// Shows how to place a Menu inside a navigation bar toolbar item.
struct ToolbarMenuView: View {
    var body: some View {
        // Wrap content in a NavigationView to display a toolbar
        NavigationView {
            // Main content placeholder
            Text("Toolbar Menu Example")
                // Set the navigation bar title
                .navigationTitle("Toolbar Demo")
                .toolbar {
                    // Add a trailing toolbar item that presents a menu when tapped
                    ToolbarItem(placement: .navigationBarTrailing) {
                        // Menu with export options and a settings action
                        Menu {
                            // Export and settings actions
                            Button("Export as PDF") { print("Export PDF") }
                            Button("Export as Image") { print("Export Image") }
                            Divider()
                            Button("Settings") { print("Open Settings") }
                        } label: {
                            Image(systemName: "ellipsis.circle")
                        }
                    }
                }
        }
    }
}

#Preview {
    ToolbarMenuView()
}

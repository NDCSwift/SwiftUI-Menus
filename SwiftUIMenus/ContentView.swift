//
// Project: SwiftUIMenus
//  File: ContentView.swift
//  Created by Noah Carpenter
//  🐱 Follow me on YouTube! 🎥
//  https://www.youtube.com/@NoahDoesCoding97
//  Like and Subscribe for coding tutorials and fun! 💻✨
//  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
//  Dream Big, Code Bigger

import SwiftUI

// A simple navigation screen that links to all demo views in the project.
struct ContentView: View {
    var body: some View {
        // Use NavigationStack for modern navigation behavior
        NavigationStack {
            // List of navigation links to each example view
            List {
                Section("Menu Examples") {
                    // Navigate to a basic menu with simple actions
                    NavigationLink("Basic Menu") { BasicMenuView() }

                    // Navigate to a menu that contains toggles bound to state
                    NavigationLink("Toggle Menu") { ToggleMenuView() }

                    // Navigate to a menu with sections and a destructive action
                    NavigationLink("Custom Menu") { CustomMenuView() }

                    // Navigate to a list that provides per-row menus
                    NavigationLink("List Row Menu") { ListMenuView() }

                    // Navigate to a view that shows a menu in the navigation bar toolbar
                    NavigationLink("Toolbar Menu") { ToolbarMenuView() }
                }
            }
            .navigationTitle("SwiftUI Menus")
        }
    }
}

#Preview {
    ContentView()
}

//
    // Project: SwiftUIMenus
    //  File: ToggleMenuView.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    


import SwiftUI

// Demonstrates placing Toggle controls inside a Menu and reflecting state in the UI.
struct ToggleMenuView: View {
    // App state for toggling dark mode appearance
    @State private var darkMode = false
    // Controls whether advanced options are shown (for demo purposes)
    @State private var showAdvanced = false

    var body: some View {
        // Layout container with spacing for content and menu
        VStack(spacing: 20) {
            // Screen title
            Text("Toggle Inside Menu")
                .font(.headline)

            // Menu containing toggles and a refresh action
            Menu("Settings") {
                // Toggle items bind directly to @State properties
                Toggle("Dark Mode", isOn: $darkMode)
                Toggle("Show Advanced", isOn: $showAdvanced)

                Divider()

                Button("Refresh") {
                    print("Refresh tapped")
                }
            }

            // Visual feedback showing the current toggle states
            Text("Dark Mode: \(darkMode ? "ON" : "OFF")")
            Text("Show Advanced: \(showAdvanced ? "ON" : "OFF")")
        }
        // Change background and text color based on dark mode state
        .background(darkMode ? Color.black : Color.white)
        .foregroundColor(darkMode ? .white : .black)
    }
}

#Preview {
    ToggleMenuView()
}

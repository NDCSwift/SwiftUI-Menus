//
    // Project: SwiftUIMenus
    //  File: CustomMenuView.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    


import SwiftUI

// Shows a custom-styled Menu with sections and a destructive action.
struct CustomMenuView: View {
    var body: some View {
        // Stack with a header and a Menu using sections and roles
        VStack(spacing: 20) {
            // Header describing the menu features on this screen
            Text("Custom Menu with Roles & Sections")
                .font(.headline)

            // Menu content includes an Edit section and a destructive Delete action
            Menu {
                // Group related editing actions in a section
                Section("Edit") {
                    Button("Rename") { print("Rename tapped") }
                    Button("Duplicate") { print("Duplicate tapped") }
                }

                Divider()

                // Destructive action styled by role for emphasis
                Button("Delete", role: .destructive) {
                    print("Delete tapped")
                }
            } label: {
                // Custom label for the menu trigger with text and system image
                Label("Actions", systemImage: "gear")
                    .font(.title2)
            }
        }
        .padding()
    }
}

#Preview {
    CustomMenuView()
}

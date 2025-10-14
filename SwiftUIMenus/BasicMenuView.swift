//
    // Project: SwiftUIMenus
    //  File: BasicMenuView.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    

import SwiftUI

// A basic example demonstrating a SwiftUI Menu with simple actions.
struct BasicMenuView: View {
    var body: some View {
        // Vertical stack with a title and a basic Menu of actions
        VStack(spacing: 20) {
            // Title describing the purpose of this screen
            Text("SwiftUI Menu – Basic Example")
                .font(.headline)
            
            // A simple Menu with three buttons that print to the console
            Menu("Options") {
                // Menu actions
                Button("Action 1") { print("Action 1 triggered!") }
                Button("Action 2") { print("Action 2 triggered!") }
                Button("Action 3") { print("Action 3 triggered!") }
            }
        }
        .padding()
    }
}

#Preview {
    BasicMenuView()
}

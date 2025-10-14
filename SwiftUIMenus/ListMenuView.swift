//
    // Project: SwiftUIMenus
    //  File: ListMenuView.swift
    //  Created by Noah Carpenter
    //  🐱 Follow me on YouTube! 🎥
    //  https://www.youtube.com/@NoahDoesCoding97
    //  Like and Subscribe for coding tutorials and fun! 💻✨
    //  Fun Fact: Cats have five toes on their front paws, but only four on their back paws! 🐾
    //  Dream Big, Code Bigger
    


import SwiftUI

// Demonstrates using a Menu inside each row of a List for per-item actions.
struct ListMenuView: View {
    // Sample data to populate the list
    let items = ["Email", "Document", "Photo"]

    var body: some View {
        // List of items with a trailing menu for actions on each row
        List {
            // Iterate over each item to build a row with actions
            ForEach(items, id: \.self) { item in
                HStack {
                    Text(item)
                    Spacer()
                    // Per-item menu offering Share, Archive, and Delete
                    Menu {
                        // Actions use the current item value in their handlers
                        Button("Share") { print("Shared \(item)") }
                        Button("Archive") { print("Archived \(item)") }
                        Button("Delete", role: .destructive) {
                            print("Deleted \(item)")
                        }
                    } label: {
                        Image(systemName: "ellipsis.circle")
                            .font(.title2)
                    }
                }
            }
        }
    }
}

#Preview {
    ListMenuView()
}

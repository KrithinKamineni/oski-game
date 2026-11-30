//
//  ClueListView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//

//  Bottom-left of the game screen: the list of clues, each with a hazard icon.
//

import SwiftUI

struct ClueListView: View {
    let clues: [Clue]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 2) {
                Text("Clues")
                    .font(.system(size: 22, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color.white)
                Text("Clues never overlap. Start and exit are never blocked.")
                    .font(.system(size: 12, weight: .medium, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.65))
            }

            ForEach(clues) { clue in
                ClueRow(clue: clue)
            }
        }
    }
}

struct ClueRow: View {
    let clue: Clue

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            Image(systemName: iconName)
                .font(.system(size: 14, weight: .bold))
                .foregroundStyle(iconColor)
                .frame(width: 18)

            Text(clue.text)
                .font(.system(size: 15, weight: .medium, design: .rounded))
                .foregroundStyle(Color.white)
                .fixedSize(horizontal: false, vertical: true)   // wrap onto more lines instead of cutting off
        }
    }

    // `if let` unwraps the optional hazard (Lecture 2). No hazard means a safe clue.
    private var iconName: String {
        if let hazard = clue.hazard {
            return hazard.iconName
        }
        return "checkmark"
    }

    private var iconColor: Color {
        if let hazard = clue.hazard {
            return Color.color(for: hazard)
        }
        return .safeGreen
    }
}

#Preview {
    ClueListView(clues: [
        Clue(text: "C2 is flooded.", hazard: .flood),
        Clue(text: "E3 has a gas leak.", hazard: .gasLeak),
        Clue(text: "Row 4 is blocked by mud except D4.", hazard: .mud),
        Clue(text: "Column D is completely safe.", hazard: nil)
    ])
    .padding()
    .background(Color.oskiNavy)
}

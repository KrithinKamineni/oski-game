//
//  ScoreboardView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//


//  "Time Needed" and "Errors Made" side by side, like a scoreboard.
//

import SwiftUI

struct ScoreboardView: View {
    let time: String
    let errors: Int

    var body: some View {
        HStack(spacing: 0) {
            ScoreColumn(title: "TIME NEEDED", value: time)

            // Thin divider line between the two numbers
            Rectangle()
                .fill(Color.white.opacity(0.2))
                .frame(width: 1, height: 56)

            ScoreColumn(title: "ERRORS MADE", value: "\(errors)")
        }
        .padding(.vertical, 18)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.oskiNavyDark)
        )
        .overlay(alignment: .top) {
            // Gold strip along the top edge
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.oskiGold)
                .frame(height: 4)
                .padding(.horizontal, 12)
        }
    }
}

struct ScoreColumn: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.6))
            Text(value)
                .font(.system(size: 40, weight: .heavy, design: .rounded))
                .foregroundStyle(Color.white)
                .monospacedDigit()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, 18)
    }
}

#Preview {
    ScoreboardView(time: "2:14", errors: 7)
        .padding()
        .background(Color.oskiNavy)
}

//
//  GameHeaderView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//

//  Top of the game screen: title, Restart + Home buttons (top right),
//  and the live TIME / ERRORS counters.
//

import SwiftUI

struct GameHeaderView: View {
    @Environment(GameViewModel.self) private var game

    // The parent (GameView) decides what these buttons do.
    let onRestart: () -> Void
    let onHome: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                Text("Oski Escape")
                    .font(.system(size: 28, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color.oskiGold)

                Spacer()

                PipeIconButton(systemName: "arrow.counterclockwise", action: onRestart)
                PipeIconButton(systemName: "house.fill", action: onHome)
            }

            HStack(spacing: 40) {
                StatLabel(title: "TIME", value: game.formattedTime)
                StatLabel(title: "ERRORS", value: "\(game.errors)")
            }
        }
    }
}

// Small label on top, big number underneath.
struct StatLabel: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(title)
                .font(.system(size: 12, weight: .bold, design: .rounded))
                .foregroundStyle(Color.white.opacity(0.6))
            Text(value)
                .font(.system(size: 22, weight: .bold, design: .rounded))
                .foregroundStyle(Color.white)
                .monospacedDigit()   // numbers don't wiggle as the timer changes
        }
    }
}

#Preview {
    GameHeaderView(onRestart: {}, onHome: {})
        .padding()
        .background(Color.oskiNavy)
        .environment(GameViewModel())
}

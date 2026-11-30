//
//  GameView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//


//  Screen 2: the maze. This file only arranges the pieces;
//  each piece (header, grid, clues, arrow pad) is in its own file in this folder.
//

import SwiftUI
import SwiftData

struct GameView: View {
    @Environment(GameViewModel.self) private var game
    @Environment(Router.self) private var router
    @Environment(\.modelContext) private var modelContext

    // When true, the grid slides a little to the side. Used to "shake" on a mistake.
    @State private var shakeGrid = false

    var body: some View {
        ZStack {
            SewerBackground()

            // ScrollView is just a safety net for small iPhones (like the SE).
            // On bigger phones everything fits and it won't scroll.
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    GameHeaderView(
                        onRestart: {
                            withAnimation(.snappy) {
                                game.resetMaze()
                            }
                        },
                        onHome: {
                            game.stopTimer()
                            router.goHome()
                        }
                    )

                    MazeGridView()
                        .offset(x: shakeGrid ? 10 : 0)
                        .frame(maxWidth: .infinity)

                    Text(game.message)
                        .font(.system(size: 14, weight: .medium, design: .rounded))
                        .foregroundStyle(Color.white.opacity(0.8))
                        .frame(maxWidth: .infinity)

                    HStack(alignment: .top, spacing: 12) {
                        ClueListView(clues: game.maze.clues)
                        Spacer(minLength: 0)
                        DPadView { direction in
                            handleMove(direction)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 8)
                .padding(.bottom, 20)
            }
            .scrollBounceBehavior(.basedOnSize)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)   // hide the empty nav bar so we get the space back
    }

    // MARK: - Reacting to a move

    private func handleMove(_ direction: Direction) {
        // withAnimation around the move makes Oski slide to his new cell
        // (see the .offset on OskiTokenView in MazeGridView).
        let result = withAnimation(.snappy) {
            game.move(direction)
        }

        switch result {
        case .moved, .ignored:
            break
        case .hitWall, .hitHazard:
            shake()
        case .escaped:
            let record = GameRecord(seconds: game.secondsElapsed, errors: game.errors)
            modelContext.insert(record)
            try? modelContext.save()
            // Wait a moment so the player sees Oski reach the exit, then celebrate.
            Task {
                try? await Task.sleep(for: .milliseconds(500))
                // Only go if the player didn't hit Restart during that half second.
                if game.hasEscaped {
                    router.goToVictory()
                }
            }
        }
    }

    // Push the grid to the side, then spring it back.
    private func shake() {
        withAnimation(.linear(duration: 0.08)) {
            shakeGrid = true
        }
        Task {
            try? await Task.sleep(for: .milliseconds(80))
            withAnimation(.bouncy) {
                shakeGrid = false
            }
        }
    }
}

#Preview {
    NavigationStack {
        GameView()
    }
    .environment(GameViewModel())
    .environment(Router())
    .modelContainer(for: GameRecord.self, inMemory: true)
}

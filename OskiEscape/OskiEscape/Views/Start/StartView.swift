//
//  StartView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//


import SwiftUI
import SwiftData

struct StartView: View {
    @Environment(GameViewModel.self) private var game
    @Environment(Router.self) private var router

    // Used to pop Oski in when the screen appears (Lecture 7: scaleEffect + withAnimation).
    @State private var oskiAppeared = false
    // Tapping Oski makes him bounce, like the tortoise example in Lecture 7.
    @State private var oskiTapped = false
    @Query private var records: [GameRecord]

    /// The saved game with the fastest time (nil if nothing is saved yet).
    private var bestRecord: GameRecord? {
        var best: GameRecord? = nil
        for record in records {
            if let currentBest = best {
                if record.seconds < currentBest.seconds {
                    best = record
                }
            } else {
                best = record
            }
        }
        return best
    }

    var body: some View {
        ZStack {
            SewerBackground()

            VStack(alignment: .leading, spacing: 0) {
                // Title + tagline
                Text("Oski Escape")
                    .font(.system(size: 44, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color.oskiGold)

                Text("Find your way out of\nthe Berkeley sewers.")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundStyle(Color.white)
                    .padding(.top, 8)

                Spacer()

                // Oski on the manhole cover, centered
                HStack {
                    Spacer()
                    ManholeOskiView()
                        .scaleEffect(oskiAppeared ? 1 : 0.6)
                        .opacity(oskiAppeared ? 1 : 0)
                        .scaleEffect(oskiTapped ? 1.1 : 1)
                        .animation(.bouncy, value: oskiTapped)
                        .onTapGesture {
                            oskiTapped.toggle()
                        }
                    Spacer()
                }

                Spacer()
                if let best = bestRecord {
                    Text("Best: \(best.formattedTime) · \(best.errors) errors")
                        .font(.system(size: 16, weight: .bold, design: .rounded))
                        .foregroundStyle(Color.oskiGold)
                        .padding(.bottom, 8)
                }
                Text("Read the clues. Make your escape.")
                    .font(.system(size: 16, weight: .medium, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.7))
                    .padding(.bottom, 20)

                Button(action: {
                    game.startNewMaze()
                    router.goToGame()
                }) {
                    Text("Start Game")
                        .primaryGameButton()
                }
            }
            .padding(.horizontal, 24)
            .padding(.top, 40)
            .padding(.bottom, 24)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .onAppear {
            withAnimation(.bouncy) {
                oskiAppeared = true
            }
        }
    }
}

// Oski sitting on a round sewer cover.
struct ManholeOskiView: View {
    var body: some View {
        ZStack {
            // Shadow edge
            Circle()
                .fill(Color.pipeDark)
                .frame(width: 250, height: 250)
                .offset(y: 8)
            // Cover
            Circle()
                .fill(Color.pipe)
                .frame(width: 250, height: 250)
            // Inner ring
            Circle()
                .stroke(Color.white.opacity(0.15), lineWidth: 3)
                .frame(width: 210, height: 210)

            Image("oski")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 190, height: 190)
        }
    }
}

#Preview {
    NavigationStack {
        StartView()
    }
    .environment(GameViewModel())
    .environment(Router())
    .modelContainer(for: GameRecord.self, inMemory: true)
}

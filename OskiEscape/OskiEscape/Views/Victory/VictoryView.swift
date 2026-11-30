//
//  VictoryView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//

//  Screen 3: Oski celebrating, the congratulations message,
//  Time Needed + Errors Made side by side, and two buttons.
//

import SwiftUI

struct VictoryView: View {
    @Environment(GameViewModel.self) private var game
    @Environment(Router.self) private var router

    // Starts false, flips to true when the screen appears, so Oski and the
    // confetti "pop" in (scaleEffect + withAnimation).
    @State private var celebrate = false

    var body: some View {
        ZStack {
            SewerBackground()

            VStack(alignment: .leading, spacing: 0) {
                Spacer(minLength: 20)

                // Oski celebration at the top
                HStack {
                    Spacer()
                    CelebratingOskiView(celebrate: celebrate)
                    Spacer()
                }

                Spacer(minLength: 20)

                Text("Congratulations on solving the maze!")
                    .font(.system(size: 30, weight: .heavy, design: .rounded))
                    .foregroundStyle(Color.white)
                    .fixedSize(horizontal: false, vertical: true)

                Text("You escaped the Berkeley sewer maze.")
                    .font(.system(size: 17, weight: .medium, design: .rounded))
                    .foregroundStyle(Color.white.opacity(0.7))
                    .padding(.top, 8)

                // HStack: Time Needed | Errors Made
                ScoreboardView(time: game.formattedTime, errors: game.errors)
                    .padding(.top, 28)

                Spacer(minLength: 20)

                // VStack: Play Another Maze / Return to Home
                VStack(spacing: 14) {
                    Button {
                        game.startNewMaze()
                        router.goToGame()   // replaces [.game, .victory] with [.game]
                    } label: {
                        Text("Play Another Maze")
                            .primaryGameButton()
                    }

                    Button {
                        router.goHome()
                    } label: {
                        Text("Return to Home")
                            .secondaryGameButton()
                    }
                }
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 24)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .onAppear {
            withAnimation(.bouncy) {
                celebrate = true
            }
        }
    }
}

#Preview {
    NavigationStack {
        VictoryView()
    }
    .environment(GameViewModel())
    .environment(Router())
}

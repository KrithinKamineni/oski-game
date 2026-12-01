//
//  MazeGridView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//

//  The 6x6 grid with A-F across the top and 1-6 down the side,
//  inside a "sewer pipe" frame.
//
//  Oski is drawn ONCE on top of the grid and moved with .offset.
//  Because GameView changes his position inside withAnimation,
//  SwiftUI slides him smoothly from one cell to the next.
//

import SwiftUI

struct MazeGridView: View {
    @Environment(GameViewModel.self) private var game

    let cellSize: CGFloat = 44
    let spacing: CGFloat = 5
    let labelWidth: CGFloat = 18

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            // Column letters A-F
            HStack(spacing: spacing) {
                Color.clear.frame(width: labelWidth, height: 1)   // empty corner above the row numbers
                ForEach(Position.columnLetters, id: \.self) { letter in
                    Text(letter)
                        .frame(width: cellSize)
                }
            }
            .font(.system(size: 13, weight: .bold, design: .rounded))
            .foregroundStyle(Color.white.opacity(0.7))
            .padding(.leading, 8 - spacing)   // so each letter sits right above its column

            HStack(alignment: .top, spacing: 0) {
                // Row numbers 1-6
                VStack(spacing: spacing) {
                    ForEach(0..<Maze.size, id: \.self) { row in
                        Text("\(row + 1)")
                            .font(.system(size: 13, weight: .bold, design: .rounded))
                            .foregroundStyle(Color.white.opacity(0.7))
                            .frame(width: labelWidth, height: cellSize)
                    }
                }
                .padding(.top, 8)

                // The cells, inside the pipe frame
                VStack(spacing: spacing) {
                    ForEach(0..<Maze.size, id: \.self) { row in
                        HStack(spacing: spacing) {
                            ForEach(0..<Maze.size, id: \.self) { column in
                                GridCellView(state: game.cellState(at: Position(column: column, row: row)),
                                             size: cellSize)
                            }
                        }
                    }
                }
                .overlay(alignment: .topLeading) {
                    // Oski, moved to his cell: each step over is one cell + one gap.
                    OskiTokenView(size: cellSize)
                        .offset(x: CGFloat(game.oskiPosition.column) * (cellSize + spacing),
                                y: CGFloat(game.oskiPosition.row) * (cellSize + spacing))
                }
                .padding(8)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.oskiNavyDark)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.pipe, lineWidth: 4)
                )
            }
        }
    }
}

// Oski's picture on a gold tile. This is the piece that moves around the grid.
struct OskiTokenView: View {
    let size: CGFloat

    var body: some View {
        Image("oski")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .padding(4)
            .frame(width: size, height: size)
            .background(
                RoundedRectangle(cornerRadius: 7)
                    .fill(Color.oskiGold)
            )
    }
}

#Preview {
    MazeGridView()
        .padding()
        .background(Color.oskiNavy)
        .environment(GameViewModel())
}

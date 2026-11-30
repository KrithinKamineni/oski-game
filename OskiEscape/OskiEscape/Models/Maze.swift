//
//  File.swift
//  
//
//  Created by Andrew Li on 11/25/26.
//


import Foundation

struct Maze {
    // The grid is always 6x6 (A-F, 1-6).
    static let size = 6

    let start: Position
    let exit: Position

    // Every trap in the maze. If a position isn't a key here, it's safe to walk on.
    let hazards: [Position: Hazard]

    // Cells that a clue says are safe. These are shown in green on the grid.
    let safeCells: Set<Position>
    
    // The clues shown to the player.
    let clues: [Clue]
}

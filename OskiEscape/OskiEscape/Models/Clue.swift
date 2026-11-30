//
//  Clue.Swift
//  OskiEscape
//
//  Created by Andrew Li on 11/29/26.
//


import Foundation

struct Position: Hashable {
    var column: Int   // 0-5 means A-F
    var row: Int      // 0-5 means 1-6

    static let columnLetters = ["A", "B", "C", "D", "E", "F"]

    // e.g. (column: 2, row: 1) -> "C2"
    var name: String {
        Position.columnLetters[column] + String(row + 1)
    }

    var isOnGrid: Bool {
        column >= 0 && column <= Maze.size - 1 &&
        row >= 0 && row <= Maze.size - 1
    }

    // The result can be off the grid. That's fine.
    func moved(_ direction: Direction) -> Position {
        switch direction {
        case .up:
            return Position(column: column, row: row - 1)
        case .down:
            return Position(column: column, row: row + 1)
        case .left:
            return Position(column: column - 1, row: row)
        case .right:
            return Position(column: column + 1, row: row)
        }
    }

    func distance(to other: Position) -> Int {
        abs(column - other.column) + abs(row - other.row)
    }
}

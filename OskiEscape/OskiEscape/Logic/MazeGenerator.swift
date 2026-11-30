//
//  LogicPlaceholder.swift
//  OskiEscape
//
//  Created by Krithin K on 11/16/26.
//

//  How it works:
//    1. Pick a random start and a random exit that are far apart.
//    2. Block one whole row or column with a trap, except one "gap" cell.
//       (That row/column never contains the start or the exit.)
//    3. Make the row/column that crosses through the gap completely safe.
//    4. Add a few single-cell traps somewhere else.
//    5. Add one extra "this cell is safe" clue.
//    6. Check there really is a path from start to exit. If not, try again.
//

import Foundation

struct MazeGenerator {

    // How many single-cell traps to add in step 4.
    static let singleTrapCount = 2

    // The start and exit must be at least this many steps apart.
    static let minimumStartToExitDistance = 6

    // Keeps trying until it makes a maze that can be solved.
    // (Almost always succeeds on the first or second try.)
    static func makeMaze() -> Maze {
        while true {
            if let maze = tryToMakeMaze() {
                return maze
            }
        }
    }

    // MARK: - Building one maze

    // Returns a maze, or nil if this attempt didn't work out (then we try again).
    private static func tryToMakeMaze() -> Maze? {
        let allCells = allPositions()

        // 1. Start and exit
        let start = allCells.randomElement()!
        let farCells = allCells.filter { cell in
            cell.distance(to: start) >= minimumStartToExitDistance
        }
        guard let exit = farCells.randomElement() else {
            return nil
        }

        var hazards: [Position: Hazard] = [:]
        var safeCells: Set<Position> = []
        var hazardClues: [Clue] = []
        var safeClues: [Clue] = []

        // 2. Block a whole row OR a whole column (coin flip), except one gap.
        let blockARow = Bool.random()

        // Only rows/columns that don't contain the start or exit can be blocked.
        let possibleLines = (0..<Maze.size).filter { index in
            if blockARow {
                return index != start.row && index != exit.row
            } else {
                return index != start.column && index != exit.column
            }
        }
        guard let lineIndex = possibleLines.randomElement() else {
            return nil
        }

        let blockedLine = blockARow ? cells(inRow: lineIndex) : cells(inColumn: lineIndex)
        let gap = blockedLine.randomElement()!
        let lineHazard = Hazard.all.randomElement()!

        for cell in blockedLine {
            if cell != gap {
                hazards[cell] = lineHazard
            }
        }

        let lineName = blockARow ? "Row \(lineIndex + 1)" : "Column \(Position.columnLetters[lineIndex])"
        hazardClues.append(Clue(text: lineHazard.lineClue(lineName: lineName, except: gap),
                                hazard: lineHazard))

        // 3. The line that crosses the blocked line at the gap is completely safe.
        //    (If we blocked a row, this is a column, and the other way around.)
        let safeLine = blockARow ? cells(inColumn: gap.column) : cells(inRow: gap.row)
        for cell in safeLine {
            safeCells.insert(cell)
        }
        let safeLineName = blockARow ? "Column \(Position.columnLetters[gap.column])" : "Row \(gap.row + 1)"
        safeClues.append(Clue(text: "\(safeLineName) is completely safe.", hazard: nil))

        // 4. Single-cell traps. They can't be on the start, the exit,
        //    a cell that's already a trap, or a cell we promised is safe.
        var openCells = allCells.filter { cell in
            cell != start && cell != exit && hazards[cell] == nil && !safeCells.contains(cell)
        }
        openCells.shuffle()

        for _ in 0..<singleTrapCount {
            guard let cell = openCells.popLast() else {
                return nil
            }
            let hazard = Hazard.all.randomElement()!
            hazards[cell] = hazard
            hazardClues.append(Clue(text: hazard.cellClue(for: cell), hazard: hazard))
        }

        // 5. One extra safe cell (any open cell that wasn't used as a trap).
        if let extraSafeCell = openCells.randomElement() {
            safeCells.insert(extraSafeCell)
            safeClues.append(Clue(text: "\(extraSafeCell.name) is safe.", hazard: nil))
        }

        // 6. Make sure the maze can actually be solved.
        guard hasPath(from: start, to: exit, avoiding: hazards) else {
            return nil
        }

        return Maze(start: start,
                    exit: exit,
                    hazards: hazards,
                    safeCells: safeCells,
                    clues: hazardClues + safeClues)
    }

    // MARK: - Helpers

    // All 36 cells on the grid.
    private static func allPositions() -> [Position] {
        var result: [Position] = []
        for row in 0..<Maze.size {
            for column in 0..<Maze.size {
                result.append(Position(column: column, row: row))
            }
        }
        return result
    }

    private static func cells(inRow row: Int) -> [Position] {
        return (0..<Maze.size).map { column in Position(column: column, row: row) }
    }

    private static func cells(inColumn column: Int) -> [Position] {
        return (0..<Maze.size).map { row in Position(column: column, row: row) }
    }

    // Breadth-first search: spreads out from the start one step at a time,
    // never stepping on a trap. Returns true if it ever reaches the exit.
    private static func hasPath(from start: Position, to exit: Position, avoiding hazards: [Position: Hazard]) -> Bool {
        var visited: Set<Position> = [start]
        var cellsToCheck: [Position] = [start]

        while !cellsToCheck.isEmpty {
            let current = cellsToCheck.removeFirst()
            if current == exit {
                return true
            }

            for direction in Direction.all {
                let next = current.moved(direction)
                if next.isOnGrid && hazards[next] == nil && !visited.contains(next) {
                    visited.insert(next)
                    cellsToCheck.append(next)
                }
            }
        }
        return false
    }
}

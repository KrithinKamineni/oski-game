//
//  GameViewModel.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//



import Foundation
import Observation

// What happened after the player tried to move.
enum MoveResult {
    case moved          // Oski stepped onto a safe cell
    case hitWall        // tried to walk off the grid -> error
    case hitHazard      // stepped on a trap, got pushed back -> error
    case escaped        // reached the exit!
    case ignored        // game already won, extra taps do nothing
}

// What a single grid cell should look like.
enum CellState {
    case empty
    case safe
    case exit
    case revealedHazard(Hazard)   // a trap the player already stepped on
}

// @Observable means any view that reads these properties
// redraws automatically when they change, just like @State.
// @MainActor makes sure the timer always updates the screen safely.
@MainActor
@Observable
class GameViewModel {
    var maze: Maze
    var oskiPosition: Position
    var errors = 0
    var secondsElapsed = 0
    var hasEscaped = false

    // Traps the player has stepped on. They stay visible after that.
    var revealedHazards: Set<Position> = []

    // Short message under the grid, like "Flood at C2! Oski got pushed back."
    var message = "Use the arrows to guide Oski to the exit."

    // The running timer (see startTimer below).
    private var timerTask: Task<Void, Never>?

    init() {
        let firstMaze = MazeGenerator.makeMaze()
        maze = firstMaze
        oskiPosition = firstMaze.start
    }

    // MARK: - Starting and resetting

    // Brand new random maze. Used by "Start Game" and "Play Another Maze".
    func startNewMaze() {
        maze = MazeGenerator.makeMaze()
        resetMaze()
    }

    // Same maze, back to the start, with time and errors cleared.
    func resetMaze() {
        oskiPosition = maze.start
        errors = 0
        secondsElapsed = 0
        hasEscaped = false
        revealedHazards = []
        message = "Use the arrows to guide Oski to the exit."
        startTimer()
    }

    // MARK: - Moving

    // Try to move Oski one cell. Returns what happened so the view can react
    // (shake the grid, go to the victory screen, etc).
    func move(_ direction: Direction) -> MoveResult {
        // Game is over, ignore extra taps.
        if hasEscaped {
            return .ignored
        }

        let next = oskiPosition.moved(direction)

        // 1. Trying to leave the 6x6 grid counts as an error.
        if !next.isOnGrid {
            errors += 1
            message = "That's the sewer wall. Oski can't go that way."
            return .hitWall
        }

        // 2. Stepping on a trap: error, Oski stays where he was ("pushed back"),
        //    and the trap is revealed on the grid.
        if let hazard = maze.hazards[next] {
            errors += 1
            revealedHazards.insert(next)
            message = "\(hazard.title) at \(next.name)! Oski got pushed back."
            return .hitHazard
        }

        // 3. Safe step.
        oskiPosition = next

        // 4. Did we reach the exit?
        if oskiPosition == maze.exit {
            hasEscaped = true
            stopTimer()
            message = "Oski escaped!"
            return .escaped
        }

        message = "Oski is at \(oskiPosition.name)."
        return .moved
    }

    // MARK: - What each cell looks like

    func cellState(at position: Position) -> CellState {
        if position == maze.exit {
            return .exit
        }
        if revealedHazards.contains(position), let hazard = maze.hazards[position] {
            return .revealedHazard(hazard)
        }
        if maze.safeCells.contains(position) {
            return .safe
        }
        return .empty
    }

    // MARK: - Timer

    // Starts counting seconds. Task.sleep pauses this loop for one second
    // WITHOUT freezing the rest of the app.
    func startTimer() {
        stopTimer()
        timerTask = Task {
            while !Task.isCancelled {
                try? await Task.sleep(for: .seconds(1))
                if Task.isCancelled {
                    break
                }
                secondsElapsed += 1
            }
        }
    }

    func stopTimer() {
        timerTask?.cancel()
        timerTask = nil
    }

    // Time as "m:ss", e.g. 134 seconds -> "2:14".
    var formattedTime: String {
        let minutes = secondsElapsed / 60
        let seconds = secondsElapsed % 60
        if seconds < 10 {
            return "\(minutes):0\(seconds)"
        } else {
            return "\(minutes):\(seconds)"
        }
    }
}

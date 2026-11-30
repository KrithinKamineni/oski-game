//
//  ModelsPlaceholder.swift
//  OskiEscape
//
//  Created by Krithin K on 11/16/26.
//

import Foundation

enum Direction {
    case up
    case down
    case left
    case right

    // Every direction in one array, so we can loop over them (used by the maze generator).
    static let all: [Direction] = [.up, .down, .left, .right]
}

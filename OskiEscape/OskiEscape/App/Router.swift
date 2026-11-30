//
//  AppPlaceholder.swift
//  OskiEscape
//
//  Created by Krithin K on 11/16/26.
//

import Foundation
import Observation

// Every screen we can push. Hashable is required by navigationDestination(for:).
enum Screen: Hashable {
    case game
    case victory
}

@MainActor
@Observable
class Router {
    var path: [Screen] = []

    func goToGame() {
        path = [.game]
    }

    func goToVictory() {
        path.append(.victory)
    }

    func goHome() {
        path = []
    }
}

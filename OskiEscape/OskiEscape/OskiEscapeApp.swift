//
//  OskiEscapeApp.swift
//  OskiEscape
//
//  Created by Krithin K on 11/16/26.
//

//  Where the app starts. We create ONE GameViewModel and ONE Router here and put
//  them in the environment, so every screen can use them without passing them
//  down by hand.
//

import SwiftUI
import SwiftData

@main
struct OskiEscapeApp: App {
    @State private var game = GameViewModel()
    @State private var router = Router()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(game)
                .environment(router)
                .preferredColorScheme(.dark)
        }
        // Creates the database for GameRecord and shares the modelContext with every view
        .modelContainer(for: GameRecord.self)
    }
}

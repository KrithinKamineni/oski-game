//
//  RootView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/30/26.
//

//  Holds the NavigationStack and decides which view to show for each Screen.
//

import SwiftUI
import SwiftData

struct RootView: View {
    @Environment(Router.self) private var router

    var body: some View {
        // NavigationStack needs a Binding to the path ($router.path).
        // @Bindable turns our @Observable router into something we can make bindings from
        // (Lecture 5: @Bindable).
        @Bindable var router = router

        NavigationStack(path: $router.path) {
            StartView()
                .navigationDestination(for: Screen.self) { screen in
                    switch screen {
                    case .game:
                        GameView()
                    case .victory:
                        VictoryView()
                    }
                }
        }
    }
}

#Preview {
    RootView()
        .environment(GameViewModel())
        .environment(Router())
        .modelContainer(for: GameRecord.self, inMemory: true)
}

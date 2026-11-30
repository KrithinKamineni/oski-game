//
//  Clue.Swift
//  OskiEscape
//
//  Created by Andrew Li on 11/29/26.
//


import Foundation

struct Clue: Identifiable {
    let id = UUID()
    let text: String
    let hazard: Hazard?

    var isSafeClue: Bool {
        return hazard == nil
    }
}

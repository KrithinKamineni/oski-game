//
//  GameRecord.swift
//  OskiEscape
//
//  Created by Krithin K on 11/30/26.
//

import Foundation
import SwiftData

// @Model turns this class into one SwiftData saves to the phone (Lecture 9).
@Model
class GameRecord {
    var date: Date
    var seconds: Int
    var errors: Int

    init(seconds: Int, errors: Int) {
        self.date = Date()
        self.seconds = seconds
        self.errors = errors
    }

    // "m:ss", same format as the game timer.
    var formattedTime: String {
        let minutes = seconds / 60
        let leftover = seconds % 60
        if leftover < 10 {
            return "\(minutes):0\(leftover)"
        } else {
            return "\(minutes):\(leftover)"
        }
    }
}

//
//  CelebratingOski.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//


//  Oski in a big gold circle with confetti around him.
//  When `celebrate` becomes true, Oski grows to full size and the confetti
//  flies out from behind him.
//

import SwiftUI

struct CelebratingOskiView: View {
    let celebrate: Bool

    var body: some View {
        ZStack {
            ConfettiView(burst: celebrate)

            // Gold circle with a darker edge underneath (same trick as our buttons)
            Circle()
                .fill(Color.oskiGoldDark)
                .frame(width: 220, height: 220)
                .offset(y: 8)
            Circle()
                .fill(Color.oskiGold)
                .frame(width: 220, height: 220)

            Image("oski")
                .resizable()
                .aspectRatio(contentMode: .fit)
                .frame(width: 180, height: 180)
                .rotationEffect(Angle(degrees: celebrate ? 0 : -15))
        }
        .scaleEffect(celebrate ? 1 : 0.3)
    }
}

// Little gold and white pieces arranged in a ring around Oski.
struct ConfettiView: View {
    let burst: Bool

    // One piece of confetti.
    struct Piece: Identifiable {
        let id: Int
        let angle: Double      // where around the circle (degrees)
        let distance: Double   // how far from the center
        let isGold: Bool

        // Where this piece ends up, in points from the center.
        var x: Double {
            return cos(angle * .pi / 180) * distance
        }
        var y: Double {
            return sin(angle * .pi / 180) * distance
        }
    }

    // 16 pieces spread evenly around a circle.
    let pieces: [Piece] = (0..<16).map { index in
        let angle: Double = Double(index) * 22.5
        let distance: Double = index % 2 == 0 ? 150 : 128
        let isGold: Bool = index % 3 != 0
        return Piece(id: index, angle: angle, distance: distance, isGold: isGold)
    }

    var body: some View {
        ZStack {
            ForEach(pieces) { piece in
                RoundedRectangle(cornerRadius: 1.5)
                    .fill(piece.isGold ? Color.oskiGold : Color.white)
                    .frame(width: 6, height: 14)
                    .rotationEffect(Angle(degrees: piece.angle + 30))
                    .offset(x: burst ? piece.x : 0,
                            y: burst ? piece.y : 0)
                    .opacity(burst ? 1 : 0)
            }
        }
    }
}

#Preview {
    CelebratingOskiView(celebrate: true)
        .frame(width: 350, height: 350)
        .background(Color.oskiNavy)
}

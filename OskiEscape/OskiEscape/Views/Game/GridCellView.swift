//
//  GridCellView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//
//  How a single square on the grid looks.
//

import SwiftUI

struct GridCellView: View {
    let state: CellState
    let size: CGFloat

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 7)
                .fill(backgroundColor)

            icon
        }
        .frame(width: size, height: size)
    }

    private var backgroundColor: Color {
        switch state {
        case .empty:
            return .stone
        case .safe:
            return .safeGreen
        case .exit:
            return .stone
        case .revealedHazard(let hazard):
            return Color.color(for: hazard).opacity(0.35)
        }
    }

    // Small symbol drawn on the cell (nothing on plain cells).
    @ViewBuilder
    private var icon: some View {
        switch state {
        case .empty:
            EmptyView()
        case .safe:
            Image(systemName: "checkmark")
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(Color.oskiNavy.opacity(0.55))
        case .exit:
            ExitHatchView(size: size * 0.8)
        case .revealedHazard(let hazard):
            Image(systemName: hazard.iconName)
                .font(.system(size: 18, weight: .bold))
                .foregroundStyle(Color.color(for: hazard))
        }
    }
}

// The exit: a round sewer hatch with a ladder-style symbol.
struct ExitHatchView: View {
    let size: CGFloat

    var body: some View {
        ZStack {
            Circle()
                .fill(Color.oskiNavy)
            Circle()
                .stroke(Color.oskiGold, lineWidth: 2)
                .padding(3)
            Image(systemName: "flag.checkered")
                .font(.system(size: size * 0.4, weight: .bold))
                .foregroundStyle(Color.oskiGold)
        }
        .frame(width: size, height: size)
    }
}

#Preview {
    HStack {
        GridCellView(state: .empty, size: 44)
        GridCellView(state: .safe, size: 44)
        GridCellView(state: .exit, size: 44)
        GridCellView(state: .revealedHazard(.flood), size: 44)
        GridCellView(state: .revealedHazard(.gasLeak), size: 44)
        GridCellView(state: .revealedHazard(.mud), size: 44)
    }
    .padding()
    .background(Color.oskiNavy)
}

//
//  DPadView.swift
//  OskiEscape
//
//  Created by Krithin K on 11/29/26.
//

//
//  Bottom-right of the game screen: arrow buttons laid out like a game controller.
//
//  `onMove` is a closure. DPadView doesn't know the game rules;
//  it just tells its parent which arrow was pressed.
//

import SwiftUI

struct DPadView: View {
    let onMove: (Direction) -> Void

    let buttonSize: CGFloat = 46
    let spacing: CGFloat = 4

    var body: some View {
        VStack(spacing: spacing) {
            PipeIconButton(systemName: "arrow.up", size: buttonSize) {
                onMove(.up)
            }

            HStack(spacing: spacing) {
                PipeIconButton(systemName: "arrow.left", size: buttonSize) {
                    onMove(.left)
                }

                // Center of the D-pad (not a button)
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.oskiNavyDark)
                    .frame(width: buttonSize, height: buttonSize)
                    .overlay(
                        Circle()
                            .fill(Color.pipe)
                            .frame(width: 10, height: 10)
                    )

                PipeIconButton(systemName: "arrow.right", size: buttonSize) {
                    onMove(.right)
                }
            }

            PipeIconButton(systemName: "arrow.down", size: buttonSize) {
                onMove(.down)
            }
        }
    }
}

#Preview {
    DPadView { direction in
        print("Pressed \(direction)")
    }
    .padding()
    .background(Color.oskiNavy)
}

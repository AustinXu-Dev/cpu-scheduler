//
//  ControlPanelView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct ControlPanelView: View {
    let isRunning: Bool
    let isPaused: Bool
    let hasProcesses: Bool
    let onStart: () -> Void
    let onPause: () -> Void
    let onResume: () -> Void
    let onReset: () -> Void
    let onStep: () -> Void
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 16) {
                if !isRunning {
                    ControlButton(
                        icon: "play.fill",
                        label: "Start",
                        color: .green,
                        action: onStart,
                        disabled: !hasProcesses
                    )
                } else if isPaused {
                    ControlButton(
                        icon: "play.fill",
                        label: "Resume",
                        color: .green,
                        action: onResume
                    )
                } else {
                    ControlButton(
                        icon: "pause.fill",
                        label: "Pause",
                        color: .orange,
                        action: onPause
                    )
                }
                
                ControlButton(
                    icon: "arrow.clockwise",
                    label: "Reset",
                    color: .red,
                    action: onReset
                )
                
                ControlButton(
                    icon: "forward.frame.fill",
                    label: "Step",
                    color: .blue,
                    action: onStep,
                    disabled: isRunning && !isPaused
                )
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.1), radius: 10, y: -2)
    }
}

//
//  ProcessInfoCard.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct ProcessInfoCard: View {
    let process: Process
    var onDelete: (() -> Void)? = nil  // NEW: Optional delete action
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Circle()
                        .fill(process.color)
                        .frame(width: 10, height: 10)
                    Text(process.name)
                        .font(.headline)
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    InfoRow(icon: "clock", label: "Arrival", value: "\(process.arrivalTime)")
                    InfoRow(icon: "hourglass", label: "Burst", value: "\(process.burstTime)")
                    InfoRow(icon: "star.fill", label: "Priority", value: "\(process.priority)")
                }
                .font(.caption)
                
                if process.state == .terminated {
                    Divider()
                    VStack(alignment: .leading, spacing: 4) {
                        InfoRow(icon: "timer", label: "Wait", value: "\(process.waitingTime)", color: .orange)
                        InfoRow(icon: "checkmark.circle", label: "Turnaround", value: "\(process.turnaroundTime)", color: .green)
                    }
                    .font(.caption)
                }
            }
            .padding(12)
            .frame(width: 140)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(process.color.opacity(0.1))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(process.color, lineWidth: 1.5)
                    )
            )
            
            // Delete button overlay (only if onDelete is provided and process not running)
            if let onDelete = onDelete, process.state != .running {
                Button(action: onDelete) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title3)
                        .foregroundColor(.red)
                        .background(
                            Circle()
                                .fill(Color.white)
                                .frame(width: 20, height: 20)
                        )
                }
                .offset(x: 8, y: -8)
            }
        }
    }
}

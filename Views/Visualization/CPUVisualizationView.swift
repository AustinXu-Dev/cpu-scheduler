//
//  CPUVisualizationView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct CPUVisualizationView: View {
    let currentProcess: Process?
    let currentTime: Int
    
    var body: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "cpu.fill")
                    .foregroundColor(.blue)
                Text("CPU Core")
                    .font(.headline)
                Spacer()
                Text("Time: \(currentTime)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(
                        LinearGradient(
                            colors: [Color.gray.opacity(0.1), Color.gray.opacity(0.2)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(minHeight: 150)
                
                if let process = currentProcess {
                    ProcessCardView(process: process, showDetails: true)
                        .transition(.scale.combined(with: .opacity))
                } else {
                    VStack(spacing: 8) {
                        Image(systemName: "moon.zzz.fill")
                            .font(.system(size: 40))
                            .foregroundColor(.gray.opacity(0.5))
                        Text("Idle")
                            .font(.title3)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .animation(.spring(response: 0.4), value: currentProcess?.id)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
    }
}

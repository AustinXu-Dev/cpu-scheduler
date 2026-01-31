//
//  TimeQuantumControl.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct TimeQuantumControl: View {
    @Binding var timeQuantum: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "timer")
                    .foregroundColor(.orange)
                Text("Time Quantum")
                    .font(.headline)
                Spacer()
                Text("\(timeQuantum) ms")
                    .font(.title3.bold())
                    .foregroundColor(.orange)
            }
            
            HStack {
                Text("1")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Slider(value: Binding(
                    get: { Double(timeQuantum) },
                    set: { timeQuantum = Int($0) }
                ), in: 1...10, step: 1)
                .accentColor(.orange)
                
                Text("5")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Text("Each process gets \(timeQuantum) time unit\(timeQuantum > 1 ? "s" : "") before switching")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color.orange.opacity(0.1))
        .cornerRadius(12)
    }
}

//
//  ProcessCardView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct ProcessCardView: View {
    let process: Process
    let showDetails: Bool
    
    var body: some View {
        VStack(spacing: 8) {
            // Process Icon and Name
            HStack {
                Circle()
                    .fill(process.color)
                    .frame(width: 12, height: 12)
                
                Text(process.name)
                    .font(showDetails ? .title2.bold() : .headline)
            }
            
            if showDetails {
                VStack(spacing: 4) {
                    DetailRow(label: "Burst Time", value: "\(process.burstTime)ms")
                    DetailRow(label: "Remaining", value: "\(process.remainingTime)ms")
                    DetailRow(label: "Priority", value: "\(process.priority)")
                }
                .font(.subheadline)
            }
            
            // Progress Bar (if showing details and process is running)
            if showDetails && process.remainingTime < process.burstTime {
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color.gray.opacity(0.2))
                        
                        RoundedRectangle(cornerRadius: 4)
                            .fill(process.color)
                            .frame(width: geometry.size.width * CGFloat(process.burstTime - process.remainingTime) / CGFloat(process.burstTime))
                    }
                }
                .frame(height: 6)
            }
            
            // State Badge
            Text(process.state.rawValue)
                .font(.caption.bold())
                .foregroundColor(.white)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(process.state.color)
                .cornerRadius(8)
        }
        .padding()
        .frame(minWidth: showDetails ? nil : 100)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(process.color.opacity(0.15))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(process.color, lineWidth: 2)
                )
        )
    }
}

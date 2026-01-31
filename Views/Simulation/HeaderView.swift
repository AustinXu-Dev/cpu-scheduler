//
//  HeaderView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct HeaderView: View {
    let algorithm: SchedulingAlgorithm
    let onAlgorithmChange: (SchedulingAlgorithm) -> Void
    let onShowTutorial: () -> Void
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("CPU Scheduler")
                    .font(.title2.bold())
                
                Menu {
                    ForEach(SchedulingAlgorithm.allCases, id: \.self) { algo in
                        Button(action: { onAlgorithmChange(algo) }) {
                            Label(algo.rawValue, systemImage: algo.icon)
                        }
                    }
                } label: {
                    HStack {
                        Image(systemName: algorithm.icon)
                        Text(algorithm.rawValue)
                        Image(systemName: "chevron.down")
                    }
                    .font(.subheadline)
                    .foregroundColor(.blue)
                }
            }
            
            Spacer()
            
            Button(action: onShowTutorial) {
                Image(systemName: "questionmark.circle.fill")
                    .font(.title2)
                    .foregroundColor(.blue)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
    }
}

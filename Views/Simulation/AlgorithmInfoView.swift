//
//  AlgorithmInfoView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct AlgorithmInfoView: View {
    let algorithm: SchedulingAlgorithm
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: algorithm.icon)
                    .foregroundColor(.blue)
                Text(algorithm.rawValue)
                    .font(.headline)
            }
            
            Text(algorithm.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(12)
    }
}

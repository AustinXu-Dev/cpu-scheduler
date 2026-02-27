//
//  ReadyQueueView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct ReadyQueueView: View {
    let processes: [Process]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "list.bullet.rectangle.fill")
                    .foregroundColor(.orange)
                Text("Ready Queue")
                    .font(.headline)
                Spacer()
                Text("\(processes.count) process\(processes.count == 1 ? "" : "es")")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            if processes.isEmpty {
                Spacer(minLength: 0)
                HStack {
                    Spacer()
                    VStack(spacing: 8) {
                        Image(systemName: "tray")
                            .font(.largeTitle)
                            .foregroundColor(.gray.opacity(0.5))
                        Text("Queue is Empty")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    Spacer()
                }
                Spacer(minLength: 0)
            } else {
                Spacer(minLength: 0)
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(Array(processes.enumerated()), id: \.element.id) { index, process in
                            VStack(spacing: 4) {
                                ProcessCardView(process: process, showDetails: false)
                                if index < processes.count - 1 {
                                    Image(systemName: "arrow.right")
                                        .foregroundColor(.gray)
                                        .font(.caption)
                                }
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
                Spacer(minLength: 0)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
    }
}

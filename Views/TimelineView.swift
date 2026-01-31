//
//  TimelineView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct TimelineView: View {
    let events: [TimelineEvent]
    let currentTime: Int
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "chart.bar.fill")
                    .foregroundColor(.green)
                Text("Execution Timeline")
                    .font(.headline)
                Spacer()
            }
            
            ScrollView(.horizontal, showsIndicators: true) {
                VStack(alignment: .leading, spacing: 8) {
                    // Timeline bars
                    HStack(spacing: 0) {
                        ForEach(events) { event in
                            TimelineBar(event: event)
                        }
                    }
                    
                    // Time markers
                    HStack(spacing: 0) {
                        ForEach(0...currentTime, id: \.self) { time in
                            Text("\(time)")
                                .font(.caption2)
                                .frame(width: 40)
                                .foregroundColor(.secondary)
                        }
                    }
                }
                .padding(.vertical, 8)
            }
            
            // Legend
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(uniqueProcesses, id: \.name) { process in
                        HStack(spacing: 6) {
                            Circle()
                                .fill(process.color)
                                .frame(width: 10, height: 10)
                            Text(process.name)
                                .font(.caption)
                        }
                    }
                }
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
    }
    
    private var uniqueProcesses: [(name: String, color: Color)] {
        var seen = Set<String>()
        var result: [(name: String, color: Color)] = []
        
        for event in events {
            if !seen.contains(event.processName) {
                seen.insert(event.processName)
                result.append((name: event.processName, color: event.processColor))
            }
        }
        
        return result
    }
}

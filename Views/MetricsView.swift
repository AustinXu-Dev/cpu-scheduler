//
//  MetricsView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct MetricsView: View {
    let metrics: SimulatorMetrics
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .foregroundColor(.blue)
                Text("Performance Metrics")
                    .font(.headline)
                Spacer()
            }
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                MetricCard(
                    icon: "clock.fill",
                    title: "Avg Waiting Time",
                    value: String(format: "%.1f ms", metrics.averageWaitingTime),
                    color: .orange
                )
                
                MetricCard(
                    icon: "timer",
                    title: "Avg Turnaround",
                    value: String(format: "%.1f ms", metrics.averageTurnaroundTime),
                    color: .green
                )
                
                MetricCard(
                    icon: "gauge.high",
                    title: "CPU Utilization",
                    value: String(format: "%.1f%%", metrics.cpuUtilization),
                    color: .blue
                )
                
                MetricCard(
                    icon: "speedometer",
                    title: "Throughput",
                    value: String(format: "%.2f p/ms", metrics.throughput),
                    color: .purple
                )
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
    }
}


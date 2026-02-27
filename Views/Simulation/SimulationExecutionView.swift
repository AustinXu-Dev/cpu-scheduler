//
//  SimulationExecutionView.swift
//  CPU
//
//  Created by Austin Xu on 27/02/2026.
//

import SwiftUI

struct SimulationExecutionView: View {
    @ObservedObject var scheduler: ProcessScheduler
    @Binding var isPresented: Bool
    let algorithm: SchedulingAlgorithm

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                // Algorithm badge
                HStack {
                    Label(algorithm.rawValue, systemImage: "cpu")
                        .font(.subheadline.bold())
                        .foregroundColor(.blue)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(20)

                    Spacer()

                    Text("Time: \(scheduler.currentTime)")
                        .font(.headline.monospacedDigit())
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)
                .padding(.top, 8)

                ScrollView {
                    VStack(spacing: 20) {
                        // CPU Core + Ready Queue side by side
                        HStack(alignment: .top, spacing: 12) {
                            CPUVisualizationView(
                                currentProcess: scheduler.currentProcess,
                                currentTime: scheduler.currentTime
                            )
                            .frame(maxWidth: .infinity, maxHeight: .infinity)

                            ReadyQueueView(
                                processes: scheduler.readyQueue
                            )
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                        .fixedSize(horizontal: false, vertical: true)

                        // Timeline
                        if !scheduler.timeline.isEmpty {
                            TimelineView(
                                events: scheduler.timeline,
                                currentTime: scheduler.currentTime
                            )
                        }

                        // Process Status List
                        processStatusSection

                        // Metrics (shown when simulation completes)
                        if scheduler.metrics.averageWaitingTime > 0 {
                            MetricsView(metrics: scheduler.metrics)
                        }
                    }
                    .padding()
                }

                // Control Panel
                controlPanel
            }
            .navigationTitle("Simulation")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        scheduler.pause()
                        isPresented = false
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.secondary)
                            .font(.title3)
                    }
                }
            }
        }
        .navigationViewStyle(.stack)
    }

    // MARK: - Process Status Section
    private var processStatusSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "list.bullet.rectangle.fill")
                    .foregroundColor(.purple)
                Text("Process Status")
                    .font(.headline)
                Spacer()
            }

            ForEach(scheduler.processes) { process in
                HStack(spacing: 12) {
                    Circle()
                        .fill(process.color)
                        .frame(width: 12, height: 12)

                    Text(process.name)
                        .font(.subheadline.bold())

                    Spacer()

                    stateLabel(for: process.state)

                    if process.state == .running {
                        Text("\(process.remainingTime)ms left")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    } else if process.state == .terminated {
                        Text("Wait: \(process.waitingTime)ms")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color(.tertiarySystemBackground))
                .cornerRadius(10)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
    }

    private func stateLabel(for state: ProcessState) -> some View {
        Text(state.rawValue)
            .font(.caption.bold())
            .foregroundColor(.white)
            .padding(.horizontal, 8)
            .padding(.vertical, 3)
            .background(stateColor(for: state))
            .cornerRadius(8)
    }

    private func stateColor(for state: ProcessState) -> Color {
        switch state {
        case .new: return .gray
        case .ready: return .orange
        case .running: return .green
        case .waiting: return .yellow
        case .terminated: return .blue
        }
    }

    // MARK: - Control Panel
    private var controlPanel: some View {
        HStack(spacing: 12) {
            if !scheduler.isRunning {
                // Simulation finished
                compactButton(icon: "checkmark.circle.fill", label: "Done", color: .green) {
                    isPresented = false
                }
                compactButton(icon: "arrow.clockwise", label: "Reset", color: .red) {
                    scheduler.reset()
                    isPresented = false
                }
            } else if scheduler.isPaused {
                ControlButton(
                    icon: "play.fill",
                    label: "Resume",
                    color: .green,
                    action: { scheduler.resume() }
                )
                ControlButton(
                    icon: "arrow.clockwise",
                    label: "Reset",
                    color: .red,
                    action: {
                        scheduler.reset()
                        isPresented = false
                    }
                )
                ControlButton(
                    icon: "forward.frame.fill",
                    label: "Step",
                    color: .blue,
                    action: { scheduler.step() }
                )
            } else {
                ControlButton(
                    icon: "pause.fill",
                    label: "Pause",
                    color: .orange,
                    action: { scheduler.pause() }
                )
                ControlButton(
                    icon: "arrow.clockwise",
                    label: "Reset",
                    color: .red,
                    action: {
                        scheduler.reset()
                        isPresented = false
                    }
                )
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 10)
        .background(Color(.systemBackground))
        .shadow(color: .black.opacity(0.1), radius: 10, y: -2)
    }

    private func compactButton(icon: String, label: String, color: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.subheadline)
                Text(label)
                    .font(.subheadline.bold())
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .background(color.opacity(0.2))
            .foregroundColor(color)
            .cornerRadius(10)
        }
    }
}

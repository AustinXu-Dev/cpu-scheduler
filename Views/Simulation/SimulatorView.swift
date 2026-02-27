//
//  SimulatorView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct SimulatorView: View {
    @StateObject private var scheduler = ProcessScheduler()
    @State private var showTutorial = true
    @State private var selectedAlgorithm: SchedulingAlgorithm = .fcfs
    @State private var timeQuantum: Int = 2
    @State private var showAddProcessSheet = false
    @State private var showSimulation = false

    var body: some View {
        ZStack {
            VStack(spacing: 0) {
                // Header
                HeaderView(
                    algorithm: selectedAlgorithm,
                    onAlgorithmChange: { newAlgorithm in
                        selectedAlgorithm = newAlgorithm
                        scheduler.algorithm = newAlgorithm
                        scheduler.reset()
                    },
                    onShowTutorial: { showTutorial = true }
                )

                ScrollView {
                    VStack(spacing: 24) {
                        // Algorithm Info
                        AlgorithmInfoView(algorithm: selectedAlgorithm)
                        if selectedAlgorithm == .roundRobin {
                            TimeQuantumControl(timeQuantum: $timeQuantum)
                                .onChange(of: timeQuantum) { newValue in
                                    scheduler.timeQuantum = newValue
                                }
                                .transition(.move(edge: .top).combined(with: .opacity))
                        }

                        // Process List
                        ProcessListView(
                            processes: scheduler.processes,
                            onAddRandom: { scheduler.addRandomProcess() },
                            onAddCustom: { showAddProcessSheet = true },
                            onAddBulk: { count in scheduler.addMultipleRandomProcesses(count: count) },
                            onRemove: { processId in scheduler.removeProcess(id: processId) }
                        )
                    }
                    .padding()
                    .animation(.easeInOut, value: selectedAlgorithm)
                }

                // Start Button
                VStack(spacing: 12) {
                    Button(action: {
                        scheduler.start()
                        showSimulation = true
                    }) {
                        HStack(spacing: 10) {
                            Image(systemName: "play.fill")
                                .font(.title3)
                            Text("Start Simulation")
                                .font(.headline)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(scheduler.processes.isEmpty ? Color.gray.opacity(0.3) : Color.green)
                        .foregroundColor(scheduler.processes.isEmpty ? .gray : .white)
                        .cornerRadius(14)
                    }
                    .disabled(scheduler.processes.isEmpty)
                }
                .padding()
                .background(Color(.systemBackground))
                .shadow(color: .black.opacity(0.1), radius: 10, y: -2)
            }
            .sheet(isPresented: $showAddProcessSheet) {
                AddProcessSheet(scheduler: scheduler, isPresented: $showAddProcessSheet)
            }
            .fullScreenCover(isPresented: $showSimulation) {
                SimulationExecutionView(
                    scheduler: scheduler,
                    isPresented: $showSimulation,
                    algorithm: selectedAlgorithm
                )
            }

            if showTutorial {
                TutorialView(
                    isPresented: $showTutorial,
                    onComplete: {
                        scheduler.addSampleProcesses()
                    }
                )
            }
        }
        .onAppear {
            scheduler.algorithm = selectedAlgorithm
        }
    }
}

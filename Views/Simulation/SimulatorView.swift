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
                        
                        // CPU Visualization
                        CPUVisualizationView(
                            currentProcess: scheduler.currentProcess,
                            currentTime: scheduler.currentTime
                        )
                        
                        // Ready Queue
                        ReadyQueueView(
                            processes: scheduler.readyQueue
                        )
                        
                        // Timeline
                        if !scheduler.timeline.isEmpty {
                            TimelineView(
                                events: scheduler.timeline,
                                currentTime: scheduler.currentTime
                            )
                        }
                        
                        // Process List
                        ProcessListView(
                            processes: scheduler.processes,
                            onAddRandom: { scheduler.addRandomProcess() },
                            onAddCustom: { showAddProcessSheet = true },
                            onAddBulk: { count in scheduler.addMultipleRandomProcesses(count: count) },
                            onRemove: { processId in scheduler.removeProcess(id: processId) }
                        )
                        
                        // Metrics
                        if scheduler.metrics.averageWaitingTime > 0 {
                            MetricsView(metrics: scheduler.metrics)
                        }
                    }
                    .padding()
                    .animation(.easeInOut, value: selectedAlgorithm)
                }
                
                // Control Panel
                ControlPanelView(
                    isRunning: scheduler.isRunning,
                    isPaused: scheduler.isPaused,
                    hasProcesses: !scheduler.processes.isEmpty,
                    onStart: { scheduler.start() },
                    onPause: { scheduler.pause() },
                    onResume: { scheduler.resume() },
                    onReset: { scheduler.reset() },
                    onStep: { scheduler.step() }
                )
            }
            .sheet(isPresented: $showAddProcessSheet) {
                AddProcessSheet(scheduler: scheduler, isPresented: $showAddProcessSheet)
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

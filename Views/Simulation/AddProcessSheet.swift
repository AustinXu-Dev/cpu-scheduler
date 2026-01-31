//
//  File.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct AddProcessSheet: View {
    @ObservedObject var scheduler: ProcessScheduler
    @Binding var isPresented: Bool
    
    @State private var processName = ""
    @State private var arrivalTime = 1
    @State private var burstTime = 5
    @State private var priority = 3
    @State private var selectedColor = Color.blue
    @State private var showDuplicateAlert = false
    
    let colors: [Color] = [.red, .green, .blue, .orange, .purple, .pink, .cyan, .indigo]
    
    var hasDuplicateArrivalTime: Bool {
        scheduler.processes.contains { $0.arrivalTime == arrivalTime }
    }
    
    var body: some View {
        NavigationView {
            Form {
                Section("Process Details") {
                    TextField("Process Name", text: $processName)
                        .autocorrectionDisabled()
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Stepper("Arrival Time: \(arrivalTime)", value: $arrivalTime, in: 1...20)  // Changed from 0...20
                        
                        if hasDuplicateArrivalTime {
                            HStack {
                                Image(systemName: "exclamationmark.triangle.fill")
                                    .foregroundColor(.orange)
                                Text("Another process arrives at time \(arrivalTime)")
                                    .font(.caption)
                                    .foregroundColor(.orange)
                            }
                        }
                    }
                    
                    Stepper("Burst Time: \(burstTime)", value: $burstTime, in: 1...20)
                    
                    Stepper("Priority: \(priority)", value: $priority, in: 1...5)
                }
                
                Section("Color") {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(colors, id: \.self) { color in
                                Circle()
                                    .fill(color)
                                    .frame(width: 44, height: 44)
                                    .overlay(
                                        Circle()
                                            .stroke(Color.white, lineWidth: selectedColor == color ? 3 : 0)
                                    )
                                    .onTapGesture {
                                        selectedColor = color
                                    }
                            }
                        }
                        .padding(.vertical, 8)
                    }
                }
                
                if hasDuplicateArrivalTime {
                    Section {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Note: Duplicate Arrival Time")
                                .font(.headline)
                                .foregroundColor(.orange)
                            
                            Text("While multiple processes CAN arrive at the same time in real systems, your current setup avoids duplicates. Please choose a different arrival time.")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                }
            }
            .navigationTitle("Add Process")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        addProcess()
                    }
                    .disabled(processName.isEmpty || hasDuplicateArrivalTime)
                }
            }
        }
        .onAppear {
            processName = "P\(scheduler.processes.count + 1)"
        }
    }
    
    private func addProcess() {
        let success = scheduler.addCustomProcess(
            name: processName,
            arrivalTime: arrivalTime,
            burstTime: burstTime,
            priority: priority,
            color: selectedColor
        )
        
        if success {
            isPresented = false
        } else {
            showDuplicateAlert = true
        }
    }
}

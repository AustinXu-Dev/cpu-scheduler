import Foundation
import SwiftUI

@MainActor
class ProcessScheduler: ObservableObject {
    @Published var processes: [Process] = []
    @Published var currentProcess: Process?
    @Published var readyQueue: [Process] = []
    @Published var timeline: [TimelineEvent] = []
    @Published var currentTime: Int = 0
    @Published var isRunning: Bool = false
    @Published var isPaused: Bool = false
    @Published var metrics: SimulatorMetrics = SimulatorMetrics()
    
    var algorithm: SchedulingAlgorithm = .fcfs
    var timeQuantum: Int = 2
    private var simulationTimer: Timer?
    private var quantumCounter: Int = 0
    
    // MARK: - Control Methods
    func start() {
        isRunning = true
        isPaused = false
        runSimulation()
    }
    
    func pause() {
        isPaused = true
        simulationTimer?.invalidate()
    }
    
    func resume() {
        isPaused = false
        runSimulation()
    }
    
    func reset() {
        simulationTimer?.invalidate()
        currentTime = 0
        currentProcess = nil
        readyQueue = []
        timeline = []
        quantumCounter = 0
        isRunning = false
        isPaused = false
        
        // Reset all processes
        for i in 0..<processes.count {
            processes[i].state = .new
            processes[i].remainingTime = processes[i].burstTime
            processes[i].startTime = nil
            processes[i].completionTime = nil
        }
        
        metrics = SimulatorMetrics()
    }
    
    func step() {
        executeOneStep()
    }
    
    // MARK: - Simulation Logic
    private func runSimulation() {
        simulationTimer?.invalidate()
        simulationTimer = Timer.scheduledTimer(withTimeInterval: 0.8, repeats: true) { [weak self] _ in
            Task { @MainActor in
                guard let self = self, !self.isPaused else { return }
                self.executeOneStep()
            }
        }
    }
    
    private func executeOneStep() {
        // Check for new arrivals
        checkArrivals()
        
        // If no current process, try to get one from ready queue
        if currentProcess == nil {
            currentProcess = getNextProcess()
            if let current = currentProcess {
                quantumCounter = 0
                if current.startTime == nil {
                    updateProcess(withId: current.id) { $0.startTime = currentTime }
                }
            }
        }
        
        // Execute current process
        if var current = currentProcess {
            current.remainingTime -= 1
            updateProcess(withId: current.id) { process in
                process.remainingTime -= 1
                process.state = .running
            }
            
            // Add to timeline
            if let lastEvent = timeline.last,
               lastEvent.processName == current.name,
               lastEvent.startTime + lastEvent.duration == currentTime {
                // Extend last event
                timeline[timeline.count - 1] = TimelineEvent(
                    processName: lastEvent.processName,
                    processColor: lastEvent.processColor,
                    startTime: lastEvent.startTime,
                    duration: lastEvent.duration + 1
                )
            } else {
                timeline.append(TimelineEvent(
                    processName: current.name,
                    processColor: current.color,
                    startTime: currentTime,
                    duration: 1
                ))
            }
            
            quantumCounter += 1
            
            // Check if process is complete
            if current.remainingTime <= 0 {
                updateProcess(withId: current.id) { process in
                    process.state = .terminated
                    process.completionTime = currentTime + 1
                }
                currentProcess = nil
                quantumCounter = 0
            }
            // Check if time quantum expired (for Round Robin)
            else if algorithm == .roundRobin && quantumCounter >= timeQuantum {
                updateProcess(withId: current.id) { $0.state = .ready }
                readyQueue.append(current)
                currentProcess = nil
                quantumCounter = 0
            }
        }
        
        currentTime += 1
        
        // Check if simulation is complete
        if isSimulationComplete() {
            completeSimulation()
        }
    }
    
    private func checkArrivals() {
        for i in 0..<processes.count {
            if processes[i].arrivalTime == currentTime && processes[i].state == .new {
                processes[i].state = .ready
                readyQueue.append(processes[i])
                
                // Sort ready queue based on algorithm
                sortReadyQueue()
            }
        }
    }
    
    private func getNextProcess() -> Process? {
        guard !readyQueue.isEmpty else { return nil }
        
        let next = readyQueue.removeFirst()
        return next
    }
    
    private func sortReadyQueue() {
        switch algorithm {
        case .fcfs:
            readyQueue.sort { $0.arrivalTime < $1.arrivalTime }
        case .sjf:
            readyQueue.sort { $0.remainingTime < $1.remainingTime }
        case .priority:
            readyQueue.sort { $0.priority > $1.priority }
        case .roundRobin:
            // FIFO for round robin
            break
        }
    }
    
    private func updateProcess(withId id: UUID, update: (inout Process) -> Void) {
        if let index = processes.firstIndex(where: { $0.id == id }) {
            update(&processes[index])
        }
        if let current = currentProcess, current.id == id {
            var updatedCurrent = current
            update(&updatedCurrent)
            currentProcess = updatedCurrent
        }
        if let index = readyQueue.firstIndex(where: { $0.id == id }) {
            update(&readyQueue[index])
        }
    }
    
    private func isSimulationComplete() -> Bool {
        return processes.allSatisfy { $0.state == .terminated }
    }
    
    private func completeSimulation() {
        simulationTimer?.invalidate()
        isRunning = false
        metrics = SimulatorMetrics.calculate(from: processes, totalTime: currentTime)
    }
    
    // MARK: - Process Management
    func addSampleProcesses() {
        let colors: [Color] = [.red, .green, .blue, .orange, .purple, .pink]
        processes = [
            Process(name: "P1", arrivalTime: 0, burstTime: 5, priority: 3, color: colors[0]),
            Process(name: "P2", arrivalTime: 1, burstTime: 3, priority: 1, color: colors[1]),
            Process(name: "P3", arrivalTime: 2, burstTime: 8, priority: 2, color: colors[2]),
            Process(name: "P4", arrivalTime: 3, burstTime: 6, priority: 4, color: colors[3])
        ]
    }
    
    func addRandomProcess() {
        let colors: [Color] = [.red, .green, .blue, .orange, .purple, .pink, .cyan, .indigo]
        let processNumber = processes.count + 1
        
        // Find the next available arrival time
        let maxArrivalTime = processes.map { $0.arrivalTime }.max() ?? 0
        let newArrivalTime = maxArrivalTime + 1
        
        let newProcess = Process(
            name: "P\(processNumber)",
            arrivalTime: newArrivalTime,
            burstTime: Int.random(in: 2...10),
            priority: Int.random(in: 1...5),
            color: colors.randomElement() ?? .blue
        )
        processes.append(newProcess)
    }
    func addMultipleRandomProcesses(count: Int) {
        let colors: [Color] = [.red, .green, .blue, .orange, .purple, .pink, .cyan, .indigo]
        
        // Find the maximum existing arrival time (or 0 if no processes)
        let maxArrivalTime = processes.map { $0.arrivalTime }.max() ?? 0
        
        // Start from the next available time slot
        let startArrivalTime = maxArrivalTime + 1
        
        // Get the starting number for sequential naming
        let startNumber = processes.count + 1
        
        for i in 0..<count {
            let processNumber = startNumber + i
            let arrivalTime = startArrivalTime + i  // Sequential: 1,2,3,4 or 5,6,7,8, etc.
            
            let newProcess = Process(
                name: "P\(processNumber)",
                arrivalTime: arrivalTime,
                burstTime: Int.random(in: 2...10),
                priority: Int.random(in: 1...5),
                color: colors.randomElement() ?? .blue
            )
            processes.append(newProcess)
        }
        
        // Sort processes by arrival time for visual clarity
        processes.sort { $0.arrivalTime < $1.arrivalTime }
    }
    
    func addCustomProcess(name: String, arrivalTime: Int, burstTime: Int, priority: Int, color: Color) -> Bool {
        // Check for duplicate arrival time
        let existingArrivalTimes = processes.map { $0.arrivalTime }
        if existingArrivalTimes.contains(arrivalTime) {
            return false  // Duplicate found
        }
        
        let newProcess = Process(
            name: name,
            arrivalTime: arrivalTime,
            burstTime: burstTime,
            priority: priority,
            color: color
        )
        processes.append(newProcess)
        return true  // Success
    }
    
    func removeLastProcess() {
        guard !processes.isEmpty else { return }
        processes.removeLast()
    }
    
    func removeProcess(id: UUID) {
        // Don't allow removal of running process or during simulation
        if let currentProcess = currentProcess, currentProcess.id == id {
            return
        }
        if isRunning && !isPaused {
            return
        }
        
        processes.removeAll { $0.id == id }
        readyQueue.removeAll { $0.id == id }
    }
}

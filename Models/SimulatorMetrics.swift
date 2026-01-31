import SwiftUI

struct SimulatorMetrics {
    var averageWaitingTime: Double = 0
    var averageTurnaroundTime: Double = 0
    var cpuUtilization: Double = 0
    var throughput: Double = 0
    
    static func calculate(from processes: [Process], totalTime: Int) -> SimulatorMetrics {
        var metrics = SimulatorMetrics()
        
        let completedProcesses = processes.filter { $0.state == .terminated }
        guard !completedProcesses.isEmpty else { return metrics }
        
        let totalWaitingTime = completedProcesses.reduce(0) { $0 + $1.waitingTime }
        let totalTurnaroundTime = completedProcesses.reduce(0) { $0 + $1.turnaroundTime }
        let totalBurstTime = completedProcesses.reduce(0) { $0 + $1.burstTime }
        
        metrics.averageWaitingTime = Double(totalWaitingTime) / Double(completedProcesses.count)
        metrics.averageTurnaroundTime = Double(totalTurnaroundTime) / Double(completedProcesses.count)
        metrics.cpuUtilization = totalTime > 0 ? (Double(totalBurstTime) / Double(totalTime)) * 100 : 0
        metrics.throughput = totalTime > 0 ? Double(completedProcesses.count) / Double(totalTime) : 0
        
        return metrics
    }
}


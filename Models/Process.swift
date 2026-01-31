import SwiftUI

struct Process: Identifiable, Equatable {
    let id: UUID
    let name: String
    let arrivalTime: Int
    let burstTime: Int
    let priority: Int
    let color: Color
    
    var remainingTime: Int
    var startTime: Int?
    var completionTime: Int?
    var state: ProcessState
    
    init(id: UUID = UUID(), name: String, arrivalTime: Int, burstTime: Int, priority: Int = 0, color: Color) {
        self.id = id
        self.name = name
        self.arrivalTime = arrivalTime
        self.burstTime = burstTime
        self.priority = priority
        self.color = color
        self.remainingTime = burstTime
        self.state = .new
    }
    
    var waitingTime: Int {
        guard let startTime = startTime else { return 0 }
        return max(0, startTime - arrivalTime)
    }
    
    var turnaroundTime: Int {
        guard let completionTime = completionTime else { return 0 }
        return completionTime - arrivalTime
    }
}

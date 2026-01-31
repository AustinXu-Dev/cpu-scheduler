enum SchedulingAlgorithm: String, CaseIterable {
    case fcfs = "First Come First Serve"
    case sjf = "Shortest Job First"
    case roundRobin = "Round Robin"
    case priority = "Priority Scheduling"
    
    var description: String {
        switch self {
        case .fcfs:
            return "Processes are executed in the order they arrive"
        case .sjf:
            return "Process with shortest burst time executes first"
        case .roundRobin:
            return "Each process gets a fixed time quantum in rotation"
        case .priority:
            return "Processes with higher priority execute first"
        }
    }
    
    var icon: String {
        switch self {
        case .fcfs: return "arrow.right.circle.fill"
        case .sjf: return "speedometer"
        case .roundRobin: return "arrow.clockwise.circle.fill"
        case .priority: return "star.fill"
        }
    }
}

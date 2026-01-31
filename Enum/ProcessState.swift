//
//  ProcessState.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

enum ProcessState: String {
    case new = "New"
    case ready = "Ready"
    case running = "Running"
    case waiting = "Waiting"
    case terminated = "Terminated"
    
    var color: Color {
        switch self {
        case .new: return .gray
        case .ready: return .orange
        case .running: return .green
        case .waiting: return .yellow
        case .terminated: return .blue
        }
    }
}

import SwiftUI

struct TimelineEvent: Identifiable {
    let id = UUID()
    let processName: String
    let processColor: Color
    let startTime: Int
    let duration: Int
}

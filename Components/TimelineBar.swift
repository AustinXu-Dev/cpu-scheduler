//
//  TimelineBar.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct TimelineBar: View {
    let event: TimelineEvent
    
    var body: some View {
        VStack(spacing: 4) {
            RoundedRectangle(cornerRadius: 4)
                .fill(event.processColor)
                .frame(width: CGFloat(event.duration) * 40, height: 40)
                .overlay(
                    Text(event.processName)
                        .font(.caption.bold())
                        .foregroundColor(.white)
                )
            
            Text("\(event.duration)ms")
                .font(.caption2)
                .foregroundColor(.secondary)
        }
    }
}

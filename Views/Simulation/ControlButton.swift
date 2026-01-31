//
//  ControlButton.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct ControlButton: View {
    let icon: String
    let label: String
    let color: Color
    let action: () -> Void
    var disabled: Bool = false
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.title2)
                Text(label)
                    .font(.caption)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
            .background(disabled ? Color.gray.opacity(0.3) : color.opacity(0.2))
            .foregroundColor(disabled ? .gray : color)
            .cornerRadius(10)
        }
        .disabled(disabled)
    }
}

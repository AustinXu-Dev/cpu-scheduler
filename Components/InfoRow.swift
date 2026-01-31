//
//  InfoRow.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct InfoRow: View {
    let icon: String
    let label: String
    let value: String
    var color: Color = .secondary
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
                .frame(width: 12)
            Text(label + ":")
            Spacer()
            Text(value)
                .bold()
        }
        .foregroundColor(color)
    }
}

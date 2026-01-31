//
//  WelcomeView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct WelcomeView: View {
    @Binding var showWelcome: Bool
    
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color.blue.opacity(0.3), Color.purple.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                Spacer()
                
                // Icon
                Image(systemName: "cpu.fill")
                    .font(.system(size: 100))
                    .foregroundStyle(
                        LinearGradient(
                            colors: [.blue, .purple],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                
                VStack(spacing: 12) {
                    Text("CPU Process Simulator")
                        .font(.system(size: 36, weight: .bold))
                    
                    Text("Learn How Operating Systems Manage Processes")
                        .font(.title3)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                
                VStack(alignment: .leading, spacing: 16) {
                    FeatureRow(icon: "calendar", text: "Visualize Different Scheduling Algorithms")
                    FeatureRow(icon: "chart.line.uptrend.xyaxis", text: "See Real-Time Process Execution")
                    FeatureRow(icon: "hand.tap.fill", text: "Interactive Learning Experience")
                }
                .padding(.horizontal, 40)
                
                Button(action: {
                    withAnimation(.spring(response: 0.6, dampingFraction: 0.8)) {
                        showWelcome = false
                    }
                }) {
                    Text("Start Learning")
                        .font(.title3.bold())
                        .foregroundColor(.white)
                        .frame(maxWidth: 300)
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.blue, .purple],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(15)
                        .shadow(color: .blue.opacity(0.3), radius: 10, y: 5)
                }
                .padding(.top, 20)
                
                Spacer()
            }
            .padding()
        }
    }
}

//
//  ProcessListView.swift
//  CPU
//
//  Created by Austin Xu on 31/01/2026.
//

import SwiftUI

struct ProcessListView: View {
    let processes: [Process]
    let onAddRandom: () -> Void
    let onAddCustom: () -> Void
    let onAddBulk: (Int) -> Void
    let onRemove: (UUID) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Image(systemName: "doc.text.fill")
                    .foregroundColor(.purple)
                Text("All Processes")
                    .font(.headline)
                
                Spacer()
                
                // Bigger, more prominent Add Menu
                Menu {
                    Button(action: onAddRandom) {
                        Label("Add 1 Random Process", systemImage: "dice")
                    }
                    
                    Divider()
                    
                    Menu {
                        Button(action: { onAddBulk(3) }) {
                            Label("Add 3 Processes", systemImage: "3.circle")
                        }
                        Button(action: { onAddBulk(4) }) {
                            Label("Add 4 Processes", systemImage: "4.circle")
                        }
                        Button(action: { onAddBulk(5) }) {
                            Label("Add 5 Processes", systemImage: "5.circle")
                        }
                    } label: {
                        Label("Add Multiple Random", systemImage: "dice.fill")
                    }
                    
                    Divider()
                    
                    Button(action: onAddCustom) {
                        Label("Add Custom Process", systemImage: "slider.horizontal.3")
                    }
                } label: {
                    HStack {
                        Image(systemName: "plus.circle.fill")
                        Text("Add Process")
                            .font(.subheadline.bold())
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(Color.green)
                    .cornerRadius(20)
                }
            }
            
            if processes.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "plus.circle.dashed")
                        .font(.system(size: 40))
                        .foregroundColor(.gray.opacity(0.5))
                    Text("Add processes to begin")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    HStack(spacing: 12) {
                        Button(action: onAddRandom) {
                            Label("Random", systemImage: "dice")
                                .font(.caption)
                        }
                        .buttonStyle(.bordered)
                        
                        Menu {
                            Button("3 Processes") { onAddBulk(3) }
                            Button("4 Processes") { onAddBulk(4) }
                            Button("5 Processes") { onAddBulk(5) }
                        } label: {
                            Label("Multiple", systemImage: "dice.fill")
                                .font(.caption)
                        }
                        .buttonStyle(.bordered)
                        
                        Button(action: onAddCustom) {
                            Label("Custom", systemImage: "slider.horizontal.3")
                                .font(.caption)
                        }
                        .buttonStyle(.bordered)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 30)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(processes) { process in
                            ProcessInfoCard(process: process, onDelete: {
                                onRemove(process.id)
                            })
                        }
                    }
                    .padding(.vertical, 12)
                }
                .frame(minHeight: 180)
            }
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(16)
    }
}

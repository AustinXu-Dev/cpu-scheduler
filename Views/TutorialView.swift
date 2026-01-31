import SwiftUI

struct TutorialView: View {
    @Binding var isPresented: Bool
    let onComplete: () -> Void
    @State private var currentPage = 0
    
    let pages: [TutorialPage] = [
        TutorialPage(
            icon: "cpu.fill",
            title: "Welcome to CPU Scheduler!",
            description: "Learn how operating systems manage processes and allocate CPU time through interactive visualization.",
            color: .blue
        ),
        TutorialPage(
            icon: "list.bullet",
            title: "What is Process Scheduling?",
            description: "When multiple programs want to run, the OS decides which process gets CPU time and in what order. This is called scheduling.",
            color: .purple
        ),
        TutorialPage(
            icon: "arrow.right.circle.fill",
            title: "FCFS - First Come First Serve",
            description: "Processes are executed in the order they arrive. Simple but can lead to longer waiting times.",
            color: .orange
        ),
        TutorialPage(
            icon: "arrow.clockwise.circle.fill",
            title: "Round Robin",
            description: "Each process gets a small time slice (quantum). Fair distribution of CPU time among all processes.",
            color: .green
        ),
        TutorialPage(
            icon: "star.fill",
            title: "Priority Scheduling",
            description: "Processes with higher priority execute first. Important tasks get completed faster.",
            color: .pink
        ),
        TutorialPage(
            icon: "play.fill",
            title: "Let's Get Started!",
            description: "We've loaded sample processes for you. Try different algorithms and see how they affect performance!",
            color: .blue
        )
    ]
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.4)
                .ignoresSafeArea()
                .onTapGesture {
                    // Prevent dismissal
                }
            
            VStack(spacing: 0) {
                // Tutorial content
                TabView(selection: $currentPage) {
                    ForEach(Array(pages.enumerated()), id: \.offset) { index, page in
                        TutorialPageView(page: page)
                            .tag(index)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .frame(height: 450)
                
                // Page indicator
                HStack(spacing: 8) {
                    ForEach(0..<pages.count, id: \.self) { index in
                        Circle()
                            .fill(currentPage == index ? pages[currentPage].color : Color.gray.opacity(0.3))
                            .frame(width: 8, height: 8)
                            .scaleEffect(currentPage == index ? 1.2 : 1.0)
                            .animation(.spring(response: 0.3), value: currentPage)
                    }
                }
                .padding()
                
                // Navigation buttons
                HStack(spacing: 16) {
                    if currentPage > 0 {
                        Button(action: {
                            withAnimation {
                                currentPage -= 1
                            }
                        }) {
                            Text("Previous")
                                .font(.headline)
                                .foregroundColor(.blue)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue.opacity(0.1))
                                .cornerRadius(12)
                        }
                    }
                    
                    Button(action: {
                        if currentPage < pages.count - 1 {
                            withAnimation {
                                currentPage += 1
                            }
                        } else {
                            onComplete()
                            withAnimation {
                                isPresented = false
                            }
                        }
                    }) {
                        Text(currentPage < pages.count - 1 ? "Next" : "Start Learning")
                            .font(.headline.bold())
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [pages[currentPage].color, pages[currentPage].color.opacity(0.8)],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(12)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom)
            }
            .frame(maxWidth: 500)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(.systemBackground))
                    .shadow(color: .black.opacity(0.3), radius: 20)
            )
            .padding()
        }
    }
}

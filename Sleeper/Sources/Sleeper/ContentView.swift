import SwiftUI

struct ContentView: View {
    @StateObject private var sleepManager = SleepManager()
    
    var body: some View {
        VStack(spacing: 0) {
            // MARK: - Top Half: Sleep Section
            ZStack {
                // Background
                if sleepManager.isActive {
                    Color.indigo.opacity(0.8)
                } else {
                    Color.clear
                }
                
                VStack(spacing: 15) {
                    if sleepManager.isActive {
                        // Countdown State
                        Text(sleepManager.isSleeping ? "Bye" : "\(sleepManager.timeRemaining)")
                            .font(.system(size: 80, weight: .thin, design: .rounded))
                            .contentTransition(.numericText(value: Double(sleepManager.timeRemaining)))
                            .foregroundStyle(.white)
                        
                        Button("Cancel Timer") {
                            withAnimation(.spring()) {
                                sleepManager.cancelTimer()
                            }
                        }
                        .buttonStyle(.bordered)
                        .tint(.white)
                        
                    } else {
                        // Idle State
                        Image(systemName: "moon.zzz.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(.indigo)
                        
                        Button {
                            withAnimation(.spring()) {
                                sleepManager.startTimer()
                            }
                        } label: {
                            Label("Sleep in 10s", systemImage: "moon.fill")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.indigo)
                        .controlSize(.large)
                        .padding(.horizontal, 40)
                    }
                }
                .padding()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            // If keeping awake is active, dim this section slightly unless interaction is needed
            .opacity(sleepManager.isKeepingAwake ? 0.3 : 1.0)
            .animation(.easeInOut, value: sleepManager.isActive)
            .animation(.easeInOut, value: sleepManager.isKeepingAwake)
            
            Divider()
            
            // MARK: - Bottom Half: Keep Awake Section
            ZStack {
                // Background
                if sleepManager.isKeepingAwake {
                    Color.orange.opacity(0.8)
                } else {
                    Color.clear // Falls through to material background
                }
                
                VStack(spacing: 15) {
                    if sleepManager.isKeepingAwake {
                        Image(systemName: "sun.max.fill")
                            .font(.system(size: 60))
                            .foregroundStyle(.white)
                            .symbolEffect(.variableColor.iterative.reversing, isActive: true)
                        
                        Text("Keeping Awake")
                            .font(.headline)
                            .foregroundStyle(.white)
                        
                        Button("Allow Sleep") {
                            withAnimation(.spring()) {
                                sleepManager.toggleKeepAwake()
                            }
                        }
                        .buttonStyle(.bordered)
                        .tint(.white)
                        
                    } else {
                        Image(systemName: "cup.and.saucer.fill")
                            .font(.system(size: 40))
                            .foregroundStyle(.orange)
                        
                        Button {
                            withAnimation(.spring()) {
                                sleepManager.toggleKeepAwake()
                            }
                        } label: {
                            Label("Keep Awake", systemImage: "cup.and.saucer.fill")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                        }
                        .buttonStyle(.borderedProminent)
                        .tint(.orange)
                        .controlSize(.large)
                        .padding(.horizontal, 40)
                    }
                }
                .padding()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            // If timer is active, dim this section
            .opacity(sleepManager.isActive ? 0.3 : 1.0)
            .animation(.easeInOut, value: sleepManager.isActive)
            .animation(.easeInOut, value: sleepManager.isKeepingAwake)
        }
        .frame(width: 320, height: 480) // Slightly taller for split view
        .background(Material.regular)
    }
}

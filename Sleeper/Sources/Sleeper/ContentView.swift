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
                        Text(sleepManager.isSleeping ? "Bye" : timeString(from: sleepManager.timeRemaining))
                            .font(.system(size: 80, weight: .thin, design: .rounded))
                            // Use a string ID for transition to ensure it animates correctly when text changes format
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
                        
                        VStack(spacing: 10) {
                            Menu {
                                Button("10 sec") { sleepManager.selectedDuration = 10 }
                                Button("1 min") { sleepManager.selectedDuration = 60 }
                                Button("5 min") { sleepManager.selectedDuration = 300 }
                                Button("10 min") { sleepManager.selectedDuration = 600 }
                                Button("30 min") { sleepManager.selectedDuration = 1800 }
                                Button("1 hour") { sleepManager.selectedDuration = 3600 }
                                Button("2 hours") { sleepManager.selectedDuration = 7200 }
                            } label: {
                                HStack(spacing: 4) {
                                    Text("Duration: \(formatDuration(sleepManager.selectedDuration))")
                                        .fontWeight(.medium)
                                    Image(systemName: "chevron.down")
                                        .font(.caption)
                                }
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(Material.regular, in: Capsule())
                            }
                            .menuStyle(.button)
                            .buttonStyle(.plain)
                            
                            Button {
                                withAnimation(.spring()) {
                                    sleepManager.startTimer()
                                }
                            } label: {
                                Label("Sleep in \(formatDuration(sleepManager.selectedDuration))", systemImage: "moon.fill")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 8)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.indigo)
                            .controlSize(.large)
                        }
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
    
    // MARK: - Helpers
    
    private func formatDuration(_ seconds: Int) -> String {
        if seconds < 60 {
            return "\(seconds)s"
        } else if seconds < 3600 {
            return "\(seconds / 60)m"
        } else {
            return "\(seconds / 3600)h"
        }
    }
    
    private func timeString(from seconds: Int) -> String {
        if seconds < 60 {
            return "\(seconds)"
        } else {
            let m = seconds / 60
            let s = seconds % 60
            return String(format: "%d:%02d", m, s)
        }
    }
}

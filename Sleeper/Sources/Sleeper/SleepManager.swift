import Foundation
import SwiftUI
import Combine

class SleepManager: ObservableObject {
    // Sleep Timer Properties
    @Published var timeRemaining: Int = 10
    @Published var selectedDuration: Int = 10
    @Published var isActive: Bool = false
    @Published var isSleeping: Bool = false
    
    // Keep Awake Properties
    @Published var isKeepingAwake: Bool = false
    
    private var timer: AnyCancellable?
    private var activityToken: NSObjectProtocol?
    
    // MARK: - Sleep Timer Logic
    
    func startTimer() {
        // If keeping awake, disable it first? Or just let it happen?
        // Logic: Explicit user action to sleep should override "Keep Awake".
        // However, technically "Keep Awake" prevents idle sleep. 
        // "pmset sleepnow" forces sleep regardless of assertions usually.
        
        // Reset state
        timeRemaining = selectedDuration
        isActive = true
        isSleeping = false
        
        // Invalidate existing timer if any
        timer?.cancel()
        
        // Create new timer
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self else { return }
                
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.triggerSleep()
                }
            }
    }
    
    func cancelTimer() {
        isActive = false
        timeRemaining = selectedDuration
        timer?.cancel()
    }
    
    private func triggerSleep() {
        timer?.cancel()
        isSleeping = true 
        
        // Disable Keep Awake if active, so system stays asleep
        if isKeepingAwake {
            toggleKeepAwake() // Turn it off
        }

        // Small delay to show "0" or "Sleeping..." state before system sleeps
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
            self.executeSystemSleep()
            // Reset after sleep (when system wakes up)
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                self.isActive = false
                self.isSleeping = false
                self.timeRemaining = self.selectedDuration
            }
        }
    }
    
    private func executeSystemSleep() {
        let task = Process()
        task.launchPath = "/usr/bin/osascript"
        task.arguments = ["-e", "tell application \"System Events\" to sleep"]
        
        do {
            try task.run()
        } catch {
            print("Failed to sleep: \(error)")
        }
    }
    
    // MARK: - Keep Awake Logic
    
    func toggleKeepAwake() {
        if isKeepingAwake {
            // Turn off
            if let token = activityToken {
                ProcessInfo.processInfo.endActivity(token)
                activityToken = nil
            }
            isKeepingAwake = false
        } else {
            // Turn on
            // .idleSystemSleepDisabled prevents the system from sleeping automatically due to idleness
            activityToken = ProcessInfo.processInfo.beginActivity(options: .idleSystemSleepDisabled, reason: "Sleeper App - User Request")
            isKeepingAwake = true
            
            // If timer is running, maybe cancel it? 
            // User might want to "Keep Awake" and "Sleep in 10s" simultaneously? Unlikely.
            if isActive {
                cancelTimer()
            }
        }
    }
}

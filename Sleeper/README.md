# Sleeper (倒计时休眠助手)

Sleeper is a simple, elegant macOS utility designed to help you manage your system's power state. Whether you need to schedule a quick nap for your Mac or ensure it stays awake for an important task, Sleeper has you covered.

## ✨ Features

### 🌙 Countdown Sleep (倒计时休眠)
Schedule your Mac to sleep after a specified duration.
- **Flexible Options**: Choose from preset durations ranging from **10 seconds** to **2 hours**.
- **Intuitive UI**: Select your time via the "Duration" menu and click the large timer button.
- **Visual Feedback**: A clear, large countdown display shows exactly when your Mac will sleep.

### ☕ Keep Awake (保持唤醒)
Prevent your Mac from sleeping automatically.
- **Caffeine Mode**: Keeps your system awake for downloads, presentations, or background tasks.
- **Simple Toggle**: One click to enable or disable.
- **Smart Integration**: Automatically disables if you manually start a sleep timer.

## 🚀 Usage

1.  **To Schedule Sleep**:
    - Click the **Duration** menu above the purple button to select a time (e.g., 10s, 30 min, 1 hour).
    - Click the **"Sleep in [Time]"** button to start the countdown.
    - To stop, click **"Cancel Timer"**.

2.  **To Prevent Sleep**:
    - Click the orange **"Keep Awake"** button at the bottom.
    - Click **"Allow Sleep"** to return to normal behavior.

## 🛠 Build

To compile the application from source:

```bash
./bundle_app.sh
```

This will create `Sleeper.app` in the current directory.

## 💻 Tech Stack

- **SwiftUI**: Modern, responsive user interface.
- **macOS Native**: Lightweight and efficient.

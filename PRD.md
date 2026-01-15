# Sleeper: macOS 倒计时休眠助手 - 产品需求文档 (PRD)

| 文档版本 | 日期 | 作者 | 状态 |
| :--- | :--- | :--- | :--- |
| v1.0 | 2026-01-09 | Antigravity | 待开发 |

## 1. 产品概述 (Product Overview)

### 1.1 产品愿景
开发一款基于 macOS 原生技术 (Swift/SwiftUI) 的精美、轻量级倒计时休眠工具。旨在为用户提供一种优雅、零干扰的方式来自动挂起系统，适用于离开工位、睡前下载等场景。

### 1.2 核心价值
- **原生体验 (Native Experience)**: 充分利用 macOS 的视觉风格（磨砂玻璃、圆角、动画），提供比脚本或网页应用更佳的交互体验。
- **极简操作 (Simplicity)**: 一键启动，一键取消，无复杂的配置项。
- **美学追求 (Aesthetics)**: 界面设计需精美、现代，符合 macOS Design Guidelines。

## 2. 功能需求 (Functional Requirements)

### 2.1 核心功能
| ID | 功能名称 | 描述 | 验收标准 |
| :--- | :--- | :--- | :--- |
| **F01** | **启动倒计时** | 用户点击主界面按钮开启 10 秒倒计时。 | 1. 点击后按钮状态改变或隐藏。<br>2. 显示倒计时数字动画。<br>3. 界面状态流转为“倒计时中”。 |
| **F02** | **取消倒计时** | 在倒计时过程中，用户可随时中止操作。 | 1. 提供清晰的“取消”或“停止”按钮。<br>2. 点击后立即停止计时。<br>3. 界面恢复到初始状态。 |
| **F03** | **自动休眠** | 倒计时结束后，自动触发系统休眠。 | 1. 倒计时归零时触发。<br>2. 调用系统 API 或命令 (`pmset sleepnow`) 立即休眠。 |
| **F04** | **动态反馈** | 界面随倒计时进度变化提供视觉反馈。 | 1. 倒计时数字动态更新。<br>2. 可选：进度条或环形进度指示器。 |

## 3. 用户界面与交互设计 (UI/UX Design)

### 3.1 设计原则
- **Modern & Clean**: 使用 SwiftUI 构建，采用 SF Symbols 图标。
- **Materials**: 背景使用材质 (Material) 效果（如 UltraThinMaterial），让应用融入 macOS 环境。
- **Animations**: 按钮点击、倒计时数字变化应有平滑的过渡动画。

### 3.2 界面布局
- **窗口**: 小巧的固定尺寸窗口 (例如 300x400)，不支持调整大小，可拖拽。
- **初始态**:
  - 中心显示应用 Logo 或图标 (如😴)。
  - 下方显示主操作按钮：“10秒后休眠” (Start Sleep Timer)。
- **倒计时态**:
  - 中心显示巨大的倒计时数字 (10, 9, 8...)。
  - 下方显示“取消”按钮 (Cancel)，样式需与开始按钮区分（例如使用红色或更轻量的样式）。

## 4. 技术方案 (Technical Implementation)

### 4.1 技术栈
- **语言**: Swift 5.9+
- **框架**: SwiftUI
- **目标平台**: macOS 14.0+ (Sonoma) 或 macOS 13.0+ (Ventura)
- **开发工具**: Xcode

### 4.2 关键实现细节
- **系统休眠调用**:
  使用 `Process` 执行 `pmset sleepnow` 命令，或者使用 AppleScript 命令 `tell application "System Events" to sleep`。推荐使用 AppleScript 方式以获得更好的权限处理体验，或者 `pmset` 如果在沙盒外运行。
  *注意*: 若发布到 Mac App Store，需注意沙盒权限 (`com.apple.security.scripting-targets`)。MVP 版本可暂不考虑沙盒，直接作为独立 App 分发。

- **倒计时逻辑**:
  使用 Combine 框架的 `Timer.publish` 或 SwiftUI 的 `TimelineView` 来实现精确且高性能的倒计时。

## 5. 开发里程碑 (Milestones)

1.  **Project Setup**: 创建 Xcode 工程，配置 SwiftUI 生命周期。
2.  **UI Implementation**: 完成主界面布局，实现磨砂背景和按钮样式。
3.  **Logic Integration**: 实现 Timer 逻辑和状态管理 (State/ObservableObject)。
4.  **System Action**: 实现休眠命令调用。
5.  **Polish**: 调整动画，增加音效（可选），优化视觉细节。

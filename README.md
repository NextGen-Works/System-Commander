<div align="center">
  <img src="https://img.shields.io/badge/Platform-Windows%20%7C%20Linux%20%7C%20macOS-blue?style=flat-square" alt="Platform"/>
  <img src="https://img.shields.io/badge/Framework-Flutter-02569B?style=flat-square&logo=flutter" alt="Flutter"/>
  <img src="https://img.shields.io/badge/AI-LMStudio-FF6F00?style=flat-square&logo=openai" alt="LMStudio"/>
  <img src="https://img.shields.io/badge/License-MIT-green?style=flat-square" alt="License"/>
  
  <br/>
  <br/>

  <h1>⚡ System Commander</h1>
  
  <h3>Your AI-powered CLI command co-pilot for any operating system</h3>
  
  <p>
    Select a target OS → Describe what you want in plain English → Get the exact CLI command
  </p>
  
  <br/>
  
  <p>
    <b>Built with Flutter</b> · <b>Powered by LMStudio</b> · <b>Works offline</b>
  </p>
</div>

<br/>

---

## 📸 Preview

```
┌──────────────────────────────────────┬──────────────────────────────────────┐
│  [OS Family ▼] [Version ▼]          │  ┌──────────────────────────────┐    │
│                                      │  │  $ ssh user@server -p 2222  │    │
│  ┌────────────────────────────────┐  │  │                              │    │
│  │ "connect to remote server     │  │  │  [📋 Copy]                   │    │
│  │  on port 2222 via SSH"        │  │  └──────────────────────────────┘    │
│  └────────────────────────────────┘  │                                      │
│                                      │                                      │
│  [🚀 Generate Command]              │                                      │
│                                      │                                      │
│  ─── History ───                    │                                      │
│  │ connect to remote server...  │   │                                      │
│  │ check disk space usage       │   │                                      │
│  │ list all running processes   │   │                                      │
└──────────────────────────────────────┴──────────────────────────────────────┘
```

<br/>

## ✨ Features

### 🎯 Core

| Feature | Description |
|---|---|
| **Multi-OS Support** | 30+ OS families, 120+ versions — Windows, Linux, macOS, BSD, and more |
| **AI-Powered Generation** | Describe tasks in natural language, get production-ready CLI commands |
| **Two-Level Selector** | Pick OS family first, then drill down to the exact version |
| **Command History** | Every generated command is saved with timestamps — click to restore |
| **Copy to Clipboard** | One-click copy for any generated command |
| **Responsive Layout** | Side-by-side on wide screens, stacked on narrow windows |

### 🎛️ LMStudio Integration

| Feature | Description |
|---|---|
| **Custom Endpoint** | Configure any LMStudio API endpoint (default: `http://localhost:1234/v1`) |
| **Model Selection** | Auto-detect available models — pick from a dropdown or type custom |
| **Temperature Control** | Fine-tune creativity with a slider from 0.0 (precise) to 2.0 (creative) |
| **Max Tokens** | Cap response length for your use case |
| **Connection Test** | One-click verification that LMStudio is running |
| **Fully Offline** | Your data never leaves your machine — LMStudio runs locally |

<br/>

## 🖥️ Supported Operating Systems

<details>
<summary><b>🐟 Windows</b> (Click to expand)</summary>
<br/>

| Family | Versions |
|---|---|
| **Windows 11** | 24H2, 23H2, 22H2 |
| **Windows 10** | 22H2, 21H2, 21H1, 20H2, 2004, 1909, 1903, 1809, 1803, 1709, 1703, 1607, 1511, 1507 |
| **Windows 8/8.1** | 8.1, 8 |
| **Windows 7** | SP1, RTM |
| **Windows Vista** | SP2, RTM |
| **Windows XP** | Professional x64, SP3, RTM |
| **Legacy** | 2000, Me, 98 SE, 98, 95, NT 4.0, NT 3.51, 3.1 |
| **Windows Server** | 2025, 2022, 2019, 2016, 2012 R2, 2012, 2008 R2, 2008, 2003 R2, 2003, 2000, NT 4.0 |

</details>

<details>
<summary><b>🐧 Linux</b> (Click to expand)</summary>
<br/>

| Family | Versions |
|---|---|
| **Ubuntu** | 24.04 LTS, 22.04 LTS, 20.04 LTS, 18.04 LTS, 16.04 LTS, plus 12 non-LTS releases |
| **Debian** | 12 (Bookworm), 11 (Bullseye), 10 (Buster), 9 (Stretch), 8 (Jessie), 7 (Wheezy) |
| **Fedora** | 40, 39, 38, 37, 36, 35, 34, 33 |
| **RHEL** | 9, 8, 7, 6, 5 |
| **CentOS** | Stream 9, Stream 8, 7, 6, 5 |
| **Arch Linux** | Rolling release |
| **Manjaro** | 24.0, 23.1, 23.0, 22.1, 21.3 |
| **openSUSE** | Tumbleweed, Leap 15.6–15.4 |
| **SLES** | 15 SP5, 15 SP4, 12 SP5 |
| **Mint** | 22, 21.3, 21.2, 20.3, 19.3 |
| **Pop!_OS** | 22.04 LTS, 20.04 LTS |
| **elementary OS** | 8, 7, 6, 5.1 |
| **Zorin OS** | 17, 16, 15 |
| **Kali Linux** | 2024.1, 2023.4, 2023.1 |
| **Rocky Linux** | 9, 8 |
| **AlmaLinux** | 9, 8 |
| **Alpine Linux** | 3.19, 3.18, 3.17 |
| **NixOS** | 24.05, 23.11, 23.05 |
| **MX Linux** | 23, 21 |
| **Deepin** | 23, 20.9 |
| **Plus** | Slackware, Gentoo, Void Linux, Solus, Clear Linux, Mageia, Puppy Linux, Tiny Core |

</details>

<details>
<summary><b>🍎 macOS</b> (Click to expand)</summary>
<br/>

| Version | Codename |
|---|---|
| **macOS 15** | Sequoia |
| **macOS 14** | Sonoma |
| **macOS 13** | Ventura |
| **macOS 12** | Monterey |
| **macOS 11** | Big Sur |
| **macOS 10.15** | Catalina |
| **macOS 10.14** | Mojave |
| **macOS 10.13** | High Sierra |
| **macOS 10.12** | Sierra |
| **OS X 10.11** | El Capitan |
| **OS X 10.10** | Yosemite |
| **OS X 10.9** | Mavericks |
| **OS X 10.8** | Mountain Lion |
| **OS X 10.7** | Lion |
| **Mac OS X 10.6** | Snow Leopard |
| **Mac OS X 10.5** | Leopard |
| **Mac OS X 10.4** | Tiger |
| **Mac OS X 10.3** | Panther |
| **Mac OS X 10.2** | Jaguar |
| **Mac OS X 10.1** | Puma |
| **Mac OS X 10.0** | Cheetah |

</details>

<details>
<summary><b>📱 Android</b> (Click to expand)</summary>
<br/>

| Version |
|---|
| 14, 13, 12, 11, 10, 9 Pie, 8 Oreo |

</details>

<details>
<summary><b>🔷 BSD</b> (Click to expand)</summary>
<br/>

| Family | Versions |
|---|---|
| **FreeBSD** | 14.0, 13.3, 12.4 |
| **OpenBSD** | 7.5, 7.4 |
| **NetBSD** | 10.0, 9.4 |

</details>

<br/>

## 🚀 Getting Started

### Prerequisites

| Platform | Requirement |
|---|---|
| **Windows** | Flutter SDK 3.0+, Visual Studio 2022+ (Desktop dev with C++ workload) |
| **Linux** | Flutter SDK 3.0+, GTK 3.0+ development headers |
| **macOS** | Flutter SDK 3.0+, Xcode 14+ |

### Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/system-commander.git
cd system-commander

# Fetch dependencies
flutter pub get

# Run in development mode
flutter run -d windows   # Windows
flutter run -d linux     # Linux
flutter run -d macos     # macOS

# Build release binary
flutter build windows --release   # Output: build/windows/x64/runner/Release/
flutter build linux --release     # Output: build/linux/x64/release/bundle/
flutter build macos --release     # Output: build/macos/Build/Products/Release/
```

### 🤖 LMStudio Setup

1. **Download LMStudio** from [lmstudio.ai](https://lmstudio.ai)
2. **Load a model** — Mistral, Llama, Phi, or any compatible model
3. **Start the inference server** (default: `http://localhost:1234`)
4. **Open System Commander** and click **Settings** (bottom bar)
5. **Verify the endpoint** and click **Test Connection**
6. **Select a model** from the auto-detected list (or leave blank for auto-select)

<br/>

## 🏗️ Project Structure

```
lib/
├── main.dart                 # App entry point with theme & routing
├── screens/
│   ├── home_screen.dart      # Main layout — OS selector + input + output
│   └── settings_screen.dart  # LMStudio configuration panel
├── widgets/
│   ├── os_dropdown.dart      # Two-level OS family/version selector
│   ├── command_input.dart    # Text input with generate button
│   ├── output_panel.dart     # Terminal-styled command display with copy
│   └── history_panel.dart    # Previous commands with restore
├── services/
│   ├── lmstudio_service.dart # HTTP client for LMStudio API
│   └── command_service.dart  # Command history management
├── models/
│   └── operating_system.dart # OS family + version data models
└── data/
    └── operating_systems.dart # Exhaustive OS database (120+ entries)
```

<br/>

## ⚙️ Configuration

All LMStudio settings are configurable from the **Settings** panel:

| Setting | Default | Description |
|---|---|---|
| **API Endpoint** | `http://localhost:1234/v1` | LMStudio inference server URL |
| **Model Name** | Auto | Specific model to use (blank = server default) |
| **Temperature** | `0.7` | Response creativity (0.0 = precise, 2.0 = creative) |
| **Max Tokens** | `500` | Maximum response length |

<br/>

## 📄 License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

<br/>

---

<div align="center">
  <p>
    Made with ❤️ using <a href="https://flutter.dev">Flutter</a> and <a href="https://lmstudio.ai">LMStudio</a>
  </p>
  <p>
    <sub>System Commander is not affiliated with Microsoft, Apple, or LM Studio.</sub>
  </p>
</div>

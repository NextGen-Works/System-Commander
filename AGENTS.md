# System Commander - Flutter Desktop App

## Overview
System Commander generates OS-specific CLI commands using LMStudio AI. Select a target OS, describe your task in plain English, and get the exact command to run.

## Build Instructions

### Prerequisites
- Flutter SDK 3.0+ installed and in PATH
- For Windows: Visual Studio 2022+ with "Desktop development with C++"
- For Linux: GTK 3.0+ development headers
- For macOS: Xcode 14+

### Running
```bash
flutter pub get
flutter run -d windows   # Windows
flutter run -d linux     # Linux
flutter run -d macos     # macOS
```

### Building Release
```bash
flutter build windows --release
flutter build linux --release
flutter build macos --release
```

### LMStudio Setup
1. Download LMStudio from https://lmstudio.ai
2. Load a model (e.g., Mistral, Llama, Phi)
3. Start the local inference server (default: http://localhost:1234)
4. Launch System Commander, click "Settings" (bottom bar)
5. Verify the endpoint URL, click "Test Connection"
6. Optionally select a specific model from the dropdown

## Project Structure
```
lib/
  main.dart              - App entry point
  screens/
    home_screen.dart     - Main layout (OS select + input + output)
    settings_screen.dart - LMStudio configuration panel
  widgets/
    os_dropdown.dart     - Two-level OS family/version selector
    command_input.dart   - Text input with generate button
    output_panel.dart    - Generated command display with copy
    history_panel.dart   - Previous commands history
  services/
    lmstudio_service.dart - HTTP client for LMStudio API
    command_service.dart  - Command history management
  models/
    operating_system.dart - OS family and version data model
  data/
    operating_systems.dart - Exhaustive OS database
```

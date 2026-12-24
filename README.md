# Supra HR — Bilingual (ar/en) Windows x64 Desktop HR System

## Windows Build Prerequisites
- **Developer Mode**: Enable Windows Developer Mode (`Settings -> For developers -> Developer Mode`) so Flutter can create symlinks.
- **Visual Studio C++ Workload**: Install Visual Studio 2022 Build Tools with *Desktop development with C++* and the Windows 10/11 SDK.
- **Optional MSIX & Code Signing**: Provision a `.pfx` certificate in GitHub Secrets and sign `build\windows\x64\runner\Release\supra_hr_desktop.exe` with `signtool.exe` before MSIX packaging.

## Quick Verification Commands
```bash
flutter pub get
flutter gen-l10n
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos
flutter test --coverage --reporter expanded
flutter build windows --release --no-pub
```

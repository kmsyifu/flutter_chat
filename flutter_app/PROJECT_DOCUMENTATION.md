# Flutter Chat App with WebRTC - Complete Documentation

## Table of Contents
1. [Overview](#overview)
2. [Architecture](#architecture)
3. [Technology Stack](#technology-stack)
4. [Project Structure](#project-structure)
5. [Platform Support](#platform-support)
6. [Dependencies](#dependencies)
7. [WebRTC Updates](#webrtc-updates)
8. [Security Considerations](#security-considerations)
9. [Setup & Installation](#setup--installation)
10. [Running the Application](#running-the-application)
11. [Known Issues & Solutions](#known-issues--solutions)
12. [Development Notes](#development-notes)

---

## Overview

This is a real-time Flutter chat application that supports text messaging and video/audio calls across multiple platforms. The app uses WebSocket communication through the Askless framework for real-time features and WebRTC for peer-to-peer video calling.

### Key Features
- **Real-time Chat**: WebSocket-based messaging with typing indicators
- **Video/Audio Calls**: WebRTC implementation for peer-to-peer communication
- **User Authentication**: Login and registration system
- **Cross-platform**: Supports macOS, mobile platforms, and web (with limitations)
- **Offline Storage**: Hive database with encryption for local data persistence
- **Clean Architecture**: Well-structured codebase following Flutter best practices

---

## Architecture

The application follows **Clean Architecture** principles with clear separation of concerns:

### Layer Structure
```
lib/
├── core/                     # Shared utilities and base classes
│   ├── data/                 # Data sources and repositories
│   ├── domain/               # Business logic and entities
│   └── widgets/              # Reusable UI components
├── features/                 # Feature-specific modules
│   ├── call/                 # Video/audio calling functionality
│   ├── chat/                 # Messaging features
│   ├── loading/              # App initialization
│   └── login_and_registration/ # Authentication
└── injection_container.dart  # Dependency injection setup
```

### Dependency Injection
Uses **GetIt** service locator pattern for dependency management:
- Lazy singleton registration
- Clear separation between data sources, repositories, and use cases
- Easy testing and mocking capabilities

---

## Technology Stack

### Frontend
- **Flutter**: 3.29.3 (using fvm)
- **Dart**: 3.7.2
- **Material Design**: UI framework

### Real-time Communication
- **Askless**: 3.1.1 (WebSocket framework)
- **flutter_webrtc**: 1.2.0 (Video/audio calls)

### State Management & Architecture
- **GetIt**: 7.7.0 (Dependency injection)
- **Dartz**: 0.10.1 (Functional programming utilities)

### Data Persistence
- **Hive Flutter**: 1.1.0 (Local database)
- **Crypto**: 3.0.3 (Encryption)

### Additional Libraries
- **flutter_keyboard_visibility**: 5.4.1
- **intl**: 0.18.1 (Internationalization)
- **random_string**: 2.3.1

---

## Project Structure

### Core Module
```
core/
├── data/
│   ├── data_sources/         # Local and remote data sources
│   └── repositories/         # Repository implementations
├── domain/
│   ├── entities/             # Business entities
│   ├── repositories/         # Repository interfaces
│   └── use_cases/            # Business logic
├── utils/                    # Utility functions
└── widgets/                  # Reusable widgets
```

### Feature Modules
Each feature follows the same structure:
```
feature_name/
├── data/
│   ├── data_sources/         # Feature-specific data sources
│   ├── models/               # Data models
│   └── repositories/         # Repository implementations
├── domain/
│   ├── entities/             # Business entities
│   ├── repositories/         # Repository contracts
│   └── use_cases/            # Feature use cases
└── presentation/
    ├── controllers/          # State management
    ├── screens/              # UI screens
    └── widgets/              # Feature-specific widgets
```

---

## Platform Support

### ✅ macOS (Fully Supported)
- **Status**: Production ready
- **Features**: All features including video calls
- **Requirements**: Network client entitlements configured
- **WebRTC**: Full support with flutter_webrtc 1.2.0

### ✅ Mobile Platforms (iOS/Android)
- **Status**: Supported (architecture ready)
- **Features**: All features including video calls
- **WebRTC**: Full WebRTC support

### ⚠️ Web Platform (Limited Support)
- **Status**: Functional with limitations
- **Chat Features**: ✅ Working
- **Video Calls**: ❌ Not supported (shows graceful fallback)
- **Issue**: WebRTC conditional imports cause type conflicts
- **Fallback**: Shows "Video calls not supported on web" message

---

## Dependencies

### Main Dependencies
```yaml
dependencies:
  flutter: sdk: flutter
  askless: ^3.1.1                    # WebSocket framework
  cupertino_icons: ^1.0.6
  intl: ^0.18.1
  dartz: ^0.10.1                     # Functional programming
  get_it: ^7.6.4                     # Dependency injection
  crypto: ^3.0.3                     # Encryption
  hive_flutter: ^1.1.0               # Local database
  random_string: ^2.3.1
  flutter_keyboard_visibility: ^5.4.1

dependency_overrides:
  flutter_webrtc: ^1.2.0             # Updated for Flutter 3.29.3
  web: ^1.0.0                        # Web compatibility
  web_socket_channel: ^3.0.0         # WebSocket compatibility
```

### Dev Dependencies
```yaml
dev_dependencies:
  flutter_test: sdk: flutter
  flutter_lints: ^2.0.3
```

---

## WebRTC Updates

### Problem Statement
The original project used `flutter_webrtc: ^0.9.48+hotfix.1` which had compatibility issues with Flutter 3.29.3 and Dart 3.7.2, causing compilation errors related to:
- JS interop type system changes
- Deprecated Registrar API usage
- Web compilation failures

### Solution Implemented
1. **Updated flutter_webrtc**: `0.9.48+hotfix.1` → `1.2.0`
2. **Resolved dependency conflicts** using `dependency_overrides`
3. **Updated related packages**:
   - `dart_webrtc`: `1.4.8` → `1.6.0`
   - `webrtc_interface`: `1.2.0` → `1.3.0`
   - `web`: `^0.5.0` → `^1.0.0`
   - `web_socket_channel`: `^2.4.4` → `^3.0.0`

### Dependency Override Strategy
```yaml
dependency_overrides:
  flutter_webrtc: ^1.2.0
  web: ^1.0.0
  web_socket_channel: ^3.0.0
```

This approach was necessary because:
- Askless 3.1.1 depends on older web_socket_channel versions
- flutter_webrtc 1.2.0 requires newer web package versions
- Direct version conflicts needed resolution via overrides

### Results
- ✅ **macOS**: Full WebRTC functionality working
- ✅ **Mobile**: WebRTC support maintained
- ⚠️ **Web**: Requires conditional compilation approach

---

## Security Considerations

### ⚠️ Critical Security Issue
**Hardcoded Encryption Key**: The local storage encryption key is currently hardcoded in `lib/environment.dart`:

```dart
const String localStorageEncryptionKey = "KMS_Chat_JWT_Secret_Key_2025_Secure_Random_Token_For_Authentication_XyZ9876543210";
```

### Security Improvements Needed
1. **Environment Variables**: Move encryption key to environment-specific configuration
2. **Key Generation**: Use proper cryptographic key generation
3. **Key Rotation**: Implement key rotation strategy
4. **Secure Storage**: Consider using platform-specific secure storage

### Current Security Measures
- ✅ Local data encrypted using Hive with AES encryption
- ✅ Environment file excluded from git (`.gitignore`)
- ✅ WebSocket authentication through Askless framework

---

## Setup & Installation

### Prerequisites
- Flutter 3.29.3 (recommended via fvm)
- Dart 3.7.2
- Node.js server (for WebSocket backend)
- macOS/iOS development tools (for macOS/iOS builds)

### Installation Steps

1. **Clone Repository**
   ```bash
   git clone <repository-url>
   cd flutter_chat_app_with_nodejs/flutter_app
   ```

2. **Install Flutter Dependencies**
   ```bash
   fvm flutter pub get
   ```

3. **Configure Environment**
   ```bash
   # Copy environment template (if exists)
   cp lib/environment.example.dart lib/environment.dart
   # Update with your encryption key
   ```

4. **Set Up WebSocket Server**
   - Configure server URL in `lib/core/data/data_sources/connection_remote_ds.dart`
   - Default: `ws://10.0.6.40:3000`

### Platform-Specific Setup

#### macOS
```bash
# Enable network client entitlements
# Check macos/Runner/DebugProfile.entitlements
# Check macos/Runner/Release.entitlements
```

#### Web
```bash
# Note: Video calls not supported on web platform
# Only chat functionality available
```

---

## Running the Application

### Using fvm (Recommended)

#### macOS Application
```bash
fvm flutter run -d macos
```

#### Web Application
```bash
fvm flutter run -d web-server --web-hostname 0.0.0.0 --web-port 8080
```

#### Mobile Development
```bash
# iOS
fvm flutter run -d ios

# Android
fvm flutter run -d android
```

### Application Flow
1. **Loading Screen**: App initialization and WebSocket connection
2. **Authentication**: Login/registration screen
3. **Chat List**: Conversations overview
4. **Chat Screen**: Real-time messaging
5. **Call Screen**: Video/audio calls (native platforms only)

---

## Known Issues & Solutions

### Web Platform Issues

#### Issue 1: WebRTC Compilation Errors
**Problem**: Web builds fail due to WebRTC type conflicts
```
Error: The argument type 'MediaStream/*1*/' can't be assigned to the parameter type 'MediaStream/*2*/'
```

**Current Solution**: Created web-specific call screen showing graceful fallback
**Files**:
- `call_screen_web.dart`
- `call_screen_web_impl.dart`

**Future Solution**: Implement proper conditional compilation architecture

#### Issue 2: Conditional Import Conflicts
**Problem**: `if (dart.library.html)` imports cause type system conflicts
**Status**: Partially resolved, needs architectural refactoring

### Dependency Issues

#### Issue 1: Version Conflicts
**Problem**: Askless 3.1.1 requires older dependencies than flutter_webrtc 1.2.0
**Solution**: Used `dependency_overrides` to force compatible versions
**Status**: ✅ Resolved

### Connection Issues

#### Issue 1: WebSocket Server Connection
**Problem**: App shows `ConnectionStatus.disconnected` when server is not running
**Solution**: Ensure WebSocket server is running at configured URL
**Status**: Expected behavior

---

## Development Notes

### Code Quality
- **Linting**: Uses `flutter_lints: ^2.0.3`
- **Architecture**: Clean Architecture with dependency injection
- **Testing**: Structure ready for unit and integration tests

### Performance Considerations
- **Lazy Loading**: Dependencies loaded on-demand via GetIt
- **State Management**: Custom controllers for feature-specific state
- **Memory Management**: Proper disposal patterns implemented

### Debugging
- **Debug Logs**: Askless framework provides detailed WebSocket logs
- **DevTools**: Available for macOS builds at provided URL
- **Hot Reload**: Full support for development iteration

### Recommended Development Workflow
1. Use `fvm` for Flutter version management
2. Test on macOS for full feature development
3. Use web for chat-only testing
4. Regular dependency updates with compatibility checking

### Future Improvements
1. **Web WebRTC Support**: Implement proper web WebRTC architecture
2. **Security**: Environment-based configuration
3. **Testing**: Comprehensive test suite
4. **CI/CD**: Automated build and deployment
5. **Documentation**: API documentation for backend integration

---

## Conclusion

This Flutter chat application demonstrates modern real-time communication patterns with WebRTC integration. While the core functionality works excellently on native platforms, the web platform requires additional architectural considerations for full WebRTC support.

The recent WebRTC dependency updates ensure compatibility with Flutter 3.29.3, providing a solid foundation for continued development and feature expansion.

---

*Last Updated: September 24, 2025*
*Flutter Version: 3.29.3*
*Dart Version: 3.7.2*
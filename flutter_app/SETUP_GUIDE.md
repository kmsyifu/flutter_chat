# Flutter Chat App Setup Guide

## Overview
This Flutter chat application uses the Askless framework for real-time WebSocket communication with a Node.js backend. The app supports macOS and web platforms (with limitations).

## Server Configuration

### Current Setup
- **Server URL**: `ws://10.0.6.40:3000`
- **Protocol**: Askless WebSocket framework
- **Backend**: Node.js with TypeORM and Oracle database

### Configuration Files
- **Connection settings**: `lib/core/data/data_sources/connection_remote_ds.dart`
- **Encryption key**: `lib/environment.dart`

```dart
// connection_remote_ds.dart
final String serverUrl = "ws://10.0.6.40:3000"; // Askless server IP
debugLogs: true, // Enable for development, set false for production
```

## Platform Support

### macOS App ✅ Working
- **Status**: Fully functional
- **Features**: Chat, authentication, real-time messaging, video/audio calls
- **Requirements**: Network client entitlements configured

#### Required Entitlements
```xml
<!-- macos/Runner/DebugProfile.entitlements -->
<key>com.apple.security.network.client</key>
<true/>
<key>com.apple.security.network.server</key>
<true/>
```

### Web App ⚠️ Limited Support
- **Status**: Compilation issues with WebRTC packages
- **Limitation**: WebRTC incompatible with Flutter 3.29/Dart 3.7
- **Workaround**: WebRTC disabled for web platform
- **Features**: Basic chat (no video/audio calls)

## Connection Troubleshooting

### Common Issues

#### 1. "Server is not online or App is disconnected"
**Cause**: Missing network client entitlements in macOS app
**Solution**: Add `com.apple.security.network.client` to entitlements files

#### 2. Hive Database Lock Error
**Cause**: Multiple app instances accessing same database
**Solution**:
```bash
rm -f "/Users/$USER/Library/Containers/com.example.flutterchatappwithmysql.flutterChatAppWithMysql/Data/Documents/my-flutter-client-example-box.lock"
```

#### 3. WebRTC Compilation Errors (Web)
**Cause**: Package incompatibility with current Flutter version
**Status**: Partially resolved with conditional compilation

### Debug Mode
Enable debug logs to troubleshoot connection issues:
```dart
debugLogs: true, // In connection_remote_ds.dart
```

Debug logs will show:
- Connection status changes
- Authentication attempts
- Message sending/receiving
- WebSocket connection details

## Development Commands

### Run macOS App
```bash
fvm flutter run -d macos
```

### Run Web App (Limited)
```bash
fvm flutter run -d chrome
```

### Flutter Version
- **Required**: Flutter 3.10.0+ (Dart SDK >=3.0.5 <4.0.0)
- **Current**: Flutter 3.29.3 with Dart 3.7.2

## Backend Servers

### Working Askless Server
- **URL**: `ws://10.0.6.40:3000`
- **Framework**: Askless-compatible
- **Features**: Authentication, real-time messaging, user management
- **Database**: Oracle with TypeORM

### Alternative Server (For Reference)
- **URL**: `ws://10.0.6.98:3000`
- **Location**: `../flutter_chat_app_with_nodejs-dev/nodejs_websocket_backend`
- **Status**: Backup/development server

## File Structure

### Key Configuration Files
```
flutter_app/
├── lib/
│   ├── core/data/data_sources/
│   │   └── connection_remote_ds.dart     # Server connection config
│   └── environment.dart                  # Encryption keys
├── macos/Runner/
│   ├── DebugProfile.entitlements        # Development entitlements
│   └── Release.entitlements             # Production entitlements
└── pubspec.yaml                         # Dependencies and SDK requirements
```

### Important Dependencies
- `askless: ^3.1.1` - WebSocket framework
- `hive_flutter: ^1.1.0` - Local database
- `crypto: ^3.0.3` - Encryption utilities

## Security Configuration

### Local Storage Encryption
```dart
// environment.dart
static const String localStorageEncryptionKey =
    "KMS_Flutter_Local_Storage_Encryption_Key_2025_Secure_XyZ987654321";
```

### WebRTC Configuration
```dart
// STUN servers for video/audio calls
'iceServers': [
  {
    "urls": [
      'stun:stun1.l.google.com:19302',
      'stun:stun2.l.google.com:19302'
    ],
  }
]
```

## Known Limitations

1. **Web Platform**: WebRTC features disabled due to package incompatibility
2. **Video Calls**: Only supported on macOS, not on web
3. **Debug Logs**: Should be disabled in production for security

## Success Indicators

When properly configured, you should see:
```
flutter: Connection status is ConnectionStatus.connected
flutter: Askless [DEBUG]: configureConnection ok
flutter: Askless [DEBUG]: notifyConnectionChanged: ConnectionStatus.connected
```

## Troubleshooting Checklist

- [ ] Server at `ws://10.0.6.40:3000` is accessible
- [ ] Network client entitlements are configured
- [ ] No Hive database lock conflicts
- [ ] Debug logs enabled for troubleshooting
- [ ] Correct Flutter/Dart version installed
- [ ] All dependencies properly installed (`flutter pub get`)

---

*Last updated: September 2025*
*Flutter Version: 3.29.3*
*Dart Version: 3.7.2*
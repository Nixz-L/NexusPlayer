# Building Nexus Player

## Requirements
- Flutter 3.50.1
- Dart 3.14.0
- Rust and Cargo
- Java 17
- Android SDK and NDK 30.0.16248370

## Dependencies

From the project root, run:

```powershell
flutter pub get
```

## Android ARM64 release build

```powershell
flutter build apk --release --target-platform android-arm64
```

The generated APK is located at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Signing

Release signing is configured through android/key.properties and the local upload keystore. Never commit the keystore, key.properties or passwords to version control.

## Rust

The Rust workspace is located in rust/. The Flutter Rust Bridge integration uses rust_builder/ as the Flutter plugin build wrapper.



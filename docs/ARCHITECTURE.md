# Architecture

## Application layer
Flutter and Dart implement the Android user interface, navigation, library presentation and user interactions.

## Rust core
The Rust workspace contains the application's core logic, shared types, audio integration and bridge API.

## Audio engine
MPV/libmpv is the playback engine. The Rust audio layer initializes and controls the native engine. The bridge exposes playback operations to Flutter.

## Playback flow
1. Flutter sends playback commands through Flutter Rust Bridge.
2. Rust PlayerController manages playback state and queue operations.
3. MpvEngine loads and controls audio through libmpv.
4. Rust polls engine events and updates playback state.
5. Flutter displays the resulting state.

## Build integration
The rust/ directory contains the Cargo workspace. rust_builder/ provides Flutter plugin integration for building the native Rust component.

## Android target
The current release build targets Android ARM64 (arm64-v8a).

# Release and Distribution

## Android release

The current release target is Android ARM64 (arm64-v8a).

Build the APK with:

```powershell
flutter build apk --release --target-platform android-arm64
```

Output: build/app/outputs/flutter-apk/app-release.apk

## Signing

Release signing uses a dedicated upload keystore configured locally through android/key.properties.

The keystore and signing configuration contain sensitive credentials. Never commit these files, passwords or private keys to Git.

Keep secure offline backups of the keystore and its passwords. Losing the keystore may prevent updates to applications distributed with the same signing identity.

## Verification

Verify the APK signature with Android Build Tools:

```powershell
apksigner verify --verbose --print-certs build/app/outputs/flutter-apk/app-release.apk
```

Test installation and playback on a physical Android device before distribution.

## Distribution checklist

- Confirm application version and build number.
- Build the release APK.
- Verify the APK signature.
- Test installation, library scanning and audio playback.
- Confirm third-party license notices and corresponding source availability.
- Preserve the signing keystore and credentials securely.
- Publish the APK and release notes.


# T-Talkie (Flutter)

Walkie-Talkie over LAN (Wi‑Fi, **no internet**). Push‑to‑Talk voice + in-channel text chat. Up to **5000** numeric channels.
Auto RTL/LTR. Languages: Arabic, English, Kurdish (Sorani), French, Italian, Spanish, Turkish, Turkmen.

## Quick Start
```bash
# If android/ios folders are missing, generate platform scaffolding:
flutter create .

flutter pub get

# Run on a device
flutter run

# Build Android APK (release)
flutter build apk --release

# Build iOS IPA (requires macOS + Xcode + signing)
flutter build ipa --export-options-plist=ios/ExportOptions.plist
```

## GitHub Actions (APK + IPA)
This repo includes `.github/workflows/build.yml` that:
- Builds APK on Ubuntu (release). If signing secrets are provided, it will sign the APK.
- Builds IPA on macOS. Requires Apple signing secrets to export a proper .ipa.

### Add Secrets in GitHub → Settings → Secrets and variables → Actions
**Android:**
- `ANDROID_KEYSTORE_BASE64`
- `ANDROID_KEYSTORE_PASSWORD`
- `ANDROID_KEY_ALIAS`
- `ANDROID_KEY_PASSWORD`

**iOS:**
- `APPLE_CERTIFICATE_BASE64` (p12)
- `APPLE_CERTIFICATE_PASSWORD`
- `APPLE_PROVISION_PROFILE_BASE64` (.mobileprovision)
- `APPLE_TEAM_ID`
- `APPLE_BUNDLE_ID`

Then push to `main` branch; download artifacts from the Actions run.

## Notes
- Voice/Chat services are placeholders illustrating UDP/WebRTC approach; implement actual networking per your infra.
- Ensure all devices are connected to the same Wi‑Fi (no internet required).

# iOS Release Preparation

## Prerequisites
- Apple Developer Program membership.
- macOS with latest Xcode installed.
- Flutter SDK configured correctly.

## Identity
- **Bundle Identifier**: `com.example.kuaitao` (Update this in `ios/Runner.xcodeproj`)
- **Display Name**: `Kuaitao`
- **Version**: Managed via `pubspec.yaml` (e.g., `1.0.0+1`).

## Sign in with Apple
1. Go to [Apple Developer Certificates, Identifiers & Profiles](https://developer.apple.com/account/resources/identifiers/list).
2. Create/Update the Identifier with the `Sign In with Apple` capability.
3. Configure the `Service ID` for web/Android if needed.

## Essential Assets
- **App Icon**: Use `flutter_launcher_icons` to generate all sizes.
- **Launch Screen**: Configure `ios/Runner/Base.lproj/LaunchScreen.storyboard`.

## Release Steps
1. Update version in `pubspec.yaml`.
2. Run `flutter build ios --release`.
3. Open `ios/Runner.xcworkspace` in Xcode.
4. Select `Product` > `Archive`.
5. Upload the archive to App Store Connect.
6. Configure metadata and screenshots in App Store Connect.
7. Submit for review.

## Common Rejection Reasons
- Sign in with Apple not present if other social logins exist.
- Incomplete privacy policy URL.
- Missing account deletion option in settings.

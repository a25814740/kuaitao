# Android Release Preparation

## Prerequisites
- Google Play Console account ($25 one-time fee).
- Java Development Kit (JDK) installed.

## Identity
- **Package Name**: `com.example.kuaitao` (Update in `android/app/build.gradle`)
- **Version Code**: Managed via `pubspec.yaml` (e.g., `1.0.0+1`).

## Signing Configuration
1. Create a Keystore:
   ```bash
   keytool -genkey -v -keystore ~/upload-keystore.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
   ```
2. Create `android/key.properties`:
   ```properties
   storePassword=your-store-password
   keyPassword=your-key-password
   keyAlias=upload
   storeFile=/Users/your-user/upload-keystore.jks
   ```
3. The `build.gradle` is already pre-configured to read from `key.properties`.

## Essential Assets
- **App Icon**: Use `flutter_launcher_icons`.
- **Feature Graphic**: 1024x500 for Play Store.

## Release Steps
1. Update version in `pubspec.yaml`.
2. Run `flutter build appbundle --release`.
3. The output is at `build/app/outputs/bundle/release/app-release.aab`.
4. Upload `AAB` to Google Play Console.
5. Pass through the 14-day tester requirement (for new personal accounts).
6. Complete the "Data Safety" questionnaire.

## Data Safety
- Specify that the app collects:
  - Email (for auth)
  - Name (optional)
  - Device identifiers (for analytics)

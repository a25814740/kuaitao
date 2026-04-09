# UI Specification - Kuaitao App

This specification defines the design system and UI components used in the production version of the Kuaitao application.

## 1. Design System

### 1.1 Palette
- **Primary**: Seeded from `APP_PRIMARY_COLOR` in `.env` (Default: `0xFF2196F3`).
- **Surface**: Standard Material 3 light/dark surfaces.
- **Error**: Material 3 danger color (Red).

### 1.2 Typography
- **Headlines**: Roboto, Bold, Primary color.
- **Body**: Roboto, Regular, Default text color.

## 2. Core Components (`lib/core/widgets/`)

### 2.1 Buttons
- **AppButton**: 
  - Primary (Elevated, Filled).
  - Secondary (Outlined).
  - Loading state supported via `CircularProgressIndicator`.
- **SocialLoginButton**: Specialized buttons for Google and Apple Sign-In.

### 2.2 Inputs
- **AppTextField**: Standardized form fields with:
  - Error validation.
  - Password visibility toggle.
  - Consistent border and padding.

### 2.3 Feedback
- **AppLoading**: Full-screen or centered loading indicator with optional message.
- **AppErrorView**: Error message display with "Retry" action support.
- **AppDialog**: Standardized `AlertDialog` for system notifications.

## 3. Main Pages

### 3.1 Onboarding Flow
1. **SplashPage**: 2-second delay with Flutter logo, then redirects based on auth state.
2. **OnboardingPage**: 3-slide carousel with feature highlights (`PageView`).
3. **WelcomePage**: Main entry with "Get Started" and "Log In" primary actions.

### 3.2 Authentication
- **LoginPage**: Standard email/password form + Social Login section.
- **RegisterPage**: Account creation with confirmation validation.
- **ForgotPasswordPage**: Email-based recovery trigger.

### 3.3 Dashboard & Settings
- **HomePage**: Feature grid with personalized greeting header.
- **ProfilePage**: Avatar-centric view with editable account details.
- **SettingsPage**: Categorized list (Account, Preferences, About) with toggle switches.
- **AccountSecurityPage**: Dedicated for password updates and 2FA settings.

## 4. Visual State Handling
All feature pages should use `ref.watch` on relevant providers to handle:
- **AsyncLoading**: Show `AppLoading`.
- **AsyncError**: Show `AppErrorView`.
- **AsyncData**: Show the final UI.

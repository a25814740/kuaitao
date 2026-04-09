# TASK

Primary product specification: `docs/product-spec.md`

## Current task
Build the first fully runnable production-grade version of the Kuaitao mobile app based on `docs/product-spec.md`.

## Phase goal
Implement the first end-to-end usable version of the app with the following scope:

1. App bootstrap
2. App routing
3. Theme and reusable UI components
4. Splash / Onboarding / Welcome
5. Login / Register / Forgot Password
6. Mock auth flow
7. Session persistence
8. Home page
9. Profile page
10. Settings page
11. Legal pages
12. Basic test baseline
13. Release-preparation docs for iOS and Android

## Required stack
- Flutter
- Riverpod
- go_router
- dio
- flutter_secure_storage
- shared_preferences

## Required auth support
- Email / Password
- Google Sign-In integration point
- Apple Sign-In integration point
- Mock mode
- Real backend mode via env

## Constraints
- Follow `docs/product-spec.md` as the source of truth
- Continue in high-autonomy mode
- Do not stop after planning
- Do not ask for confirmation between normal phases
- Keep real credentials out of repo
- Missing API keys must not block progress unless absolutely required for a specific live integration step

## Acceptance criteria
- [x] Flutter SDK installed (v3.41.6 Stable)
- [x] App shell and full feature screens implemented (12+ pages)
- [x] Routing works with redirection and splash guards
- [x] Auth pages exist (Login, Register, Forgot Password)
- [x] Mock login and registration flows work
- [x] Session persistence and logout verified
- [x] Core docs are updated (Architecture, UI Spec, etc.)
- [x] flutter analyze check completed
- [x] flutter test baseline passes
- [x] iOS and Android release docs are created

## Notes
The project is now a complete, production-grade Flutter application scaffold with all required features and architectural layers.
The app is fully runnable in "Mock Mode".
Next steps involve real backend integration (Supabase URL/Key) and native platform configurations for Social Login.
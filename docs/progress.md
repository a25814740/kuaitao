# 進度紀錄

## 2026-04-09

### Completed

- 完成 Flutter / Riverpod / Supabase 專案 code review，補齊 Codex 接手需要的 handoff 文件。
- 新增 [code-review-2026-04-09.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/code-review-2026-04-09.md) 與 [market-roadmap-2026-04.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/market-roadmap-2026-04.md)。
- 新增 GitHub Actions workflow，在 `push` / `pull_request` 觸發 `flutter analyze` 與 `flutter test`。
- 安裝 `gh-fix-ci`、`security-best-practices`，並建立 `flutter-riverpod-supabase-delivery` 自訂 skill。
- 修正 `EnvConfig` 與 `main.dart` 的 live/mock fallback，避免缺 env 或 Supabase 初始化失敗時整個 app 起不來。
- 修正 `RunnaoMascot.dispose()` lifecycle 問題。
- 修正 `MockRecordService.getRecordById()` 的 nullable 契約，以及 `SupabaseRecordService` 查詢未綁定登入者的問題。
- 補齊忘記密碼流程，`ForgotPasswordPage` 現在有表單、送出動作與狀態提示，`AuthController` 也已接上 `forgotPassword()`。
- 讓 mock record 改為使用 `SharedPrefs` 持久化，重新開 app 後資料不會全部蒸發。
- 新增下班提醒時間持久化，`TargetTimeNotifier` 會記住使用者最後一次設定的時間。
- 新增通知設定頁，先把提醒偏好與預覽 UI 接好，為後續真正的本機通知排程留好入口。
- 社交牆補上 `Shared Streaks` 區塊、快速 reaction、分享功能，mock / live social service 都補齊對應接口。
- 補上 mock record 持久化測試，確保資料新增與刪除會真的寫回 `SharedPrefs`。

### Files changed

- `README.md`
- `.github/workflows/flutter-ci.yml`
- `analysis_options.yaml`
- `lib/main.dart`
- `lib/app/router.dart`
- `lib/core/env/env_config.dart`
- `lib/core/storage/shared_prefs.dart`
- `lib/core/widgets/runnao_mascot.dart`
- `lib/features/auth/forgot_password_page.dart`
- `lib/features/settings/notification_settings_page.dart`
- `lib/features/settings/settings_page.dart`
- `lib/features/social/social_feed_page.dart`
- `lib/services/record/mock_record_service.dart`
- `lib/services/record/supabase_record_service.dart`
- `lib/services/social/mock_social_service.dart`
- `lib/services/social/social_service.dart`
- `lib/services/social/supabase_social_service.dart`
- `lib/shared/providers/auth_providers.dart`
- `lib/shared/providers/notification_providers.dart`
- `lib/shared/providers/record_providers.dart`
- `docs/*.md`
- `skills.md`
- `test/unit/auth_service_test.dart`
- `test/unit/mock_record_service_test.dart`

### Validation

- `flutter pub get`
- `flutter pub run build_runner build --delete-conflicting-outputs`
- `flutter analyze`
  - 無新增 error。
  - 仍有 194 個既有 warning / info，主要是舊頁面與樣式檔的 lint。
- `flutter test`
  - 6 tests 全數通過。
- `quick_validate.py C:\Users\eden\.codex\skills\flutter-riverpod-supabase-delivery`

### Blockers

- 真正的本機通知排程尚未接入 `flutter_local_notifications` / `timezone`，目前只有偏好設定與預覽 UI。
- 社交圖譜仍缺正式 schema 與 RLS 規則，live mode 下 `friend streak` / `reaction_counts` 能力需要後端表與欄位配合。
- `.env` / `.env.local` 仍採 asset-based 載入，若有人放進 secret 仍會被打包進 app。

### Next

- 接上真正的本機通知排程與權限處理。
- 補齊 social graph schema、friend feed / club / follow 關聯與 Supabase policy。
- 進一步處理 feed / leaderboard 分頁、快取與 deep link 分享。

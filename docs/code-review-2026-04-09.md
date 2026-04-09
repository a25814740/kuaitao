# Code Review｜2026-04-09

## 這次 review 範圍

- `lib/main.dart`
- `lib/core/env/`
- `lib/services/auth/`
- `lib/services/record/`
- `lib/services/social/`
- `lib/features/auth/`
- `lib/features/home/`
- `lib/features/profile/`

## 目前仍然開著的主要問題

### P1｜環境檔仍會被打包進 App

- 檔案：`pubspec.yaml`
- 問題：`.env` / `.env.local` 仍在 `flutter.assets`
- 影響：只要有人把真正秘密塞進去，就會跟 App 一起出貨
- 建議：只保留公開 client config；真正 secret 改走後端或 `--dart-define`

### P1｜好友清單仍不是好友清單

- 檔案：`lib/services/social/supabase_social_service.dart`
- 問題：`getFriends()` 目前直接抓 `profiles`
- 影響：好友牆、好友排行、邀請邏輯都會失真，還可能把整池使用者錯當成朋友
- 建議：補 friend / follow relation schema，再拆查詢與 policy

### P1｜忘記密碼流程只有入口沒有功能

- 檔案：`lib/features/auth/forgot_password_page.dart`
- 問題：頁面沒有 email form，也沒有呼叫 `forgotPassword()`
- 影響：live mode 使用者卡在 auth 流程中段
- 建議：補 email input、loading、成功/失敗提示與測試

### P2｜首頁倒數每 16ms 重建整個畫面

- 檔案：`lib/features/home/home_page.dart`
- 問題：`Timer.periodic(const Duration(milliseconds: 16))` 直接驅動整頁 `setState`
- 影響：首頁元件量一大，電量與掉幀風險會很明顯
- 建議：只在需要高精度的區間更新，或把高頻更新縮到獨立 widget

### P2｜社交與排行榜缺少擴充基線

- 檔案：`lib/features/social/*`
- 問題：目前仍是一次整包載入、沒有圖片快取、沒有分頁
- 影響：資料量一上來就會卡 UI，也不利於正式上線
- 建議：下一階段直接補 pagination、快取與錯誤處理

## 這次 review 順手已修掉的項目

- `main.dart` / `EnvConfig`
  - live mode 初始化失敗時，現在會真正回退到 mock mode
- `runnao_mascot.dart`
  - `dispose()` 已改回 `super.dispose()`
- `mock_record_service.dart`
  - `getRecordById()` 找不到資料時改回傳 `null`
- `supabase_record_service.dart`
  - 讀取與統計已綁定目前登入者
- `analysis_options.yaml`
  - 移除 Dart 3 已淘汰的 lint

## 測試觀察

- `flutter test`：通過
- `flutter analyze`：仍有不少 warning / info，需要後續整理
- 目前測試覆蓋主要集中在 auth mock service，首頁、社交、routing 幾乎沒有自動化保護

## 建議修正順序

1. 先把 env 安全策略定清楚
2. 補忘記密碼與 social graph schema
3. 做本機持久化與 feed/leaderboard 擴充基線
4. 最後再做 retention 類功能（提醒、分享、react、widget）

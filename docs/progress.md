# 進度紀錄

## 2026-04-09

### Main layout stabilization

- 將底部導覽縮成五個主分頁：首頁、社交、排行、成就、我的；`紀錄` 改回首頁按鈕打開。
- 重做 `RunnaoAppShell`、`AppBottomNavBar`、`AppPageHeader`，縮減底部留白、固定 Header，並替非主分頁補上返回按鈕。
- 首頁重排為全寬狀態卡、人物在左文字在右的資訊卡，以及獨立的紀錄按鈕入口。
- 社交牆、排行、成就、我的頁都同步調整底部 padding 與固定區塊；排行改成只有 `Top Escapers` 名單可上下捲動。
- 設定、帳號安全、通知、條款、隱私、紀錄頁全面套用新的返回式頁首與較短內容邊界。

### Auth UI refresh

- 重新設計開啟頁、登入頁、註冊頁，統一套用 Runnao 品牌視覺與橘色系互動語言。
- 新增共用認證版型 `AuthShell` / `AuthCard` / `SocialAuthButton`，後續 auth 相關頁面可直接延用。
- 將 Apple / Google 入口改成白底卡片式按鈕，視覺參考使用者提供的登入範例，但維持 App 自身配色。
- 引入 `assets/images/runnao_brand_visual.png` 作為認證頁主視覺，讓開啟頁與登入註冊頁都能直接使用品牌圖像。
- `AppTextField` 補上品牌化輸入框樣式，避免不同頁面表單長相分裂。

### Completed

- 完成 Flutter / Riverpod / Supabase 專案 code review，補齊 Codex 接手需要的 handoff 文件。
- 新增 GitHub Actions workflow，在 `push` / `pull_request` 觸發 `flutter analyze` 與 `flutter test`。
- 補齊忘記密碼流程、mock record 本機持久化、通知偏好設定頁、shared streaks / reaction / 分享接口。
- 重做首頁塊陶流程：先判斷是否下班、支援早退彈窗、成功彈窗、加班提醒彈窗，以及同日只允許一筆紀錄。
- 加入截圖分享能力，會把結果圖存到本地相簿；等待中彈窗不提供截圖按鈕。
- 重整資訊架構：首頁只保留塊陶主流程；原本按鈕下方的資訊移到「我的」頁，改成個人 dashboard。
- 重整社交牆：加好友按鈕移到右上角、補明確的好友列表區、shared streaks 改為可水平滑動。
- 統一設定、通知、帳號安全、隱私權政策、服務條款頁面的設計風格，改成與主 App 相同的品牌殼。
- 抽出共用底部導覽列，修正多頁重複 hardcode 導致的 `Bottom overflowed by pixels` 風險。

### Files changed

- `lib/core/widgets/app_bottom_nav_bar.dart`
- `lib/core/widgets/app_page_header.dart`
- `lib/core/widgets/branded_dialog.dart`
- `lib/features/home/home_page.dart`
- `lib/features/home/off_duty_flow.dart`
- `lib/features/profile/profile_page.dart`
- `lib/features/records/history_page.dart`
- `lib/features/settings/settings_page.dart`
- `lib/features/settings/account_security_page.dart`
- `lib/features/settings/notification_settings_page.dart`
- `lib/features/settings/legal_page.dart`
- `lib/features/social/social_feed_page.dart`
- `lib/features/social/leaderboard_page.dart`
- `lib/features/gamification/achievements_page.dart`
- `pubspec.yaml`
- `pubspec.lock`

### Validation

- `flutter pub add screenshot gal`
- `dart format` 已套用到本輪調整的頁面與共用元件
- `flutter analyze`
  - 無新增 error
  - issue 數量從 193 降到 130，剩餘多為舊檔 lint / style / deprecated API
- `flutter test`
  - 6 tests 全數通過

### Blockers

- 截圖存到本地相簿已接上 `gal`，但要在實機完整可用，仍需補齊平台權限與對應 manifest / plist 設定。
- 社交圖譜仍缺正式 schema 與 RLS 規則，live mode 下的好友、shared streak、reaction 仍需要後端配合。
- `.env` / `.env.local` 仍採 asset-based 載入，若有人放入真正 secret 仍會被打包進 app。

### Next

- 補齊實機相簿權限設定與通知排程。
- 針對新的首頁流程、dashboard、通知偏好與社交牆補 widget / provider 測試。
- 進一步清理現有 lint 與剩餘的中文字串編碼問題。
### Header overflow fix

- 調高共用 `AppPageHeader` 預設高度，避免首頁這類帶右上角資訊與副標的頁首再次溢出。
- 副標限制為最多兩行，超出時自動截斷，避免長文案把整個標題區往下擠爆。
- 排行榜自訂 header 同步加高到 196px，和共用頁首保持同一個安全範圍。

---

## 2026-04-10

### Full code review & UX/copy pass

**Bug 修復**

- `home_page.dart`：修復 `_buildTodayStatusTile` 中 Container widget tree 結構錯誤（缺少 `),`），導致 Badge 和大標題之間沒有間距、且結構層級錯位。補上正確的 `SizedBox(height:14)`。
- `home_page.dart`：`_buildMascotSummaryTile` 的 `description` 是開發備注（「人物在左邊，數字在右邊」）→ 替換為用戶說明文字。
- `router.dart`：LegalPage content 傳入 `'This is the $type content placeholder.'`，若判斷邊界失效會洩漏給使用者 → 改為空字串。
- `social_feed_page.dart`：「加好友」按鈕彈出的是 debug SnackBar（"schema 還是 mock..."）→ 替換為正式提示。
- `social_feed_page.dart`：好友空狀態文字含技術術語（"friends schema 落地後"）→ 替換友善文字，並補上「尋找好友」CTA 按鈕。
- `achievements_page.dart`：BentoTile 兩個數值（2,840 / 18/45）是 hardcode 假資料，沒有標示 → `sub` 改為 `(示意數值)`。
- `history_page.dart`：沒有 `bottomNavigationBar`，切到紀錄頁後整個導覽列消失 → 補 `AppBottomNavBar`。
- `settings_page.dart`：subtitle 含簡體字（应用、法务）→ 全改繁體。
- 全站 9 個頁面 subtitle 是工程師 layout spec → 全部替換為用戶語言。

**UX 改進**

- `login_page.dart`：Mock 模式下登入頁補上測試帳號提示框（僅 `EnvConfig.useMock == true` 時顯示）。
- `social_feed_page.dart`：發布貼文後補 `FocusScope.of(context).unfocus()` 收鍵盤。
- 排行榜、成就頁面副標全部改為用戶視角說明。

### Files changed

- `lib/app/router.dart`
- `lib/features/auth/login_page.dart`
- `lib/features/gamification/achievements_page.dart`
- `lib/features/home/home_page.dart`
- `lib/features/profile/profile_page.dart`
- `lib/features/records/history_page.dart`
- `lib/features/settings/account_security_page.dart`
- `lib/features/settings/settings_page.dart`
- `lib/features/social/leaderboard_page.dart`
- `lib/features/social/social_feed_page.dart`

### Validation

- `flutter analyze` → Exit code: 0，僅剩 2 個 `info`（constructor 排序，不影響功能）
- 全部 widget tree 人工確認，無新增 error 或 warning
- Commit：`fix: code review - UX copy, widget tree bug fixes, history nav, mock hints`

### Blockers

- 無新增 blocker

### Next

- `supabase_social_service.dart` 的 `getFriends()` 仍是撈全體 profiles，需要正式 friend schema
- 進一步清理現有舊檔案的 lint (constructor 排序建議可考慮統一 auto fix)

---

## 2026-04-10 (Phase 2)

### Performance & Data Binding

- **首頁 Timer 效能優化**：移除了 `_HomePageState` 裡的整頁 16ms Timer，將倒計時與當前時間區塊抽離為獨立的 `_ClockPill` 與 `_LiveClockTile` widgets，這兩個元件自帶獨立 Timer，確保時間跳動時只重建局部畫面，拯救了整頁的 Rebuild 開銷。
- **成就頁真實數據綁定**：將原本寫死的假數字替換，改為讀取 `AppUser` 中的真實 `xp` (累積經驗值) 與 `totalEscapes` (逃脫次數)，並將版面 `(示意數值)` 改為對應的動態顯示（Lv.X 等級與歷史紀錄）。

### Test Coverage

- 補齊了核心下班評分的單元測試 `off_duty_flow_test.dart`，包含分數計算邊界、同日判斷、持續時間格式化等 100% 重點涵塊。
- 補齊了社交功能模擬的單元測試 `mock_social_service_test.dart`，完整覆蓋了取得動態、新增貼文、按讚、留言、切換 Emoji Reaction 以及好友關聯等邏輯驗證。
- Flutter 測試套件已達 31 條全部通過 (`All tests passed!`)。

### Platform Permissions
- 補齊了截圖分享功能 `gal` 存相簿所需的跨平台權限：
  - Android：在 `AndroidManifest.xml` 加入 `WRITE_EXTERNAL_STORAGE` (maxSdkVersion=29)。
  - iOS：在 `Info.plist` 加入 `NSPhotoLibraryAddUsageDescription`。

### Schema & Lints (Final cleanup)
- **好友圖譜正式化**：移除了 `supabase_social_service.dart` 的 `getFriends()` 取回全體 profile 的 placeholder 行為，改寫為正式查詢 `friendships` (內含 user_id/friend_id uuid) table 的關聯。並標註了 `// TODO: REQUIRED_INPUT` 提示 Supabase Backend 必須補齊。
- **Lint 統一修復**：執行全站 `dart fix --apply`，修正了 41 個檔案、共計 68 個 `sort_constructors_first`、`unused_import` 開發警告。

### Next
- 依賴後端將 `friendships`, `friend_streaks`, `clubs`, 與 `post_reactions` 表與 RLS 在正式的 Supabase 環境建立完成。
- 等待正式佈署。

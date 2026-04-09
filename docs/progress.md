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

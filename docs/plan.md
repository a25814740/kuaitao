# 開發計畫

## 目前目標

1. 把 code review 找到的高風險缺口補起來。
2. 讓 Codex handoff 文件、技能與 CI 維持可持續交付。
3. 依照市場主流功能，把專案從 demo 型態往可長期擴充的產品骨架推進。

## 已完成

- 建立 GitHub Actions，在 `push` / `pull_request` 跑 `flutter analyze` 與 `flutter test`。
- 修正 `EnvConfig` / Supabase live mode fallback。
- 修正 `RunnaoMascot.dispose()`。
- 修正 `MockRecordService.getRecordById()` nullable 契約。
- 修正 `SupabaseRecordService` 的使用者範圍查詢。
- 補完忘記密碼頁面與 `forgotPassword()` provider flow。
- 加入 mock record 本機持久化。
- 加入目標下班時間持久化。
- 補上通知設定頁與提醒偏好 provider。
- 補上 shared streaks、reaction、分享能力，並同步 mock / live social service 介面。

## 接下來的優先順序

### P0

- 把 asset-based env 風險降到只保留公開 client config。
- 補上真正的本機通知排程與權限流程。
- 補齊 social graph schema：`friends` / `follows` / `clubs` / `post_reactions` 與對應 policy。
- 為新增的持久化與通知設定補更完整的測試。

### P1

- feed / leaderboard 分頁、快取與 loading states。
- 分享卡片與 deep link 導流。
- 補 crash monitoring 與 product analytics。
- 改善 leaderboard / social live mode 的 fallback 與空狀態體驗。

### P2

- shared streak 成就、群組 club、好友挑戰。
- 更完整的社交互動素材，例如類似 RealMoji 的回應形式。
- in-app review、推播成效追蹤與成長迴路優化。

## 成功條件

- 新增功能在 mock mode 可完整走通。
- live mode 在缺少後端 schema 時不會直接 crash。
- 文件、測試與 CI 能反映目前真實狀態。

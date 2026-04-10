# Blockers / 風險

## Active blockers

目前沒有把整個開發流程卡死的 blocker，但仍有幾個不能假裝已完成的產品級缺口。

## Open risks

### 1. Social graph schema 尚未真正落地

- 這是社交功能往 live mode 前進的主要阻礙。
- `getFriends()`、`friend streaks`、`post reactions` 雖然已補接口與 UI，但仍依賴 Supabase 端對應 table / view / policy。
- `supabase_social_service.dart` 的 `getFriends()` 目前直接撈全體 `profiles`，而非真正的好友關係。
- 下一步需要明確定義 `friends`、`follows`、`clubs`、`post_reactions` 與 RLS 規則。

### 2. Env 仍是 asset-based 載入

- `.env` / `.env.local` 如果放入真正 secret，仍會跟著 Flutter assets 一起被打包。
- 建議只保留公開的 client config，任何 server secret 一律移到後端或 deployment secret。

### 3. 測試覆蓋仍偏薄

- 目前雖然補上了 `mock_social_service` 與 `off_duty_flow` 的測試，但 Widget 層級 (如首頁流程、交友牆元件互動) 尚未擁有自動化 UI 測試。
- Dashboard 及設定偏好的自動化測試也仍欠缺。

# Blockers / 風險

## Active blockers

目前沒有把整個開發流程卡死的 blocker，但還有幾個不能假裝已完成的產品級缺口。

## Open risks

### 1. Env 仍是 asset-based 載入

- 這是目前最高風險的工程問題。
- `.env` / `.env.local` 如果放入真正 secret，仍會跟著 Flutter assets 一起被打包。
- 建議只保留公開的 client config，任何 server secret 一律移到後端或 deployment secret。

### 2. Social graph schema 尚未真正落地

- 這是社交功能往 live mode 前進的主要阻礙。
- `getFriends()`、`friend streaks`、`post reactions` 雖然已補接口，但仍依賴 Supabase 端對應 table / view / policy。
- 下一步需要明確定義 `friends`、`follows`、`clubs`、`post_reactions` 與 RLS 規則。

### 3. 系統通知尚未接入原生排程

- 目前只有通知偏好、提醒時間與 UI 預覽。
- 真正要做到可用，還需要補 `flutter_local_notifications`、時區處理與平台權限流程。
- 在這之前，提醒功能屬於「設定已就位、排程未接線」狀態。

### 4. 測試覆蓋仍偏薄

- 現在主要還是 auth service 與 mock record persistence 的 unit tests。
- notification preferences、social reaction / streak provider 都還缺 focused tests。
- 現階段雖然功能能跑，但回歸保障還不夠厚，這點不能硬裝沒事。

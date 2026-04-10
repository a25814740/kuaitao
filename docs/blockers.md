# Blockers / 風險

## Active blockers

目前沒有把整個開發流程卡死的 blocker，但仍有幾個不能假裝已完成的產品級缺口。

## Open risks

### 1. 相簿存圖需要平台權限補齊

- 目前截圖分享功能已接上 `screenshot` + `gal`，邏輯與 UI 都已到位。
- 若要在 Android / iOS 實機穩定存到相簿，仍需要補對應平台權限與設定檔。
- 這不是 Dart 層的功能缺失，而是平台整合尚未完整落地。

### 2. Social graph schema 尚未真正落地

- 這是社交功能往 live mode 前進的主要阻礙。
- `getFriends()`、`friend streaks`、`post reactions` 雖然已補接口與 UI，但仍依賴 Supabase 端對應 table / view / policy。
- `supabase_social_service.dart` 的 `getFriends()` 目前直接撈全體 `profiles`，而非真正的好友關係。
- 下一步需要明確定義 `friends`、`follows`、`clubs`、`post_reactions` 與 RLS 規則。

### 3. Env 仍是 asset-based 載入

- `.env` / `.env.local` 如果放入真正 secret，仍會跟著 Flutter assets 一起被打包。
- 建議只保留公開的 client config，任何 server secret 一律移到後端或 deployment secret。

### 4. 測試覆蓋仍偏薄

- 目前主要是 auth service 與 mock record persistence 的 unit tests。
- 新加的首頁塊陶流程、通知偏好、dashboard 與社交牆互動還缺 focused tests。
- 現階段功能能跑，但回歸保障還不夠厚。

### 5. `home_page.dart` Timer 16ms 全頁 setState（效能風險）

- 首頁倒計時使用 `Timer.periodic(Duration(milliseconds:16))` 直接 `setState` 整個頁面。
- 目前畫面元件量尚可，但若頁面複雜度上升，會有掉幀與耗電風險。
- 建議：把倒計時區塊抽成獨立 widget，只讓時鐘那一格重建。

### 6. 成就頁數值仍為 hardcode mock

- `achievements_page.dart` 的 BentoTile（成就總分、獎盃收集度）目前是固定值，已加 `(示意數值)` 標注。
- 正式上線前需要接上 Supabase 查詢，從 `profiles` 或 `achievements` 表讀取真實資料。

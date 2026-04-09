# 資料模型

## `AppUser`

檔案：`lib/shared/models/app_user.dart`

欄位重點：

- `id`
- `email`
- `displayName`
- `avatarUrl`
- `authProvider`
- `level`
- `xp`
- `totalEscapes`

## `EscapeRecord`

檔案：`lib/shared/models/escape_record.dart`

用途：記錄一次「塊陶啊!!」的結果。

欄位重點：

- `id`
- `userId`
- `actualTime`
- `targetTime`
- `diff`
- `status`
- `score`
- `note`

## `WorkRecord`

檔案：`lib/shared/models/work_record.dart`

用途：首頁與歷史/成就延伸邏輯使用的工作紀錄模型。

## `Post`

檔案：`lib/services/social/social_service.dart`

目前社交貼文模型直接定義在 service 檔案裡，代表社交 domain 還沒完全獨立成成熟模組。  
如果社交功能繼續擴張，建議之後搬到 `lib/shared/models/`。

## `LeaderboardEntry`

檔案：`lib/services/social/leaderboard_service.dart`

用於全站 / 好友 / 本週排行榜顯示。

## 目前缺口

- 還沒有獨立的 `FriendRelation` / `FollowRelation` model
- 還沒有 comment / reaction 的完整 model
- 還沒有本機快取資料表設計
- 文件裡不再把 `SessionInfo` 視為已存在，因為目前 repo 內沒有真正落地這個 model

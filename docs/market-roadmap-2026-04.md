# 市場對齊功能路線圖｜2026-04

## 我怎麼判斷

我不是憑感覺亂湊，而是看兩種訊號：

1. 熱門產品已驗證的留存/社交模式
2. Flutter 生態裡已被大量使用的成熟套件

## 看到的市場訊號

### 1. 朋友連勝 + 提醒，比單人 streak 更黏

- Duolingo 在 2024 推出 Friend Streak，支援最多 5 位朋友共享 streak，還能互相 nudge
- 官方文中直接提到：至少有一個 shared streak 的使用者，完成每日任務的機率高 22%
- 對 `塊陶啊!!` 來說，這意味著「個人下班紀錄」應該升級成「朋友一起準時下班的承諾」

### 2. Widget / 提醒不是裝飾，是留存槓桿

- Duolingo 把 widget 當成 habit lever，不是資訊展示板
- 他們強調 widget 的核心任務是提醒今天還沒完成任務、讓人回來點擊
- 對 `塊陶啊!!` 來說，最自然的對應就是：下班倒數提醒、快到點提示、今天還沒按按鈕的提醒

### 3. 快速 reaction 比長留言更容易形成日常互動

- BeReal 的 RealMojis 主打 personalized quick reactions，而且可以即時反應朋友內容
- 現在專案只有 like / comment 雛形，互動太重，不夠日常
- 更好的方向是：先補「一鍵反應」，再補重型留言

### 4. 社群不是只有排行榜，還要有 club / consistency loop

- Strava 2026 已把 Clubs、Streaks 放進正式產品表面
- 這代表「群組 + 一致性追蹤」已經是成熟的社交留存模式
- `塊陶啊!!` 很適合做成公司 / 部門 / 朋友群的 weekly club 排行

## 這個專案現在最該新增或修改的功能

### P0｜修改：補本機持久化，先把 mock 體驗做成真的

- 原因：現在 mock record 還是 in-memory，重開 App 戰績就消失
- 建議套件：`drift`
- 為什麼選它：
  - pub.dev 顯示 `drift` 有 2.3k likes、66 萬以上下載
  - reactive、跨平台、型別安全，很適合現在的 Riverpod 架構
- 建議做法：
  - 先把 `EscapeRecord` 做本機表
  - mock mode 直接走本機 DB
  - live mode 再加同步策略

### P0｜修改：把 forgot password 從 placeholder 補成正式流程

- 原因：這不是 nice-to-have，是 auth flow 缺口
- 建議：
  - email input
  - 成功提示
  - 錯誤提示
  - 單元或 widget test

### P0｜新增：提醒與連勝機制

- 市場依據：
  - Duolingo friend streak
  - Duolingo widget / push reminder
  - Strava weekly streak
- 建議套件：`flutter_local_notifications`
- 為什麼選它：
  - pub.dev 顯示 7.2k likes
  - 支援排程本機通知，適合「下班前 10 分鐘提醒」、「朋友還沒下班提醒」
- 建議功能：
  - 每日預設下班時間提醒
  - 最後 10 分鐘衝刺提醒
  - 朋友 shared streak nudge

### P1｜新增：分享卡與 deep link 邀請

- 市場依據：社交產品的成長迴圈都靠「能分享」與「分享後能回流」
- 建議套件：
  - `share_plus`
  - `app_links`
- 為什麼選它們：
  - `share_plus` 有 3.9k likes，直接包平台分享 UI
  - `app_links` 支援 App Links / Universal Links / custom scheme
- 建議功能：
  - 今日戰績卡分享
  - 邀請朋友加入 shared streak
  - 打開連結直達挑戰頁或朋友頁

### P1｜修改：社交互動從重留言改成「快反應優先」

- 市場依據：BeReal RealMojis
- 建議做法：
  - 先做 4~6 種一鍵 reaction
  - 保留 comment，但不要把 comment 當成唯一互動手段
- 套件層面：
  - 這塊主要靠資料模型，不一定要加外部套件
  - 但圖片頭像建議補 `cached_network_image`

### P1｜修改：feed / leaderboard 加上分頁與圖片快取

- 建議套件：
  - `infinite_scroll_pagination`
  - `cached_network_image`
- 為什麼選它們：
  - `infinite_scroll_pagination` 是 Flutter Favorite，4.0k likes
  - `cached_network_image` 有 6.9k likes
- 建議做法：
  - 社交牆先從 cursor / page based 分頁開始
  - 排行榜與朋友清單都不要再一次全撈
  - 頭像與分享圖都走快取

### P1｜新增：觀測能力，不要等正式上線才靠猜

- 建議套件：
  - `sentry_flutter`
  - `firebase_analytics`
  - `firebase_remote_config`
- 為什麼選它們：
  - `sentry_flutter` 支援 native crash
  - `firebase_analytics` 下載量與成熟度都夠
  - `firebase_remote_config` 可在不重發版的情況下調整文案/行為
- 建議追的事件：
  - `off_duty_pressed`
  - `off_duty_on_time`
  - `off_duty_late`
  - `streak_started`
  - `friend_invited`
  - `share_card_sent`

### P2｜新增：適時請使用者評分

- 建議套件：`in_app_review`
- 做法：
  - 不要放常駐按鈕
  - 在使用者達成 streak、首次滿分、或連續回訪後觸發

## 我建議你現在先改哪些，不要先改哪些

### 先做

1. 本機持久化
2. 忘記密碼正式流程
3. 提醒 / streak / nudge
4. 分享卡 + deep link
5. feed / leaderboard 分頁與快取

### 先不要急著做

- 太重的留言系統
- 複雜商城或虛擬貨幣
- 過早的付費牆
- 過多主題皮膚

## 參考來源

- Duolingo Friend Streak：https://blog.duolingo.com/friend-streak/
- Duolingo Widget：https://blog.duolingo.com/widget-feature/
- BeReal RealMojis：https://help.bereal.com/hc/en-us/articles/7536240858653-RealMojis
- Strava Clubs：https://support.strava.com/hc/en-us/articles/221622188-Clubs-on-the-Mobile-App
- Strava Streaks：https://support.strava.com/hc/en-us/articles/36553427481997-Streaks-on-Strava
- drift：https://pub.dev/packages/drift
- flutter_local_notifications：https://pub.dev/packages/flutter_local_notifications
- share_plus：https://pub.dev/packages/share_plus
- app_links：https://pub.dev/packages/app_links
- cached_network_image：https://pub.dev/packages/cached_network_image
- infinite_scroll_pagination：https://pub.dev/packages/infinite_scroll_pagination
- sentry_flutter：https://pub.dev/packages/sentry_flutter
- firebase_analytics：https://pub.dev/packages/firebase_analytics
- firebase_remote_config：https://pub.dev/packages/firebase_remote_config
- in_app_review：https://pub.dev/packages/in_app_review

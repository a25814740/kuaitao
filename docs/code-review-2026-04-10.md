# Code Review｜2026-04-10

## 這次 review 範圍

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
- `lib/services/social/social_service.dart`
- `lib/services/social/mock_social_service.dart`
- `lib/services/auth/mock_auth_service.dart`
- `lib/shared/providers/record_providers.dart`
- `lib/shared/models/app_user.dart`

---

## 已修復項目

### B01｜home_page.dart — widget tree 結構錯誤

- **位置**：`_buildTodayStatusTile`
- **問題**：Container 的 `),` 少了一個，導致 Badge pill 和大標題文字屬於同一層，結構層級錯位、間距消失
- **修復**：補上正確的 `),` 和 `const SizedBox(height: 14)`
- **影響**：嚴重 UI 排版問題，狀態 tile 標題寬度異常

### B02｜home_page.dart — 開發備注混入 UI 文字

- **位置**：`_buildMascotSummaryTile` description
- **問題**：「人物在左邊，數字在右邊，現在終於不用擠成兩塊」是 layout 開發備注
- **修復**：替換為「把握好下班時間，準時按下按鈕分數最高。」

### B03｜router.dart — LegalPage placeholder 字串洩漏風險

- **位置**：`/legal/:type` route builder
- **問題**：傳入 `'This is the $type content placeholder.'`，若 `_buildSections` 的邊界判斷失效就會顯示給使用者
- **修復**：改為傳入空字串 `''`，由 `legal_page.dart` 的繁中 fallback sections 接管

### B04｜social_feed_page.dart — 加好友 SnackBar 是 debug 訊息

- **位置**：`AppPageHeader trailing` button
- **問題**：`'好友 schema 還是 mock，先用目前清單示意。'` 是工程師備注
- **修復**：改為 `'加好友功能正在開發中，敬請期待！'`

### B05｜social_feed_page.dart — 好友空狀態含技術術語

- **位置**：`_FriendsSectionBuilder` 的 empty state
- **問題**：`'等真正的 friends schema 落地後，這裡會顯示可互動的名單。'` 包含技術術語，且缺乏行動引導
- **修復**：替換為友善文字，並加入「尋找好友」CTA 按鈕（mock SnackBar 回饋）

### B06｜achievements_page.dart — hardcode 假數據無標示

- **位置**：BentoTile（成就總分 2,840、獎盃收集度 18/45）
- **問題**：使用者無法分辨是真實數據還是示意
- **修復**：`sub` 改為 `(示意數值)`，明確標示

### B07｜history_page.dart — 無底部導覽列

- **位置**：`HistoryPage.build()`
- **問題**：進入紀錄頁後 NavBar 消失，使用者必須按返回才能導航
- **修復**：補上 `AppBottomNavBar(active: AppBottomNavItem.home)`

### B08｜settings_page.dart — 簡體中文字混入

- **位置**：`AppPageHeader` subtitle
- **問題**：`'所有应用設定...'`、`'法务'`、`'安全項目'` 是簡體中文
- **修復**：改為繁體 `'所有應用程式設定集中在這裡，包含下班時間、安全設定與法務頁面。'`

### B09｜全站 9 個頁面 subtitle 是工程師備注

- **位置**：所有主要頁面的 `AppPageHeader subtitle`
- **問題**：副標題用來記錄 layout spec，不是給使用者看的
- **修復**：依各頁面情境改為繁中用戶說明文字

---

## UX 改進

### U01｜login_page.dart — Mock 模式無帳號提示

- **修復**：在 `EnvConfig.useMock == true` 時，Form 頂端顯示測試帳號提示框（生產環境完全隱藏）

### U02｜social_feed_page.dart — 發貼後鍵盤不收起

- **修復**：`_createPost` 送出後補上 `FocusScope.of(context).unfocus()`

### U03｜social_feed_page.dart — 好友空狀態缺 CTA

- **修復**：補「尋找好友」按鈕，引導使用者採取行動

---

## 仍未修復的問題（搬至 blockers.md）

| 編號 | 問題 | 理由 |
|------|------|------|
| R1 | `home_page.dart` 的 `Timer.periodic(16ms)` 全頁 setState | 需要架構性改動，單獨 PR |
| R2 | `supabase_social_service.dart` `getFriends()` 撈全體 profiles | 需要後端 schema 配合 |
| R3 | 成就頁數值尚未接 Supabase 真實查詢 | 需要 `achievements` table 設計 |

---

## Validation

```
flutter analyze → Exit code: 0
info × 2（constructor 順序建議，非 error）
error × 0
```

**Commit**：`fix: code review - UX copy, widget tree bug fixes, history nav, mock hints`

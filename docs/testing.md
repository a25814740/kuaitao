# 測試說明

## 建議執行順序

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

## 2026-04-09 Auth UI 驗證

- `flutter analyze`
  - 無新增 error
  - issue 數由 137 降到 136，這次調整沒有引入新的 analyzer 問題
- `flutter test`
  - 6 tests 全數通過

## 2026-04-09 Main layout 驗證

- `flutter analyze`
  - 無 error
  - 目前為 105 個既有 lint / info，這輪修正沒有留下新的 compile error
- `flutter test`
  - 6 tests 全數通過

## 什麼情況一定要跑 `build_runner`

只要你碰到以下任一類型，就要先跑：

- `@riverpod` provider
- `freezed` model
- `json_serializable` model

## 目前驗證狀態

- `flutter analyze`
  - 2026-04-09 無 error
  - issue 數量已由 193 降到 130，剩餘大多是舊檔 lint、style 排序與 deprecated API
- `flutter test`
  - 2026-04-09 共 6 個 tests，全數通過

## 現有測試

- `test/unit/auth_service_test.dart`
  - 覆蓋 mock auth 的登入、登出、Google 登入、忘記密碼
- `test/unit/mock_record_service_test.dart`
  - 覆蓋 mock record 的本機持久化與刪除同步

## 這輪建議補上的 smoke test

- Home
  - 未下班時按下 `塊陶啊!!`，會先出現倒數與早退按鈕
  - 早退後會產生當日紀錄，且同日不可重複按
  - 超過 30 分鐘後會顯示加班提醒版型
- History
  - 刪除今天紀錄後，首頁按鈕重新可按
- Profile
  - 今日分數、逃脫次數、本月成績同列顯示
  - 評分規則與今日戰報各自獨立成區塊
- Social
  - shared streaks 可左右滑動
  - 好友列表有明確標題與卡片
  - 右上角加好友入口存在
- Settings / Legal
  - 設定、通知、帳號安全、條款、隱私頁都沿用主 App 殼層與樣式
## 2026-04-09 Header overflow 驗證

- `flutter analyze`
  - 無 error
  - 目前為 104 個既有 lint / info

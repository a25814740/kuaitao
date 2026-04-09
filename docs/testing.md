# 測試說明

## 建議執行順序

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

## 什麼情況一定要跑 `build_runner`

只要你碰到以下任一類型，就要先跑：

- `@riverpod` provider
- `freezed` model
- `json_serializable` model

## 目前驗證狀態

- `flutter pub run build_runner build --delete-conflicting-outputs`
  - 2026-04-09 已通過。
- `flutter analyze`
  - 2026-04-09 無 error。
  - 仍有 194 個 warning / info，主要是舊檔 lint 與 deprecated API。
- `flutter test`
  - 2026-04-09 共 6 個 tests，全數通過。

## 現有測試

- `test/unit/auth_service_test.dart`
  - 覆蓋 mock auth 的登入、登出、Google 登入、忘記密碼。
- `test/unit/mock_record_service_test.dart`
  - 覆蓋 mock record 的本機持久化與刪除同步。

## GitHub Actions

CI 設定檔：

- [flutter-ci.yml](/C:/Users/eden/Documents/front-end/kuaitao/.github/workflows/flutter-ci.yml)

觸發時機：

- `push`
- `pull_request`

執行項目：

1. `flutter pub get`
2. `flutter pub run build_runner build --delete-conflicting-outputs`
3. `flutter analyze`
4. `flutter test`

## 建議補上的 smoke test

- Auth
  - mock mode 的登入 / 註冊 / 登出 / 忘記密碼。
- Records
  - 新增紀錄、刪除紀錄、重開 app 後資料仍存在。
- Notifications
  - 通知偏好切換後重新進頁面，設定仍被保留。
- Social
  - 發文、like、comment、reaction、shared streak 區塊顯示。
- Routing
  - 未登入會被導向 `/welcome`，登入後進 `/home`。

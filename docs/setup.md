# 安裝與啟動

## 先決條件

- Flutter 3.41.x 以上
- Dart 3.11.x 以上
- 建議使用 Android Studio 或 VS Code（含 Flutter / Dart plugin）

## 初始化

1. 安裝依賴

```bash
flutter pub get
```

2. 生成程式碼

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. 複製環境檔

```bash
copy .env.example .env
copy .env.local.example .env.local
```

## 本機開發

先用 mock mode，這樣不需要 Supabase 也能把主要流程跑起來。

```env
APP_USE_MOCK=true
```

啟動：

```bash
flutter run
```

## 切換到 live mode

1. 在 `.env.local` 或 `.env` 填入：
   - `SUPABASE_URL`
   - `SUPABASE_ANON_KEY`
2. 設定 `APP_USE_MOCK=false`
3. 若要使用 Google / Apple 登入，再補齊對應 client id / service id

## 注意

- 目前 `EnvConfig.init()` 會優先載入 `.env.local`，找不到才退回 `.env`。
- 若 live mode 缺少 Supabase 設定或初始化失敗，App 會在 runtime 自動回退到 mock mode。
- `.env` / `.env.local` 目前仍是 Flutter assets，請勿存放真正的 server secret。

## 驗證

```bash
flutter analyze
flutter test
```

# 環境變數

## 原則

- 不提交真正秘密
- 目前這兩個檔案會被 Flutter 打包成 assets，所以只能放「客戶端可公開」設定
- 真正 server-only secret 應改走後端、CI secret 或 `--dart-define`

## 載入順序

`EnvConfig.init()` 目前邏輯：

1. 先讀 `.env.local`
2. 若不存在，再讀 `.env`
3. 都沒有時，使用 fallback 值

## 目前支援的變數

- `APP_NAME`
- `APP_ENV`
- `APP_USE_MOCK`
- `API_BASE_URL`
- `SUPABASE_URL`
- `SUPABASE_ANON_KEY`
- `GOOGLE_WEB_CLIENT_ID`
- `GOOGLE_IOS_CLIENT_ID`
- `GOOGLE_ANDROID_CLIENT_ID`
- `APPLE_SERVICE_ID`
- `APPLE_REDIRECT_URI`
- `SENTRY_DSN`

## 使用建議

- `APP_USE_MOCK=true`
  - 本機 UI / 流程開發用
  - 不需要後端
- `APP_USE_MOCK=false`
  - 只在 `SUPABASE_URL` 與 `SUPABASE_ANON_KEY` 都存在時使用
  - 若缺值或 Supabase 初始化失敗，程式會回退到 mock mode

## 目前風險

- `pubspec.yaml` 仍將 `.env` / `.env.local` 列進 `flutter.assets`
- 這代表任何放進去的值都能被取出
- `SUPABASE_ANON_KEY` 屬於客戶端可見設定，問題不大
- 但如果之後把真正 secret、管理金鑰或內部 endpoint 放進去，就會直接外流

## 建議下一步

1. 保留 `.env` 只放公開 client config
2. 把真正 secret 移到後端或部署平台 secret
3. 中期改為 `--dart-define` 或原生平台設定，避免 asset-based env

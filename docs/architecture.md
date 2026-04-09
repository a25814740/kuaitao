# 架構說明

## 專案定位

`kuaitao` 是一個 Flutter App，核心主題是「下班紀錄 + 遊戲化 + 社交互動」。  
目前架構重點不是做完所有功能，而是先把「mock 可跑、live 可接、文件可交接」這三件事做穩。

## 主要技術棧

- Flutter
- Riverpod + `riverpod_annotation`
- go_router
- Supabase
- flutter_dotenv
- freezed / json_serializable / build_runner

## 目前的程式結構

```text
lib/
├─ main.dart
├─ app/
│  ├─ app.dart
│  ├─ router.dart
│  └─ theme/
├─ core/
│  ├─ env/
│  ├─ error/
│  ├─ network/
│  ├─ storage/
│  └─ widgets/
├─ features/
│  ├─ auth/
│  ├─ gamification/
│  ├─ home/
│  ├─ onboarding/
│  ├─ profile/
│  ├─ records/
│  ├─ settings/
│  └─ social/
├─ services/
│  ├─ auth/
│  ├─ record/
│  └─ social/
└─ shared/
   ├─ models/
   └─ providers/
```

## Runtime 模式

### Mock mode

- `APP_USE_MOCK=true`
- `authServiceProvider` 走 `MockAuthService`
- `recordServiceProvider` 走 `MockRecordService`
- `socialServiceProvider` / `leaderboardServiceProvider` 走 mock service

### Live mode

- `APP_USE_MOCK=false`
- `main.dart` 會嘗試初始化 Supabase
- 若缺少設定或初始化失敗，現在會自動回退到 mock mode

## 主要資料流

### 認證

`Page -> AuthController -> AuthService -> Mock/Supabase implementation`

### 紀錄

`HomePage -> RecordNotifier -> RecordService -> Mock/Supabase implementation`

### 社交 / 排行

`Page -> provider -> SocialService / LeaderboardService -> Mock/Supabase implementation`

## 目前已知架構缺口

- `.env` / `.env.local` 仍用 Flutter assets 載入，安全策略還不夠乾淨
- `ForgotPasswordPage` 還是 placeholder UI，不是完整流程
- 社交好友圖譜尚未落地，`SupabaseSocialService.getFriends()` 目前只是抓 `profiles`
- feed / leaderboard 還沒有 pagination、快取與圖片最佳化
- mock record 仍是 in-memory，沒有本機持久化

## 新增功能時的建議落點

- UI / flow：`lib/features/...`
- 商業邏輯：`lib/shared/providers/...`
- 後端或資料來源切換：`lib/services/...`
- model：`lib/shared/models/...`
- 跨功能設定與元件：`lib/core/...`、`lib/app/...`
- 文件：`docs/`

# 塊陶啊!! Kuaitao

一個用 Flutter 製作的「下班儀式感 + 遊戲化 + 社交互動」產品型 App。  
目前專案已具備可跑的 mock 流程、Riverpod 狀態管理、go_router 路由與 Supabase 抽象層，但還有幾個明顯的產品與工程缺口要補。

## 目前狀態

- Flutter 主體可啟動，`flutter test` 可通過。
- Auth / Record / Social 已拆成 mock 與 live service。
- 文件系統已補上 Codex 接手需要的規格、進度、阻塞、review 與 roadmap。
- GitHub Actions 已新增 `flutter analyze` + `flutter test`。

## 快速開始

1. 安裝依賴

```bash
flutter pub get
```

2. 產生 Riverpod / Freezed / JSON 生成檔

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. 建立本機環境檔

```bash
copy .env.example .env
copy .env.local.example .env.local
```

4. 先用 mock mode 啟動

```bash
flutter run
```

## 常用驗證

```bash
flutter analyze
flutter test
```

## 重要文件

- 產品規格：[docs/product-spec.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/product-spec.md)
- 最新 review：[docs/code-review-2026-04-09.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/code-review-2026-04-09.md)
- 市場/功能路線圖：[docs/market-roadmap-2026-04.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/market-roadmap-2026-04.md)
- 開發計畫：[docs/plan.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/plan.md)
- 安裝與執行：[docs/setup.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/setup.md)
- 環境變數：[docs/env.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/env.md)
- 測試流程：[docs/testing.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/testing.md)
- 架構說明：[docs/architecture.md](/C:/Users/eden/Documents/front-end/kuaitao/docs/architecture.md)

## 注意

- `.env` / `.env.local` 目前仍透過 Flutter assets 載入，請只放「客戶端可公開」的設定值，不要把真正秘密塞進去。
- 社交好友圖譜、忘記密碼完整流程、排行榜與貼文後端 schema 仍未完全落地，詳細見 review 與 roadmap 文件。

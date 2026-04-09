# Codex 接手指南

## 先讀哪些檔

1. `AGENTS.md`
2. `TASK.md`
3. `docs/plan.md`
4. `docs/progress.md`
5. `docs/blockers.md`
6. `docs/code-review-2026-04-09.md`
7. `docs/market-roadmap-2026-04.md`
8. `docs/setup.md`
9. `docs/env.md`
10. `docs/testing.md`

## 進 repo 後先確認

- `pubspec.yaml`
- `lib/app/router.dart`
- `lib/shared/providers/auth_providers.dart`
- `lib/shared/providers/data_providers.dart`
- `lib/services/record/`
- `lib/services/social/`

## 這個 repo 的幾個地雷

- `.env` / `.env.local` 還是 asset-based 載入
- 社交好友關係還沒真正建模
- 忘記密碼頁面還是 stub
- 很多 UI 看起來完整，但後面 service 仍可能只是 placeholder

## 每次工作後至少更新

- `docs/plan.md`
- `docs/progress.md`
- `docs/blockers.md`
- `docs/setup.md`
- `docs/env.md`
- `docs/testing.md`
- `docs/architecture.md`

## 驗證基線

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

如果只動文件，不一定要全部重跑；但只要碰到 Dart code，至少要補上相關驗證結果。

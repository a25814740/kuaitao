# 認證架構

## 目前做法

認證層使用 `AuthService` 抽象，UI 只透過 provider / controller 呼叫，不直接綁死 Supabase SDK。

## 主要元件

- `AuthService`
- `MockAuthService`
- `SupabaseAuthService`
- `authServiceProvider`
- `authStateProvider`
- `AuthController`

## 已接好的流程

- Email / Password 登入
- Email / Password 註冊
- 登出
- 更新密碼
- Google / Apple OAuth trigger（live mode 觸發點已在）

## 目前還不完整的地方

- `ForgotPasswordPage` 還沒有正式表單與 service 串接
- `deleteAccount()` 在 `SupabaseAuthService` 仍是 stub
- mock auth 沒有持久化 session，只存在記憶體

## Session 現況

- live mode：由 Supabase SDK 管理 session
- mock mode：由 `MockAuthService` 的 in-memory stream 管理
- 專案內目前沒有自建 token persistence 流程，先不要把 `flutter_secure_storage` 視為已經真的用上

## 注意

- 如果 live mode 初始化失敗，程式現在會回退 mock mode，避免 provider 仍去讀未初始化的 `Supabase.instance.client`
- 若之後要補正式忘記密碼、刪帳號、2FA，需要一起補文件與測試

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kuaitao/core/env/env_config.dart';
import 'package:kuaitao/core/widgets/app_text_field.dart';
import 'package:kuaitao/features/auth/widgets/auth_shell.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String _mapLoginError(Object error) {
    final message = error.toString();
    if (message.contains('Invalid login credentials')) {
      return '帳號或密碼不正確，先檢查一下再衝。';
    }
    if (message.contains('Email not confirmed')) {
      return '這個信箱還沒完成驗證，先去收一下驗證信。';
    }
    if (message.contains('Too many requests')) {
      return '你剛剛點太快了，稍等一下再登入。';
    }
    return '登入失敗，請稍後再試一次。';
  }

  Future<void> _handleSocialLogin(Future<void> Function() action) async {
    try {
      await action();
      final currentUser = await ref.read(authServiceProvider).getCurrentUser();
      if (mounted && currentUser != null) {
        context.go('/home');
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_mapLoginError(error)),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _handleLogin() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    try {
      await ref.read(authControllerProvider.notifier).login(
            _emailController.text.trim(),
            _passwordController.text,
          );
      if (mounted) {
        context.go('/home');
      }
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_mapLoginError(error)),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return AuthShell(
      showBackButton: true,
      onBack: () => context.go('/'),
      eyebrow: 'RUNNAO ACCESS',
      title: '回來吧，今天還能再塊陶一次',
      subtitle: '登入之後，首頁、紀錄、好友牆都會跟著你的節奏一起跑。',
      child: AuthCard(
        title: '登入',
        subtitle: '用信箱登入，或者直接接續 Apple / Google。',
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (EnvConfig.useMock)
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF2D6),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0x33FF7F1F)),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('🧪 Mock 模式', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Color(0xFF8C3B00))),
                      SizedBox(height: 6),
                      Text('資深帳號: test@test.com\n空白帳號: empty@test.com\n密碼: 123456（或任意6位）', style: TextStyle(fontSize: 11, color: Color(0xFF9B4307), height: 1.6)),
                    ],
                  ),
                ),
              AutofillGroup(
                child: Column(
                  children: [
                    AppTextField(
                      labelText: '電子郵件地址',
                      hintText: 'name@example.com',
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [
                        AutofillHints.username,
                        AutofillHints.email
                      ],
                      prefixIcon: const Icon(Icons.mail_outline_rounded),
                      validator: (value) {
                        return value?.contains('@') == true
                            ? null
                            : '請輸入正確的電子郵件地址';
                      },
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      labelText: '密碼',
                      hintText: '至少 6 個字元',
                      isPassword: true,
                      controller: _passwordController,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.password],
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      validator: (value) {
                        return (value?.length ?? 0) >= 6 ? null : '密碼至少要 6 個字元';
                      },
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => context.push('/forgot-password'),
                  child: const Text('無法登入嗎？'),
                ),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: authState is AsyncLoading ? null : _handleLogin,
                child: Text(authState is AsyncLoading ? '登入中...' : '登入'),
              ),
              const SizedBox(height: 20),
              const AuthDivider(),
              const SizedBox(height: 20),
              SocialAuthButton.apple(
                onPressed: () => _handleSocialLogin(
                  () async => ref.read(authServiceProvider).loginWithApple(),
                ),
              ),
              const SizedBox(height: 12),
              SocialAuthButton.google(
                onPressed: () => _handleSocialLogin(
                  () async => ref.read(authServiceProvider).loginWithGoogle(),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('還沒有帳號？'),
                  TextButton(
                    onPressed: () => context.go('/register'),
                    child: const Text('立即註冊'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kuaitao/core/widgets/app_text_field.dart';
import 'package:kuaitao/features/auth/widgets/auth_shell.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String _mapRegisterError(Object error) {
    final message = error.toString();
    if (message.contains('User already registered') ||
        message.toLowerCase().contains('already exists')) {
      return '這個信箱已經註冊過了，直接登入比較快。';
    }
    if (message.contains('Password should be at least')) {
      return '密碼至少要 6 個字元，不然很容易翻車。';
    }
    if (message.contains('Invalid email')) {
      return '請輸入有效的電子郵件地址。';
    }
    return '註冊失敗，請稍後再試一次。';
  }

  Future<void> _handleSocialRegister(Future<void> Function() action) async {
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
          content: Text(_mapRegisterError(error)),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _handleRegister() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    try {
      await ref.read(authControllerProvider.notifier).register(
            _emailController.text.trim(),
            _passwordController.text,
          );

      final currentUser = await ref.read(authServiceProvider).getCurrentUser();

      if (!mounted) return;
      if (currentUser != null) {
        context.go('/home');
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('註冊成功，請先到信箱完成驗證後再登入。'),
          backgroundColor: Colors.green,
        ),
      );
      context.go('/login');
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_mapRegisterError(error)),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return AuthShell(
      showBackButton: true,
      onBack: () => context.go('/'),
      eyebrow: 'RUNNAO JOIN',
      title: '建立帳號，開始累積你的逃脫分數',
      subtitle: '註冊之後，今天幾點塊陶、提早多久、朋友怎麼看你，都會有地方好好記住。',
      child: AuthCard(
        title: '註冊',
        subtitle: '先用信箱建立帳號，也可以直接用 Apple / Google 開始。',
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.newPassword],
                      prefixIcon: const Icon(Icons.lock_outline_rounded),
                      validator: (value) {
                        return (value?.length ?? 0) >= 6 ? null : '密碼至少要 6 個字元';
                      },
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      labelText: '確認密碼',
                      hintText: '再輸入一次密碼',
                      isPassword: true,
                      controller: _confirmPasswordController,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.newPassword],
                      prefixIcon: const Icon(Icons.verified_user_outlined),
                      validator: (value) {
                        return value == _passwordController.text
                            ? null
                            : '兩次輸入的密碼不一致';
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: authState is AsyncLoading ? null : _handleRegister,
                child: Text(authState is AsyncLoading ? '建立中...' : '建立帳號'),
              ),
              const SizedBox(height: 20),
              const AuthDivider(),
              const SizedBox(height: 20),
              SocialAuthButton.apple(
                onPressed: () => _handleSocialRegister(
                  () async => ref.read(authServiceProvider).loginWithApple(),
                ),
              ),
              const SizedBox(height: 12),
              SocialAuthButton.google(
                onPressed: () => _handleSocialRegister(
                  () async => ref.read(authServiceProvider).loginWithGoogle(),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('已經有帳號了？'),
                  TextButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('直接登入'),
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

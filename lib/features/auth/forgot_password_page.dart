import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kuaitao/core/widgets/app_button.dart';
import 'package:kuaitao/core/widgets/app_text_field.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';

class ForgotPasswordPage extends ConsumerStatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  ConsumerState<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends ConsumerState<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    try {
      await ref
          .read(authControllerProvider.notifier)
          .forgotPassword(_emailController.text.trim());
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '重設密碼連結已寄到 ${_emailController.text.trim()}，請到信箱確認。',
          ),
          backgroundColor: Colors.green,
        ),
      );
      context.go('/login');
    } catch (error) {
      if (!mounted) {
        return;
      }

      var message = '寄送重設連結失敗，請稍後再試';
      final errorText = error.toString();
      if (errorText.contains('Invalid email')) {
        message = '信箱格式錯誤，請重新確認';
      } else if (errorText.contains('rate limit') ||
          errorText.contains('Too many requests')) {
        message = '嘗試次數過多，請稍後再試';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('重設密碼')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '忘記密碼了？',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              const Text(
                '輸入你的註冊信箱，我們會寄送重設密碼連結。',
                textAlign: TextAlign.center,
                style: TextStyle(height: 1.6, color: Color(0xFF8D4214)),
              ),
              const SizedBox(height: 32),
              AppTextField(
                labelText: 'Email',
                hintText: 'Enter your email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                    value?.contains('@') == true ? null : 'Invalid email',
              ),
              const SizedBox(height: 24),
              AppButton(
                text: '寄送重設連結',
                isLoading: authState is AsyncLoading,
                onPressed: _handleSubmit,
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.go('/login'),
                child: const Text('回到登入'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

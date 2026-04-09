import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kuaitao/core/widgets/app_button.dart';
import 'package:kuaitao/core/widgets/app_text_field.dart';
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

  Future<void> _handleRegister() async {
    if (_formKey.currentState?.validate() ?? false) {
      try {
        await ref.read(authControllerProvider.notifier).register(
          _emailController.text,
          _passwordController.text,
        );
        
        final currentUser = await ref.read(authServiceProvider).getCurrentUser();
        
        if (mounted) {
          if (currentUser != null) {
            context.go('/home');
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('註冊成功！請檢查郵件以驗證您的帳號。'),
                backgroundColor: Colors.green,
              ),
            );
            context.go('/login');
          }
        }
      } catch (e) {
        if (mounted) {
          // B12 Fix: user-friendly Chinese error messages
          String message = '註冊失敗，請稍後再試';
          final errStr = e.toString();
          if (errStr.contains('User already registered') || errStr.toLowerCase().contains('already exists')) {
            message = '此信箱已經註冊過，請直接登入';
          } else if (errStr.contains('Password should be at least')) {
            message = '密碼過短，請至少輸入 6 位數';
          } else if (errStr.contains('Invalid email')) {
            message = '信箱格式錯誤';
          }
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message), backgroundColor: Colors.red),
          );
        }
      }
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

    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Create Account',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              AppTextField(
                labelText: 'Email',
                hintText: 'Enter your email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: (v) => v?.contains('@') == true ? null : 'Invalid email',
              ),
              const SizedBox(height: 16),
              AppTextField(
                labelText: 'Password',
                hintText: 'Create a password',
                isPassword: true,
                controller: _passwordController,
                validator: (v) => (v?.length ?? 0) >= 6 ? null : 'Too short',
              ),
              const SizedBox(height: 16),
              AppTextField(
                labelText: 'Confirm Password',
                hintText: 'Confirm your password',
                isPassword: true,
                controller: _confirmPasswordController,
                validator: (v) => v == _passwordController.text ? null : 'Passwords do not match',
              ),
              const SizedBox(height: 32),
              AppButton(
                text: 'Register',
                isLoading: authState is AsyncLoading,
                onPressed: _handleRegister,
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account?'),
                  TextButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('Login'),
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

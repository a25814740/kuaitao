import 'package:flutter/material.dart';
import 'package:kuaitao/core/widgets/app_button.dart';
import 'package:kuaitao/core/widgets/app_text_field.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';

class AccountSecurityPage extends ConsumerStatefulWidget {
  const AccountSecurityPage({super.key});

  @override
  ConsumerState<AccountSecurityPage> createState() => _AccountSecurityPageState();
}

class _AccountSecurityPageState extends ConsumerState<AccountSecurityPage> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  Future<void> _handleUpdatePassword() async {
    if (_formKey.currentState?.validate() ?? false) {
      try {
        await ref.read(authControllerProvider.notifier).updatePassword(_newPasswordCtrl.text);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('密碼更新成功！'), backgroundColor: Colors.green),
          );
          _newPasswordCtrl.clear();
          _confirmPasswordCtrl.clear();
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('密碼更新失敗，請稍後再試。'), backgroundColor: Colors.red),
          );
        }
      }
    }
  }

  @override
  void dispose() {
    _newPasswordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('帳號與安全性')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                '更新密碼',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              // Supabase does not strictly require the old password to update the password 
              // for an authenticated user if using updateUser, but we can keep the fields for UX
              AppTextField(
                labelText: '新密碼',
                isPassword: true,
                controller: _newPasswordCtrl,
                validator: (v) => (v?.length ?? 0) >= 6 ? null : '密碼長度至少需 6 碼',
              ),
              const SizedBox(height: 16),
              AppTextField(
                labelText: '確認新密碼',
                isPassword: true,
                controller: _confirmPasswordCtrl,
                validator: (v) => v == _newPasswordCtrl.text ? null : '兩次輸入的新密碼不一致',
              ),
              const SizedBox(height: 24),
              AppButton(
                text: '確認修改',
                isLoading: authState is AsyncLoading,
                onPressed: _handleUpdatePassword,
              ),
              const SizedBox(height: 48),
              const Text(
                '雙重身份驗證 (2FA)',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('為您的帳號加上額外的安全保護 (開發中)。'),
              const SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('驗證應用程式'),
                subtitle: const Text('推薦使用 Google Authenticator 等'),
                trailing: Switch(value: false, onChanged: (v) {}),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

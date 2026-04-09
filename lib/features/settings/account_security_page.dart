import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_button.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/app_text_field.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';

class AccountSecurityPage extends ConsumerStatefulWidget {
  const AccountSecurityPage({super.key});

  @override
  ConsumerState<AccountSecurityPage> createState() =>
      _AccountSecurityPageState();
}

class _AccountSecurityPageState extends ConsumerState<AccountSecurityPage> {
  final _formKey = GlobalKey<FormState>();
  final _newPasswordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  @override
  void dispose() {
    _newPasswordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleUpdatePassword() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    try {
      await ref
          .read(authControllerProvider.notifier)
          .updatePassword(_newPasswordCtrl.text);
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('密碼已更新。')),
      );
      _newPasswordCtrl.clear();
      _confirmPasswordCtrl.clear();
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('更新密碼失敗，請稍後再試。')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return RunnaoAppShell(
      appBar: const AppPageHeader(
        eyebrow: 'SECURITY',
        title: '帳號安全',
        subtitle: '這裡只處理密碼和安全資訊，保留跟 App 同一套頁首與返回節奏。',
        showBackButton: true,
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          SurfaceTile(
            outlineStrong: true,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    '更新密碼',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: AppTheme.text,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    labelText: '新密碼',
                    isPassword: true,
                    controller: _newPasswordCtrl,
                    validator: (value) {
                      return (value?.length ?? 0) >= 6 ? null : '密碼至少要 6 個字元';
                    },
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    labelText: '再次確認密碼',
                    isPassword: true,
                    controller: _confirmPasswordCtrl,
                    validator: (value) {
                      return value == _newPasswordCtrl.text
                          ? null
                          : '兩次輸入的密碼不一致';
                    },
                  ),
                  const SizedBox(height: 24),
                  AppButton(
                    text: '更新密碼',
                    isLoading: authState is AsyncLoading,
                    onPressed: _handleUpdatePassword,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SurfaceTile(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  '安全提醒',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.text,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  '目前還沒有接上 2FA，這裡先保留為後續擴充入口。',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF8D4214),
                    height: 1.6,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

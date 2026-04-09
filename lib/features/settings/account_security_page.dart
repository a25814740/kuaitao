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
        const SnackBar(content: Text('密碼更新成功。')),
      );
      _newPasswordCtrl.clear();
      _confirmPasswordCtrl.clear();
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('密碼更新失敗，請稍後再試。')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return RunnaoAppShell(
      appBar: const AppPageHeader(
        eyebrow: 'SECURITY',
        title: '帳號與安全性',
        subtitle: '維持和主 App 相同的資訊層級與色彩節奏，把安全設定也放進品牌殼裡。',
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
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
                      return (value?.length ?? 0) >= 6 ? null : '密碼長度至少需 6 碼';
                    },
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    labelText: '確認新密碼',
                    isPassword: true,
                    controller: _confirmPasswordCtrl,
                    validator: (value) {
                      return value == _newPasswordCtrl.text
                          ? null
                          : '兩次輸入的新密碼不一致';
                    },
                  ),
                  const SizedBox(height: 24),
                  AppButton(
                    text: '確認修改',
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
                  '雙重驗證',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.text,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  '2FA 介面先保留位置，等後端與驗證流程接好後會沿用這個版型往下擴充。',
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

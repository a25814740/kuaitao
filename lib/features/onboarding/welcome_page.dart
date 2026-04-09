import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kuaitao/features/auth/widgets/auth_shell.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthShell(
      eyebrow: 'RUNNAO STARTER',
      title: '今天也要漂亮塊陶',
      subtitle: '準時打卡、準點下班，讓逃脫日常看起來像一場有紀錄的勝利。',
      child: AuthCard(
        title: '塊陶啊',
        subtitle: '把你的下班衝刺、分數、朋友牆都收進同一個節奏裡。',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => context.go('/register'),
              child: const Text('開始建立帳號'),
            ),
            const SizedBox(height: 14),
            OutlinedButton(
              onPressed: () => context.go('/login'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                side: const BorderSide(color: Color(0xFFD9CFC4), width: 1.3),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                backgroundColor: Colors.white,
              ),
              child: const Text(
                '我已經有帳號',
                style: TextStyle(
                  color: Color(0xFF5C1D00),
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              '畫面先做順，登入比較不會像是臨時借來的入口。這句有點自嘲，但也算老實。',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF8A4A20),
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

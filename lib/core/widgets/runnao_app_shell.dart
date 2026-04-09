import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';

class RunnaoAppShell extends StatelessWidget {
  final Widget child;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;

  const RunnaoAppShell({
    super.key,
    required this.child,
    this.appBar,
    this.bottomNavigationBar,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Stack(
        children: [
          Container(decoration: AppTheme.pageBackground),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(-0.6, -0.7),
                  radius: 0.18,
                  colors: [Color(0x61FFF5DC), Colors.transparent],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.7, -0.76),
                  radius: 0.16,
                  colors: [Color(0x42FFE9BC), Colors.transparent],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Opacity(
              opacity: 0.45,
              child: CustomPaint(
                painter: _StreakPainter(),
              ),
            ),
          ),
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 480),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Container(
                decoration: AppTheme.appShellDecoration,
                clipBehavior: Clip.antiAlias,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                  child: Scaffold(
                    backgroundColor: Colors.transparent,
                    resizeToAvoidBottomInset: true,
                    appBar: appBar,
                    body: SafeArea(
                      top: false,
                      bottom: false,
                      child: child,
                    ),
                    bottomNavigationBar: bottomNavigationBar != null
                        ? SafeArea(
                            top: false,
                            minimum: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                            child: bottomNavigationBar!,
                          )
                        : null,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StreakPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment(-1, -0.45),
        end: Alignment(1, 0.45),
        stops: [0, 0.38, 0.39, 0.4, 0.48, 0.49, 0.5, 0.65, 0.66, 0.67],
        colors: [
          Colors.transparent,
          Colors.transparent,
          Color(0xD9FFF0D2),
          Colors.transparent,
          Colors.transparent,
          Color(0xB3FFECD2),
          Colors.transparent,
          Colors.transparent,
          Color(0x73FFE4BE),
          Colors.transparent,
        ],
      ).createShader(Offset.zero & size);

    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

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
          // 1. Base Gradient Background (Full Screen)
          Container(
            decoration: AppTheme.pageBackground,
          ),
          
          // 2. Radial Gradients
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

          // 3. Shiny Streaks
          Positioned.fill(
            child: Opacity(
              opacity: 0.45,
              child: CustomPaint(
                painter: _StreakPainter(),
              ),
            ),
          ),

          // 4. Main App Shell
          Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 480),
              // Moved Padding and SafeArea inside/around the Scaffold structure
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Container(
                  decoration: AppTheme.appShellDecoration,
                  clipBehavior: Clip.antiAlias,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                    child: Scaffold(
                      backgroundColor: Colors.transparent,
                      resizeToAvoidBottomInset: true, // Crucial for keyboard handling
                      appBar: appBar,
                      body: SafeArea(
                        // Ensure body content stays within safe bounds but Scaffold expands
                        child: child,
                      ),
                      bottomNavigationBar: bottomNavigationBar != null 
                        ? Padding(
                            padding: const EdgeInsets.only(left: 12, right: 12, bottom: 12),
                            child: bottomNavigationBar,
                          )
                        : null,
                    ),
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
      ..shader = LinearGradient(
        begin: const Alignment(-1.0, -0.45),
        end: const Alignment(1.0, 0.45),
        stops: const [0, 0.38, 0.39, 0.4, 0.48, 0.49, 0.5, 0.65, 0.66, 0.67],
        colors: [
          Colors.transparent,
          Colors.transparent,
          const Color(0xD9FFF0D2),
          Colors.transparent,
          Colors.transparent,
          const Color(0xB3FFECD2),
          Colors.transparent,
          Colors.transparent,
          const Color(0x73FFE4BE),
          Colors.transparent,
        ],
      ).createShader(Offset.zero & size);
    
    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

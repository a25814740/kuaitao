import 'package:flutter/material.dart';

class AppPageHeader extends StatelessWidget implements PreferredSizeWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final double height;

  const AppPageHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.height = 118,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    eyebrow,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 3,
                      color: Color(0xB3A94000),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Stack(
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF8F2F00),
                          letterSpacing: -1.0,
                          shadows: [
                            Shadow(
                              offset: Offset(3, 3),
                              color: Color(0xFF8F2F00),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -1.0,
                          shadows: [
                            Shadow(
                              offset: Offset(2, 2),
                              color: Color(0xFF8F2F00),
                            ),
                            Shadow(
                              offset: Offset(-2, 2),
                              color: Color(0xFF8F2F00),
                            ),
                            Shadow(
                              offset: Offset(2, -2),
                              color: Color(0xFF8F2F00),
                            ),
                            Shadow(
                              offset: Offset(-2, -2),
                              color: Color(0xFF8F2F00),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF7A3208),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 12),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}

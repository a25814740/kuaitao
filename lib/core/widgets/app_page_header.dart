import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';

class AppPageHeader extends StatelessWidget implements PreferredSizeWidget {
  final String eyebrow;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final double height;
  final bool showBackButton;
  final VoidCallback? onBack;
  final int subtitleMaxLines;

  const AppPageHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.height = 172,
    this.showBackButton = false,
    this.onBack,
    this.subtitleMaxLines = 2,
  });

  @override
  Size get preferredSize => Size.fromHeight(height);

  @override
  Widget build(BuildContext context) {
    final showSideMeta = trailing != null && !showBackButton;

    return PreferredSize(
      preferredSize: preferredSize,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showBackButton || (trailing != null && !showSideMeta))
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (showBackButton)
                      _HeaderBackButton(
                        onPressed:
                            onBack ?? () => Navigator.of(context).maybePop(),
                      )
                    else
                      const Spacer(),
                    if (showBackButton && trailing != null)
                      const SizedBox(width: 12),
                    if (trailing != null) trailing!,
                  ],
                ),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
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
                              letterSpacing: -1,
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
                              letterSpacing: -1,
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
                        maxLines: subtitleMaxLines,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF7A3208),
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
                if (showSideMeta) ...[
                  const SizedBox(width: 12),
                  trailing!,
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderBackButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _HeaderBackButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xE8FFF4E6),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPressed,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.arrow_back_rounded,
                size: 18,
                color: AppTheme.darkBrown,
              ),
              SizedBox(width: 6),
              Text(
                '返回',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.darkBrown,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

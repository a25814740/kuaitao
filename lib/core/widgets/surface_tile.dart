import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';

class SurfaceTile extends StatelessWidget {

  const SurfaceTile({
    super.key,
    required this.child,
    this.outlineStrong = false,
    this.padding = const EdgeInsets.all(16),
  });
  final Widget child;
  final bool outlineStrong;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: AppTheme.surface2,
        borderRadius: BorderRadius.circular(AppTheme.radiusLg),
        border: Border.all(
          color: outlineStrong ? const Color(0x2EB84F12) : AppTheme.border,
          width: outlineStrong ? 2 : 1,
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x149C3400),
            offset: Offset(0, 12),
            blurRadius: 28,
          ),
        ],
      ),
      child: child,
    );
  }
}

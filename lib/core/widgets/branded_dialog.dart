import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';

class BrandedDialog extends StatelessWidget {

  const BrandedDialog({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.content,
    required this.actions,
    this.icon = Icons.waving_hand_rounded,
  });
  final String eyebrow;
  final String title;
  final Widget content;
  final List<Widget> actions;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.surface2,
          borderRadius: BorderRadius.circular(AppTheme.radiusLg),
          border: Border.all(color: const Color(0x599C3000), width: 3),
          boxShadow: const [
            BoxShadow(
              color: Color(0x477A2300),
              offset: Offset(0, 18),
              blurRadius: 60,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: Color(0xFFFFE5C6),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppTheme.primaryOrange),
            ),
            const SizedBox(height: 16),
            Text(
              eyebrow,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                letterSpacing: 2.4,
                color: Color(0xFFAA4B0A),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: AppTheme.text,
                height: 1.15,
              ),
            ),
            const SizedBox(height: 16),
            content,
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.end,
              children: actions,
            ),
          ],
        ),
      ),
    );
  }
}

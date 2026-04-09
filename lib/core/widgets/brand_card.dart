import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';

class BrandCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final Color? color;
  final Offset? shadowOffset;
  final double? borderRadius;

  const BrandCard({
    super.key,
    required this.child,
    this.padding,
    this.width,
    this.height,
    this.color,
    this.shadowOffset,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? Colors.white,
        borderRadius: BorderRadius.circular(borderRadius ?? 24),
        border: Border.all(color: AppTheme.darkBrown.withOpacity(0.12), width: 2),
        boxShadow: [
          BoxShadow(
            color: AppTheme.orangeDeep.withOpacity(0.1),
            offset: shadowOffset ?? const Offset(6, 6),
            blurRadius: 0,
            spreadRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius ?? 24),
        child: Padding(
          padding: padding ?? const EdgeInsets.all(20),
          child: child,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class BrandLogo extends StatelessWidget {
  final double? width;
  final double? height;
  final BoxFit? fit;

  const BrandLogo({
    super.key,
    this.width,
    this.height,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/branding/runnao_logo.png',
      width: width,
      height: height,
      fit: fit ?? BoxFit.contain,
    );
  }
}

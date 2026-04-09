import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';

class BentoTile extends StatelessWidget {
  final String label;
  final String value;
  final String sub;
  final String type; // 'a', 'b', 'c', 'd'

  const BentoTile({
    super.key,
    required this.label,
    required this.value,
    required this.sub,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.bentoDecoration(type),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min, // shrink to content
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                letterSpacing: 2.64, // 0.24em * 11
                color: Color(0xFF9B460B),
              ),
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: AppTheme.text,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Flexible(
            child: Text(
              sub,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF8A3C10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// SurfaceTile has been moved to its own file: lib/core/widgets/surface_tile.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kuaitao/app/theme/app_theme.dart';

enum AppBottomNavItem {
  home,
  history,
  social,
  leaderboard,
  achievements,
  profile,
}

class AppBottomNavBar extends StatelessWidget {
  final AppBottomNavItem active;

  const AppBottomNavBar({
    super.key,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    const items = <_NavEntry>[
      _NavEntry(
        item: AppBottomNavItem.home,
        icon: Icons.home_rounded,
        label: '首頁',
        route: '/home',
      ),
      _NavEntry(
        item: AppBottomNavItem.history,
        icon: Icons.history_rounded,
        label: '紀錄',
        route: '/history',
      ),
      _NavEntry(
        item: AppBottomNavItem.social,
        icon: Icons.groups_rounded,
        label: '社交',
        route: '/feeds',
      ),
      _NavEntry(
        item: AppBottomNavItem.leaderboard,
        icon: Icons.emoji_events_rounded,
        label: '排行',
        route: '/leaderboard',
      ),
      _NavEntry(
        item: AppBottomNavItem.achievements,
        icon: Icons.local_fire_department_rounded,
        label: '成就',
        route: '/achievements',
      ),
      _NavEntry(
        item: AppBottomNavItem.profile,
        icon: Icons.person_rounded,
        label: '我的',
        route: '/profile',
      ),
    ];

    return Container(
      height: 76,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xE6FFF7EB),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0x2EA33B00), width: 3),
        boxShadow: const [
          BoxShadow(
            color: Color(0x428A2D1A),
            offset: Offset(0, 16),
            blurRadius: 40,
          ),
        ],
      ),
      child: Row(
        children: items
            .map(
              (entry) => Expanded(
                child: _BottomNavButton(
                  entry: entry,
                  active: entry.item == active,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _BottomNavButton extends StatelessWidget {
  final _NavEntry entry;
  final bool active;

  const _BottomNavButton({
    required this.entry,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: active ? null : () => context.go(entry.route),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            decoration: active
                ? BoxDecoration(
                    color: AppTheme.primaryOrange,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x3DB74600),
                        offset: Offset(0, 8),
                        blurRadius: 18,
                      ),
                    ],
                  )
                : null,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  entry.icon,
                  size: 18,
                  color: active ? Colors.white : const Color(0xFF9B4307),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    entry.label,
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      color: active ? Colors.white : const Color(0xFF9B4307),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavEntry {
  final AppBottomNavItem item;
  final IconData icon;
  final String label;
  final String route;

  const _NavEntry({
    required this.item,
    required this.icon,
    required this.label,
    required this.route,
  });
}

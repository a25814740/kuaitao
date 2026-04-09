import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_bottom_nav_bar.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/bento_tile.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/features/home/off_duty_flow.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:kuaitao/shared/models/escape_record.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final recordsAsync = ref.watch(recordNotifierProvider);

    return RunnaoAppShell(
      appBar: AppPageHeader(
        eyebrow: 'MY DASHBOARD',
        title: '我的',
        subtitle: '個人戰報、今日分數與評分規則都收在這裡。設定改由右上角齒輪統一管理。',
        trailing: IconButton(
          onPressed: () => context.push('/settings'),
          icon: const Icon(Icons.settings_rounded, color: AppTheme.text),
        ),
      ),
      child: authState.when(
        data: (user) => recordsAsync.when(
          data: (records) => _buildBody(user, records),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text('紀錄讀取失敗：$error')),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('登入狀態讀取失敗：$error')),
      ),
      bottomNavigationBar:
          const AppBottomNavBar(active: AppBottomNavItem.profile),
    );
  }

  Widget _buildBody(AppUser? user, List<EscapeRecord> records) {
    final now = DateTime.now();
    final todayRecord = findTodayRecord(records, now);
    final monthlyRecords = records.where((record) {
      return record.actualTime.year == now.year &&
          record.actualTime.month == now.month;
    }).toList();
    final monthlyAverage = monthlyRecords.isEmpty
        ? null
        : (monthlyRecords.fold<int>(0, (sum, record) => sum + record.score) /
                monthlyRecords.length)
            .round();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
      children: [
        SurfaceTile(
          child: Row(
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: const Color(0xFFD98D5A),
                child: Text(
                  (user?.displayName?.isNotEmpty == true
                          ? user!.displayName!.characters.first
                          : '陶')
                      .toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user?.displayName ?? '尚未設定名稱',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.text,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      user?.email ?? '',
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF8D4214),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: BentoTile(
                type: 'a',
                label: '今日分數',
                value: todayRecord != null ? '${todayRecord.score} 分' : '--',
                sub: todayRecord != null ? '今日已紀錄' : '尚未出手',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: BentoTile(
                type: 'b',
                label: '逃脫次數',
                value: '${records.length} 次',
                sub: '累積戰績',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: BentoTile(
                type: 'c',
                label: '本月成績',
                value: monthlyAverage != null ? '$monthlyAverage 分' : '--',
                sub: monthlyRecords.isNotEmpty ? '平均分數' : '本月尚無資料',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SurfaceTile(
          outlineStrong: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                '評分規則',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFAA4B0A),
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 10),
              Text(
                '準時或下班後 30 分鐘內：高分區。',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.text,
                ),
              ),
              SizedBox(height: 6),
              Text(
                '提早下班也有基礎分，越早離開越像參加獎。超過 30 分鐘後會改成加班提醒，但仍保留一筆紀錄。',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF8D4214),
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SurfaceTile(
          outlineStrong: true,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                '今日戰報',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFAA4B0A),
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 10),
              if (todayRecord == null)
                const Text(
                  '今天還沒有按下「塊陶啊!!」。首頁現在只保留主流程，等你衝線之後，戰報會自動出現在這裡。',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF8D4214),
                    height: 1.6,
                  ),
                )
              else
                _buildDailyReport(todayRecord),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDailyReport(EscapeRecord record) {
    final target = DateFormat('HH:mm').format(record.targetTime);
    final actual = DateFormat('HH:mm:ss').format(record.actualTime);
    final statusLabel = switch (record.status) {
      'early' => '提早下班',
      'late' => '加班後才逃出來',
      _ => '準時衝線',
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          statusLabel,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w900,
            color: AppTheme.text,
          ),
        ),
        const SizedBox(height: 10),
        _buildReportRow('下班時間', target),
        _buildReportRow('紀錄時間', actual),
        _buildReportRow('本次分數', '${record.score} 分'),
        _buildReportRow('時間差', formatDurationLabel(record.diff.abs())),
      ],
    );
  }

  Widget _buildReportRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 78,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF9B4900),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF8D4214),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

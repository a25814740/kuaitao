import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_bottom_nav_bar.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/bento_tile.dart';
import 'package:kuaitao/core/widgets/branded_dialog.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/features/home/off_duty_flow.dart';
import 'package:kuaitao/shared/models/escape_record.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';

class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordsAsync = ref.watch(recordNotifierProvider);

    return RunnaoAppShell(
      appBar: const AppPageHeader(
        eyebrow: 'ESCAPE TIMELINE',
        title: '紀錄',
        subtitle: '所有陶跑戰績按時間排列，刪掉今天那筆可重新開放按鈕。',
        showBackButton: true,
      ),
      bottomNavigationBar: const AppBottomNavBar(active: AppBottomNavItem.home),
      child: recordsAsync.when(
        data: (records) => _buildBody(context, ref, records),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('讀取紀錄失敗：$error')),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    List<EscapeRecord> records,
  ) {
    if (records.isEmpty) {
      return const Center(
        child: Text(
          '目前還沒有紀錄，先從首頁完成今天的陶跑再回來看。',
          style: TextStyle(fontSize: 15, color: Color(0xFF8D4214)),
        ),
      );
    }

    final averageScore =
        (records.fold<int>(0, (sum, record) => sum + record.score) /
                records.length)
            .round();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      children: [
        Row(
          children: [
            Expanded(
              child: BentoTile(
                type: 'a',
                label: '逃脫次數',
                value: '${records.length} 次',
                sub: '累積紀錄',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: BentoTile(
                type: 'b',
                label: '平均分數',
                value: '$averageScore 分',
                sub: '整體表現',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        ...records.map(
          (record) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _RecordTile(
              record: record,
              isToday: isSameDay(record.actualTime, DateTime.now()),
              onDelete: () => _confirmDelete(context, ref, record),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _confirmDelete(
    BuildContext context,
    WidgetRef ref,
    EscapeRecord record,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => BrandedDialog(
        eyebrow: '刪除紀錄',
        title: '確定要刪掉這筆紀錄嗎？',
        icon: Icons.delete_outline_rounded,
        content: Text(
          isSameDay(record.actualTime, DateTime.now())
              ? '刪掉今天這筆後，首頁的塊陶按鈕會重新開放。'
              : '這會移除這筆歷史紀錄，但不會影響今天的按鈕狀態。',
          style: const TextStyle(
            fontSize: 15,
            color: AppTheme.text2,
            height: 1.6,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('取消'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('刪除'),
          ),
        ],
      ),
    );

    if (confirmed != true) {
      return;
    }

    await ref.read(recordNotifierProvider.notifier).deleteRecord(record.id);
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('紀錄已刪除。')),
    );
  }
}

class _RecordTile extends StatelessWidget {
  final EscapeRecord record;
  final bool isToday;
  final VoidCallback onDelete;

  const _RecordTile({
    required this.record,
    required this.isToday,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final statusLabel = switch (record.status) {
      'early' => '提早下班',
      'late' => '加班後才跑',
      _ => '準時陶跑',
    };

    return SurfaceTile(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      DateFormat('MM/dd HH:mm:ss').format(record.actualTime),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.text,
                      ),
                    ),
                    if (isToday) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF2D6),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: const Text(
                          'TODAY',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF8C3B00),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  statusLabel,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF8D4214),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '時間差 ${formatDurationLabel(record.diff.abs())}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF9B4900),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFAF1),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: const Color(0x33BF5515)),
                ),
                child: Text(
                  '${record.score} 分',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF994004),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline_rounded),
                color: const Color(0xFF9B4307),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

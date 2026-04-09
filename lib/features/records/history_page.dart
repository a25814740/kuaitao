import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/constants/app_strings.dart';
import 'package:kuaitao/core/widgets/bento_tile.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/shared/models/escape_record.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';

class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recordsAsync = ref.watch(recordNotifierProvider);
    
    return RunnaoAppShell(
      appBar: _buildAppBar(context),
      child: recordsAsync.when(
        data: (records) => _buildBody(context, records),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: const Size.fromHeight(115), // BUI Fix: Increase height to fit title/desc
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('ESCAPE TIMELINE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 3, color: Color(0xB3A94000))),
            const SizedBox(height: 4),
            Stack(
              children: [
                Text('逃脫時間線', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: const Color(0xFF8F2F00), letterSpacing: -1.0, shadows: const [Shadow(offset: Offset(3, 3), color: Color(0xFF8F2F00))])),
                Text('逃脫時間線', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1.0, shadows: const [
                  Shadow(offset: Offset(2, 2), color: Color(0xFF8F2F00)),
                  Shadow(offset: Offset(-2, 2), color: Color(0xFF8F2F00)),
                  Shadow(offset: Offset(2, -2), color: Color(0xFF8F2F00)),
                  Shadow(offset: Offset(-2, -2), color: Color(0xFF8F2F00)),
                ])),
              ],
            ),
            const SizedBox(height: 4),
            const Text('每一分每一秒，都是爭取來的自由。', style: TextStyle(fontSize: 12, color: Color(0xFF7A3208), height: 1.5)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, List<EscapeRecord> records) {
    if (records.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(color: const Color(0xFFFFFAF1), shape: BoxShape.circle, border: Border.all(color: const Color(0x33BF5515), width: 3)),
              child: const Icon(Icons.history_toggle_off_rounded, size: 64, color: Color(0xFFD98D5A)),
            ),
            const SizedBox(height: 24),
            const Text('尚無逃脫戰績', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF8D4214))),
            const SizedBox(height: 8),
            const Text('快去按下「塊陶啊」開啟你的第一筆紀錄！', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, color: Color(0xFF9E5C32))),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
      children: [
        // HISTORICAL STATS — B13: calculate average from real records
        Row(
          children: [
            Expanded(child: BentoTile(type: 'a', label: '總逃脫次數', value: '${records.length} 次', sub: '持續奔跑中')),
            const SizedBox(width: 12),
            Expanded(child: BentoTile(
              type: 'b',
              label: '平均得分',
              value: records.isNotEmpty
                  ? '${(records.fold(0, (sum, r) => sum + r.score) ~/ records.length)} 分'
                  : '--',
              sub: '總高利',
            )),
          ],
        ),
        const SizedBox(height: 24),
        
        const Text('ALL RECORDS', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFAA4B0A), letterSpacing: 2)),
        const SizedBox(height: 12),
        ...records.map((record) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _buildRecordTile(record),
        )),
      ],
    );
  }

  Widget _buildRecordTile(EscapeRecord record) {
    final dateFormat = DateFormat('MM/dd · HH:mm:ss');
    String statusDesc = '準時下班 · 滿分區間';
    
    if (record.status == 'early') {
      statusDesc = '提早下班 · 差一點滿分';
    } else if (record.status == 'late') {
      statusDesc = '遲到下班 · 加班戰士';
    }

    return SurfaceTile(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(dateFormat.format(record.actualTime), style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF5F1D00), fontSize: 16)),
            const SizedBox(height: 4),
            Text(statusDesc, style: const TextStyle(fontSize: 13, color: Color(0xFF8D4214))),
          ]),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: const Color(0xFFFFFAF1), borderRadius: BorderRadius.circular(999), border: Border.all(color: const Color(0x33BF5515))),
            child: Text('${record.score}分', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: Color(0xFF994004))),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: const Color(0xE6FFF7EB),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0x2EA33B00), width: 3),
        boxShadow: const [BoxShadow(color: Color(0x428A2D1A), offset: Offset(0, 16), blurRadius: 40)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavBtn('✨', '首頁', false, () => context.go('/home')),
          _buildNavBtn('🕒', '紀錄', true, () {}),
          _buildNavBtn('👥', '社交', false, () => context.go('/feeds')),
          _buildNavBtn('🏆', '排行', false, () => context.go('/leaderboard')),
          _buildNavBtn('🔥', '成就', false, () => context.go('/achievements')),
          _buildNavBtn('🙂', '我的', false, () => context.go('/profile')),
        ],
      ),
    );
  }

  Widget _buildNavBtn(String icon, String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5), // BUI Fix: Reduce vertical padding
        decoration: active ? BoxDecoration(color: const Color(0xFFFF7F1F), borderRadius: BorderRadius.circular(20), boxShadow: const [BoxShadow(color: Color(0x3DB74600), offset: Offset(0, 8), blurRadius: 18)]) : null,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(icon, style: const TextStyle(fontSize: 16)),
            Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: active ? Colors.white : const Color(0xFF9B4307))),
          ],
        ),
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gal/gal.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_bottom_nav_bar.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/branded_dialog.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/runnao_mascot.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';
import 'package:kuaitao/features/home/off_duty_flow.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:kuaitao/shared/models/escape_record.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';
import 'package:screenshot/screenshot.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final recordsAsync = ref.watch(recordNotifierProvider);
    final targetTime = ref.watch(targetTimeNotifierProvider);

    return RunnaoAppShell(
      appBar: AppPageHeader(
        eyebrow: 'RUNNAO MODE',
        title: '塊陶啊！',
        subtitle: '倒計時、結算、好友戰況，全部都在這裡。',
        trailing: _ClockPill(targetTime: targetTime),
      ),
      bottomNavigationBar: const AppBottomNavBar(active: AppBottomNavItem.home),
      child: authState.when(
        data: (user) => recordsAsync.when(
          data: (records) => _buildBody(user, records, targetTime),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text('載入紀錄失敗：$error')),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('讀取帳號狀態失敗：$error')),
      ),
    );
  }

  Widget _buildBody(
    AppUser? user,
    List<EscapeRecord> records,
    DateTime targetTime,
  ) {
    final now = DateTime.now();
    final todayRecord = findTodayRecord(records, now);
    final isDoneToday = todayRecord != null;
    final remaining = targetTime.difference(now);
    final waiting = remaining.inSeconds > 0;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
      children: [
        _buildTodayStatusTile(
          todayRecord: todayRecord,
          waiting: waiting,
          remaining: remaining,
        ),
        const SizedBox(height: 16),
        _buildMascotSummaryTile(
          todayRecord: todayRecord,
          waiting: waiting,
          remaining: remaining,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            const Expanded(child: _LiveClockTile()),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTimeTile(
                '預計下班',
                DateFormat('HH:mm').format(targetTime),
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        _buildOffDutyButton(
          enabled: !isDoneToday,
          onTap: () => _handleOffDuty(
            user: user,
            records: records,
            targetTime: targetTime,
          ),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => context.push('/history'),
          icon: const Icon(Icons.history_rounded),
          label: const Text('打開紀錄'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(54),
            side: const BorderSide(color: Color(0x33BF5515), width: 1.5),
            backgroundColor: const Color(0xFFFFFAF1),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTodayStatusTile({
    required EscapeRecord? todayRecord,
    required bool waiting,
    required Duration remaining,
  }) {
    final title = switch ((todayRecord != null, waiting)) {
      (true, _) => '今天陶跑成功',
      (false, true) => '今天還沒下班',
      (false, false) => '已進入加班時段',
    };

    final body = switch ((todayRecord != null, waiting)) {
      (true, _) => '今天的戰績已鎖定，除非你去紀錄頁刪掉今天那筆，不然今天不能再按一次。',
      (false, true) =>
        '距離下班還有 ${formatDurationLabel(remaining)}，時間到再按，或直接選擇早退。',
      (false, false) =>
        '你已經超過下班時間 ${formatDurationLabel(remaining.abs())}，現在按下去就會直接結算。',
    };

    return SurfaceTile(
      outlineStrong: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF2D6),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w900,
                color: Color(0xFF8C3B00),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
              height: 1.08,
              color: AppTheme.darkBrown,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            body,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF6D2905),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMascotSummaryTile({
    required EscapeRecord? todayRecord,
    required bool waiting,
    required Duration remaining,
  }) {
    final title = todayRecord != null
        ? '${todayRecord.score} 分'
        : waiting
            ? formatDurationLabel(remaining)
            : formatDurationLabel(remaining.abs());

    final subtitle = todayRecord != null
        ? '今日分數已定案'
        : waiting
            ? '距離下班的倒數'
            : '目前累積加班時間';

    final description = todayRecord != null
        ? '今天這次陶跑已鎖定，分數已記錄在我的頁面。'
        : waiting
            ? '把握好下班時間，準時按下按鈕分數最高。'
            : '超過下班時間後，每隔 30 分鐘分數會下降一個等級。';

    return SurfaceTile(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF7EB),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0x389B3200), width: 3),
            ),
            alignment: Alignment.center,
            child: const RunnaoMascot(size: 84),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.text,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.8,
                    color: Color(0xFF9B4900),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF8D4214),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimeTile(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8EE),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0x1FBF5515), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFFA0480D),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: AppTheme.text,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOffDutyButton({
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 180),
        opacity: enabled ? 1 : 0.55,
        child: Container(
          height: 80,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFFFF9F0),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0x598F2F00), width: 3),
            boxShadow: const [
              BoxShadow(
                color: Color(0xFFBA4B10),
                offset: Offset(0, 10),
                blurRadius: 0,
              ),
              BoxShadow(
                color: Color(0x47912D00),
                offset: Offset(0, 18),
                blurRadius: 40,
              ),
            ],
          ),
          child: Center(
            child: Text(
              enabled ? '塊陶啊！！' : '今天已鎖定',
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: Color(0xFF6E2400),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleOffDuty({
    required AppUser? user,
    required List<EscapeRecord> records,
    required DateTime targetTime,
  }) async {
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('請先登入，再開始今天的陶跑。')),
      );
      return;
    }

    final existingRecord = findTodayRecord(records, DateTime.now());
    if (existingRecord != null) {
      await _showInfoDialog(buildAlreadyDoneResult(existingRecord));
      return;
    }

    final actualTime = DateTime.now();
    if (actualTime.isBefore(targetTime)) {
      final leaveEarly =
          await _showPendingDialog(buildPendingResult(actualTime, targetTime));
      if (leaveEarly != true) {
        return;
      }

      final result = buildCompletedResult(
        now: actualTime,
        targetTime: targetTime,
        forceEarlyLeave: true,
      );
      await _saveRecord(user, actualTime, targetTime, result);
      if (!mounted) {
        return;
      }
      await _showResultDialog(user, result, actualTime, targetTime);
      return;
    }

    final result = buildCompletedResult(
      now: actualTime,
      targetTime: targetTime,
      forceEarlyLeave: false,
    );
    await _saveRecord(user, actualTime, targetTime, result);
    if (!mounted) {
      return;
    }
    await _showResultDialog(user, result, actualTime, targetTime);
  }

  Future<void> _saveRecord(
    AppUser user,
    DateTime actualTime,
    DateTime targetTime,
    OffDutyResult result,
  ) async {
    final record = EscapeRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: user.id,
      actualTime: actualTime,
      targetTime: targetTime,
      diff: actualTime.difference(targetTime),
      status: result.status,
      score: result.score ?? 0,
      note: result.lines.join(' / '),
    );

    await ref.read(recordNotifierProvider.notifier).addRecord(record);
  }

  Future<bool?> _showPendingDialog(OffDutyResult result) {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => BrandedDialog(
        eyebrow: result.eyebrow,
        title: result.lines.first,
        icon: Icons.schedule_rounded,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: result.lines
              .skip(1)
              .map(
                (line) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    line,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.text2,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('乖乖上班'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('早退'),
          ),
        ],
      ),
    );
  }

  Future<void> _showInfoDialog(OffDutyResult result) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => BrandedDialog(
        eyebrow: result.eyebrow,
        title: result.lines.first,
        icon: Icons.event_available_rounded,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: result.lines
              .skip(1)
              .map(
                (line) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    line,
                    style: const TextStyle(
                      fontSize: 15,
                      color: AppTheme.text2,
                      height: 1.5,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('知道了'),
          ),
        ],
      ),
    );
  }

  Future<void> _showResultDialog(
    AppUser user,
    OffDutyResult result,
    DateTime actualTime,
    DateTime targetTime,
  ) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => BrandedDialog(
        eyebrow: result.eyebrow,
        title: result.lines.first,
        icon: result.type == OffDutyDialogType.overtime
            ? Icons.local_fire_department_rounded
            : Icons.celebration_rounded,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: result.lines
              .skip(1)
              .map(
                (line) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    line,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.text2,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        actions: [
          if (result.allowShare)
            OutlinedButton.icon(
              onPressed: () =>
                  _saveShareCard(user, result, actualTime, targetTime),
              icon: const Icon(Icons.photo_library_outlined),
              label: const Text('截圖分享'),
            ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('收下戰績'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveShareCard(
    AppUser user,
    OffDutyResult result,
    DateTime actualTime,
    DateTime targetTime,
  ) async {
    try {
      final hasAccess = await Gal.hasAccess();
      if (!hasAccess) {
        final granted = await Gal.requestAccess();
        if (!granted) {
          throw Exception('沒有取得相簿權限');
        }
      }

      if (!mounted) {
        return;
      }
      final bytes = await ScreenshotController().captureFromWidget(
        OffDutyShareCard(
          displayName: user.displayName ?? user.email,
          result: result,
          actualTime: actualTime,
          targetTime: targetTime,
        ),
        context: context,
        pixelRatio: 3,
        delay: const Duration(milliseconds: 40),
      );

      await Gal.putImageBytes(
        bytes,
        album: 'KuaiTao',
        name: 'kuaitao_${DateTime.now().millisecondsSinceEpoch}',
      );

      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('截圖已存到本地相簿。')),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('存圖失敗：$error')),
      );
    }
  }
}

// ── Isolated clock widgets ──────────────────────────────────────────────────
// These own their own Timer so only the clock cells rebuild every second,
// not the entire HomePage widget tree.

class _ClockPill extends StatefulWidget {
  const _ClockPill({required this.targetTime});
  final DateTime targetTime;

  @override
  State<_ClockPill> createState() => _ClockPillState();
}

class _ClockPillState extends State<_ClockPill> {
  late Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget _pill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEBD2),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0x33B44D16)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: Color(0xFF8C3906),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _pill(DateFormat('M 月 d 日').format(_now)),
        const SizedBox(height: 8),
        _pill('下班目標 ${DateFormat('HH:mm').format(widget.targetTime)}'),
      ],
    );
  }
}

class _LiveClockTile extends StatefulWidget {
  const _LiveClockTile();

  @override
  State<_LiveClockTile> createState() => _LiveClockTileState();
}

class _LiveClockTileState extends State<_LiveClockTile> {
  late Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8EE),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0x1FBF5515), width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '現在時間',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Color(0xFFA0480D),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            DateFormat('HH:mm:ss').format(_now),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
              color: Color(0xFF3B1A00),
            ),
          ),
        ],
      ),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gal/gal.dart';
import 'package:intl/intl.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/constants/app_strings.dart';
import 'package:kuaitao/core/widgets/app_bottom_nav_bar.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/branded_dialog.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/runnao_mascot.dart';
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
  late final Timer _timer;
  DateTime _now = DateTime.now();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) {
        setState(() => _now = DateTime.now());
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final recordsAsync = ref.watch(recordNotifierProvider);
    final targetTime = ref.watch(targetTimeNotifierProvider);

    return RunnaoAppShell(
      appBar: AppPageHeader(
        eyebrow: 'RUNNAO MODE',
        title: AppStrings.appName,
        subtitle: '首頁只保留塊陶主流程，先判斷有沒有下班，再決定今天是倒數、早退，還是正式衝線。',
        trailing: _buildClockPill(targetTime),
      ),
      child: authState.when(
        data: (user) => recordsAsync.when(
          data: (records) => _buildBody(user, records, targetTime),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => Center(child: Text('紀錄讀取失敗：$error')),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(child: Text('登入狀態讀取失敗：$error')),
      ),
      bottomNavigationBar: const AppBottomNavBar(active: AppBottomNavItem.home),
    );
  }

  Widget _buildClockPill(DateTime targetTime) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _buildMetaPill(DateFormat('M 月 d 日').format(_now)),
        const SizedBox(height: 8),
        _buildMetaPill('下班 ${DateFormat('HH:mm').format(targetTime)}'),
      ],
    );
  }

  Widget _buildMetaPill(String text) {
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

  Widget _buildBody(
    AppUser? user,
    List<EscapeRecord> records,
    DateTime targetTime,
  ) {
    final todayRecord = findTodayRecord(records, _now);
    final isDoneToday = todayRecord != null;
    final remaining = targetTime.difference(_now);
    final waiting = remaining.inSeconds > 0;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
      children: [
        Container(
          decoration: AppTheme.heroDecoration,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildStatusChip(
                          isDoneToday
                              ? '今天已塊陶'
                              : waiting
                                  ? '還沒下班'
                                  : '可以衝線了',
                        ),
                        const SizedBox(height: 16),
                        Text(
                          isDoneToday
                              ? '今天的戰績已鎖定'
                              : waiting
                                  ? '距離下班還有 ${formatDurationLabel(remaining)}'
                                  : '已超過下班時間 ${formatDurationLabel(remaining.abs())}',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            height: 1.08,
                            color: AppTheme.darkBrown,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          isDoneToday
                              ? '想重按一次，先到紀錄頁刪除今天的紀錄。戰報與評分規則都搬到「我的」。'
                              : '按鈕會先判斷下班了沒。還沒下班就顯示倒數與早退選項；超過 30 分鐘後改成加班提醒。',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6D2905),
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 148,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7EB),
                      borderRadius: BorderRadius.circular(30),
                      border:
                          Border.all(color: const Color(0x389B3200), width: 3),
                    ),
                    child: Column(
                      children: [
                        const RunnaoMascot(size: 88),
                        const SizedBox(height: 12),
                        Text(
                          isDoneToday
                              ? '${todayRecord.score} 分'
                              : formatDurationLabel(remaining.abs()),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.text,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          isDoneToday ? 'TODAY SCORE' : 'COUNTDOWN',
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2.2,
                            color: Color(0xFF9B4900),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: _buildTimeTile(
                      AppStrings.currentTime,
                      DateFormat('HH:mm:ss').format(_now),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildTimeTile(
                      AppStrings.offDutyTime,
                      DateFormat('HH:mm').format(targetTime),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _buildOffDutyButton(
                enabled: !isDoneToday,
                onTap: () => _handleOffDuty(
                    user: user, records: records, targetTime: targetTime),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatusChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2D6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w900,
          color: Color(0xFF8C3B00),
        ),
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
          height: 84,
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
              enabled ? AppStrings.offDutyAction : '今天已塊陶',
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
        const SnackBar(content: Text('請先登入再開始記錄。')),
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
            child: const Text('繼續上班'),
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
          OutlinedButton.icon(
            onPressed: () =>
                _saveShareCard(user, result, actualTime, targetTime),
            icon: const Icon(Icons.photo_library_outlined),
            label: const Text('截圖分享'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('收下戰報'),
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
        SnackBar(content: Text('截圖儲存失敗：$error')),
      );
    }
  }
}

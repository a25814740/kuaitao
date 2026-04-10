import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/shared/models/escape_record.dart';

enum OffDutyDialogType {
  waiting,
  earlyLeave,
  success,
  overtime,
  alreadyDone,
}

class OffDutyResult {

  const OffDutyResult({
    required this.type,
    required this.eyebrow,
    required this.lines,
    required this.duration,
    required this.score,
    required this.allowShare,
    required this.status,
  });
  final OffDutyDialogType type;
  final String eyebrow;
  final List<String> lines;
  final Duration duration;
  final int? score;
  final bool allowShare;
  final String status;
}

bool isSameDay(DateTime left, DateTime right) {
  return left.year == right.year &&
      left.month == right.month &&
      left.day == right.day;
}

EscapeRecord? findTodayRecord(Iterable<EscapeRecord> records, DateTime now) {
  for (final record in records) {
    if (isSameDay(record.actualTime, now)) {
      return record;
    }
  }
  return null;
}

String formatDurationLabel(Duration duration) {
  final safe = duration.isNegative ? duration.abs() : duration;
  final hours = safe.inHours;
  final minutes = safe.inMinutes.remainder(60);
  final seconds = safe.inSeconds.remainder(60);
  return '${hours}h ${minutes}m ${seconds}s';
}

int calculateOffDutyScore(Duration diff) {
  if (diff.isNegative) {
    final earlyMinutes = diff.abs().inMinutes;
    return (70 - earlyMinutes).clamp(20, 70);
  }

  final overtimeMinutes = diff.inMinutes;
  if (overtimeMinutes < 30) {
    return (100 - overtimeMinutes * 2).clamp(60, 100);
  }
  if (overtimeMinutes < 60) {
    return 45;
  }
  if (overtimeMinutes < 120) {
    return 35;
  }
  if (overtimeMinutes < 180) {
    return 25;
  }
  return 20;
}

OffDutyResult buildPendingResult(DateTime now, DateTime targetTime) {
  final remaining = targetTime.difference(now);
  return OffDutyResult(
    type: OffDutyDialogType.waiting,
    eyebrow: '還沒下班',
    lines: [
      '乖乖上班',
      '距離下班還有',
      formatDurationLabel(remaining),
    ],
    duration: remaining,
    score: null,
    allowShare: false,
    status: 'pending',
  );
}

OffDutyResult buildCompletedResult({
  required DateTime now,
  required DateTime targetTime,
  required bool forceEarlyLeave,
}) {
  final diff = now.difference(targetTime);
  final score = calculateOffDutyScore(diff);

  if (forceEarlyLeave && diff.isNegative) {
    return OffDutyResult(
      type: OffDutyDialogType.earlyLeave,
      eyebrow: '提早收工',
      lines: [
        '你已提早 ${formatDurationLabel(diff)} 下班',
        '獲得了 $score 分',
      ],
      duration: diff.abs(),
      score: score,
      allowShare: true,
      status: 'early',
    );
  }

  if (diff.inMinutes >= 30) {
    return OffDutyResult(
      type: OffDutyDialogType.overtime,
      eyebrow: '加班提醒',
      lines: [
        '辛苦了!',
        '你已加班 ${formatDurationLabel(diff)}!',
        '塊陶吧!',
      ],
      duration: diff,
      score: score,
      allowShare: true,
      status: 'late',
    );
  }

  return OffDutyResult(
    type: OffDutyDialogType.success,
    eyebrow: '衝線成功',
    lines: [
      '恭喜!',
      '陶離成功!',
      '你用了 ${formatDurationLabel(diff)} 陶離',
      '獲得了 $score 分',
    ],
    duration: diff,
    score: score,
    allowShare: true,
    status: diff.isNegative ? 'early' : 'on-time',
  );
}

OffDutyResult buildAlreadyDoneResult(EscapeRecord record) {
  return OffDutyResult(
    type: OffDutyDialogType.alreadyDone,
    eyebrow: '今天已紀錄',
    lines: [
      '今天已經塊陶過了',
      '若要重按，先到紀錄頁刪除今天的紀錄。',
    ],
    duration: record.diff.abs(),
    score: record.score,
    allowShare: false,
    status: record.status,
  );
}

class OffDutyShareCard extends StatelessWidget {

  const OffDutyShareCard({
    super.key,
    required this.displayName,
    required this.result,
    required this.actualTime,
    required this.targetTime,
  });
  final String displayName;
  final OffDutyResult result;
  final DateTime actualTime;
  final DateTime targetTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppTheme.bg1, AppTheme.bg2, AppTheme.bg3],
        ),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.surface.withValues(alpha: 0.96),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0x599C3000), width: 3),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '塊陶啊!!',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                letterSpacing: 3,
                color: Color(0xFFAA4B0A),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              displayName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: AppTheme.text,
              ),
            ),
            const SizedBox(height: 12),
            ...result.lines.map(
              (line) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text(
                  line,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    color: AppTheme.text,
                    height: 1.2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surface4,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: AppTheme.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '下班時間 ${TimeOfDay.fromDateTime(targetTime).format(context)}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF8D4214),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '紀錄時間 ${TimeOfDay.fromDateTime(actualTime).format(context)}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF8D4214),
                    ),
                  ),
                  if (result.score != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      '本次分數 ${result.score} 分',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF8D4214),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

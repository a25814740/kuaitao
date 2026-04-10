import 'package:flutter_test/flutter_test.dart';
import 'package:kuaitao/features/home/off_duty_flow.dart';

void main() {
  // ── calculateOffDutyScore ──────────────────────────────────────────────────
  group('calculateOffDutyScore', () {
    test('準時或微加班（0~29分鐘）分數在 60~100', () {
      expect(calculateOffDutyScore(Duration.zero), 100);
      expect(calculateOffDutyScore(const Duration(minutes: 1)), 98);
      expect(calculateOffDutyScore(const Duration(minutes: 15)), 70);
      expect(calculateOffDutyScore(const Duration(minutes: 29)), 60);
    });

    test('加班 30~59 分鐘固定 45 分', () {
      expect(calculateOffDutyScore(const Duration(minutes: 30)), 45);
      expect(calculateOffDutyScore(const Duration(minutes: 59)), 45);
    });

    test('加班 60~119 分鐘固定 35 分', () {
      expect(calculateOffDutyScore(const Duration(minutes: 60)), 35);
      expect(calculateOffDutyScore(const Duration(minutes: 119)), 35);
    });

    test('加班 120~179 分鐘固定 25 分', () {
      expect(calculateOffDutyScore(const Duration(minutes: 120)), 25);
    });

    test('加班 180 分鐘以上固定 20 分', () {
      expect(calculateOffDutyScore(const Duration(hours: 3)), 20);
      expect(calculateOffDutyScore(const Duration(hours: 5)), 20);
    });

    test('提早下班分數在 20~70 之間', () {
      // 負值代表提早
      final score5 = calculateOffDutyScore(const Duration(minutes: -5));
      final score50 = calculateOffDutyScore(const Duration(minutes: -50));
      expect(score5, inInclusiveRange(20, 70));
      expect(score50, 20); // clamped at min
    });
  });

  // ── isSameDay ─────────────────────────────────────────────────────────────
  group('isSameDay', () {
    test('同一天回傳 true', () {
      final a = DateTime(2026, 4, 9, 8, 0);
      final b = DateTime(2026, 4, 9, 23, 59);
      expect(isSameDay(a, b), isTrue);
    });

    test('不同天回傳 false', () {
      final a = DateTime(2026, 4, 9);
      final b = DateTime(2026, 4, 10);
      expect(isSameDay(a, b), isFalse);
    });
  });

  // ── formatDurationLabel ───────────────────────────────────────────────────
  group('formatDurationLabel', () {
    test('格式化 0 秒', () {
      expect(formatDurationLabel(Duration.zero), '0h 0m 0s');
    });

    test('格式化 1 小時 5 分 3 秒', () {
      expect(
        formatDurationLabel(const Duration(hours: 1, minutes: 5, seconds: 3)),
        '1h 5m 3s',
      );
    });

    test('負值也能格式化（絕對值處理）', () {
      expect(
        formatDurationLabel(const Duration(minutes: -30)),
        '0h 30m 0s',
      );
    });
  });

  // ── buildCompletedResult ──────────────────────────────────────────────────
  group('buildCompletedResult', () {
    final target = DateTime(2026, 4, 10, 18, 0);

    test('準時（差 10 分鐘）→ type == success，有分數', () {
      final now = DateTime(2026, 4, 10, 18, 10);
      final result = buildCompletedResult(
        now: now,
        targetTime: target,
        forceEarlyLeave: false,
      );
      expect(result.type, OffDutyDialogType.success);
      expect(result.score, isNotNull);
      expect(result.allowShare, isTrue);
    });

    test('加班 45 分鐘 → type == overtime', () {
      final now = DateTime(2026, 4, 10, 18, 45);
      final result = buildCompletedResult(
        now: now,
        targetTime: target,
        forceEarlyLeave: false,
      );
      expect(result.type, OffDutyDialogType.overtime);
      expect(result.score, 45);
    });

    test('早退 → type == earlyLeave，status == early', () {
      final now = DateTime(2026, 4, 10, 17, 30);
      final result = buildCompletedResult(
        now: now,
        targetTime: target,
        forceEarlyLeave: true,
      );
      expect(result.type, OffDutyDialogType.earlyLeave);
      expect(result.status, 'early');
    });
  });
}

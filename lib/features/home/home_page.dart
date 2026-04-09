import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/constants/app_strings.dart';
import 'package:kuaitao/core/widgets/bento_tile.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/runnao_mascot.dart';
import 'package:kuaitao/shared/models/escape_record.dart';
import 'package:kuaitao/shared/models/app_user.dart';
import 'package:kuaitao/shared/providers/auth_providers.dart';
import 'package:kuaitao/shared/providers/record_providers.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late Timer _timer;
  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _startTimer();
  }

  void _startTimer() {
    // 60fps update (16ms) to match HTML reference smooth countdown
    _timer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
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

  String _formatClock(DateTime date, bool precise) {
    if (precise) {
      // Use explicit format avoiding fragile substring slicing
      final hms = DateFormat('HH:mm:ss').format(date);
      final ms = (date.millisecond ~/ 10).toString().padLeft(2, '0');
      return '$hms.$ms';
    }
    return DateFormat('HH:mm:ss').format(date);
  }

  String _formatCountdown(Duration duration, bool precise) {
    if (duration.isNegative) return "00:00:00";
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String threeDigits(int n) => n.toString().padLeft(3, "0");

    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    final millis = threeDigits(duration.inMilliseconds.remainder(1000));

    if (precise) {
      return "$hours:$minutes:$seconds.$millis";
    }
    return "$hours:$minutes:$seconds";
  }

  Future<void> _handleOffDuty() async {
    final authUser = ref.read(authStateProvider).value;
    if (authUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('請先登入才能記錄逃脫'), backgroundColor: Colors.red),
      );
      return;
    }

    final targetTime = ref.read(targetTimeNotifierProvider);
    final actualTime = DateTime.now();
    final diff = actualTime.difference(targetTime);
    final diffInSeconds = diff.inSeconds;

    String status;
    if (diffInSeconds < -300) {
      status = 'early';
    } else if (diffInSeconds > 300) {
      status = 'late';
    } else {
      status = 'on-time';
    }

    int score = 0;
    if (status == 'on-time') {
      score = (100 - (diffInSeconds.abs() ~/ 10)).clamp(0, 100);
    } else if (status == 'early') {
      score = 60;
    } else {
      score = (100 - (diffInSeconds / 60)).clamp(0, 50).toInt();
    }

    final record = EscapeRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      userId: authUser.id,
      actualTime: actualTime,
      targetTime: targetTime,
      diff: diff,
      status: status,
      score: score,
    );

    try {
      await ref.read(recordNotifierProvider.notifier).addRecord(record);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('🎉 成功記錄逃脫！得分: $score'),
            backgroundColor: const Color(0xFFFF7A1A),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('記錄失敗，請稍後再試: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final targetTime = ref.watch(targetTimeNotifierProvider);
    final diff = _now.difference(targetTime);
    final absDiff = diff.abs();
    final isLate = diff.inMilliseconds > 0;
    final isOnTime = absDiff.inMilliseconds <= 10000;
    final isEarly = diff.inMilliseconds < -10000;
    final withinLastMinute = diff.inMilliseconds < 0 && absDiff.inMilliseconds <= 60000;

    return RunnaoAppShell(
      appBar: _buildAppBar(),
      child: authState.when(
        data: (user) => _buildBody(user, targetTime, diff, absDiff, isLate, isOnTime, isEarly, withinLastMinute),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return PreferredSize(
      preferredSize: const Size.fromHeight(100),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('RUNNAO MODE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 3, color: Color(0xB3A94000))),
                const SizedBox(height: 4),
                Stack(
                  children: [
                    Text('塊陶啊!!', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: const Color(0xFF8F2F00), letterSpacing: -1.5, shadows: const [Shadow(offset: Offset(4, 4), color: Color(0xFF8F2F00))])),
                    Text('塊陶啊!!', style: TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1.5, shadows: const [
                      Shadow(offset: Offset(2, 2), color: Color(0xFF8F2F00)),
                      Shadow(offset: Offset(-2, 2), color: Color(0xFF8F2F00)),
                      Shadow(offset: Offset(2, -2), color: Color(0xFF8F2F00)),
                      Shadow(offset: Offset(-2, -2), color: Color(0xFF8F2F00)),
                    ])),
                  ],
                ),
                const SizedBox(height: 4),
                const SizedBox(
                  width: 200,
                  child: Text('一打開就有「衝出去」的速度感。', style: TextStyle(fontSize: 12, color: Color(0xFF7A3208), height: 1.5)),
                ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildMetaPill('Asia/Taipei'),
                const SizedBox(height: 8),
                _buildMetaPill(DateFormat('M月d日 EEE', 'zh_Hant').format(_now)),
              ],
            ),
          ],
        ),
      ),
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
      child: Text(text, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xFF8C3906))),
    );
  }

  Widget _buildBody(AppUser? user, DateTime targetTime, Duration diff, Duration absDiff, bool isLate, bool isOnTime, bool isEarly, bool withinLastMinute) {
    String statusStr = '準備逃離';
    String heroTitle = '還沒到下班時間';
    String heroDesc = '提早可以有分，但榮譽屬於準時衝線的人。';
    String heroNum = _formatCountdown(absDiff, false);
    String heroLabel = 'COUNTDOWN';
    String heroSub = '距離下班';
    String progressLabel = '滿分區即將開啟';
    String progressValue = 'WAITING';
    double progress = withinLastMinute 
        ? ((60000 - absDiff.inMilliseconds) / 60000).clamp(0.0, 1.0)
        : (absDiff.inMilliseconds > 120000 ? 0.0 : (120000 - absDiff.inMilliseconds) / 120000).clamp(0.0, 1.0);

    if (isOnTime) {
      statusStr = '滿分衝線';
      heroTitle = '就是現在，衝啊';
      heroDesc = '準時下班不是普通打卡，而是最帥的一次逃脫。';
      heroNum = '100';
      heroLabel = 'PTS';
      heroSub = '準時下班';
      progressLabel = '滿分區間 ±10 秒';
      progressValue = 'GO NOW';
      progress = 1.0;
    } else if (withinLastMinute) {
      statusStr = '最後衝刺';
      heroTitle = '最後 1 分鐘';
      heroDesc = '進入高精度模式。現在是最緊張的時刻。';
      heroNum = _formatCountdown(absDiff, true);
      heroLabel = 'PRECISION';
      heroSub = '距離滿分時機';
      progressValue = 'LOCK IN';
    } else if (isLate) {
      statusStr = '加班逃生中';
      heroTitle = '晚了，也要記錄';
      heroDesc = '今天晚了，但這一刻仍然值得被留下。';
      heroNum = _formatCountdown(diff, false);
      heroLabel = 'OVERTIME';
      heroSub = '已超時';
      progressLabel = '分數隨超時下降';
      progressValue = 'DROP RATE';
      progress = 1.0;
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
      children: [
        // HERO CARD
        Container(
          decoration: AppTheme.heroDecoration,
          child: Stack(
            children: [
              // Hero Background Effects (Approximated)
              Positioned.fill(child: Opacity(opacity: 0.1, child: Container(decoration: const BoxDecoration(gradient: RadialGradient(center: Alignment(-0.8, -0.6), radius: 0.5, colors: [Colors.white, Colors.transparent]))))),
              
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildStatusChip(statusStr),
                              const SizedBox(height: 16),
                              Text(heroTitle, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, height: 1.02, letterSpacing: -1.2, color: Color(0xFF4F1700))),
                              const SizedBox(height: 12),
                              Text(heroDesc, style: const TextStyle(fontSize: 14, color: Color(0xFF6D2905), height: 1.6)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        _buildHeroMascot(heroNum, heroLabel, heroSub),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(child: _buildTimeTile('🕒 現在時間', _formatClock(_now, withinLastMinute))),
                        const SizedBox(width: 12),
                        Expanded(child: _buildTimeTile('⏱ 下班時間', DateFormat('HH:mm').format(targetTime))),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildProgressCard(progressLabel, progressValue, progress),
                    const SizedBox(height: 20),
                    _buildOffDutyButton(),
                    const SizedBox(height: 12),
                    const Text('最後 10 秒會進入滿分時機，準備好就衝。', textAlign: TextAlign.center, style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF7B3108))),
                  ],
                ),
              ),
            ],
          ),
        ),
        
        const SizedBox(height: 16),
        // BENTO GRID — connected to real record data
        Consumer(builder: (context, ref, _) {
          final recordsAsync = ref.watch(recordNotifierProvider);
          return recordsAsync.when(
            data: (records) {
              final todayRecords = records.where((r) {
                final now = DateTime.now();
                return r.actualTime.year == now.year &&
                    r.actualTime.month == now.month &&
                    r.actualTime.day == now.day;
              }).toList();
              final todayBest = todayRecords.isNotEmpty
                  ? todayRecords.map((r) => r.score).reduce((a, b) => a > b ? a : b)
                  : null;
              return Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildFlexibleBento('a', '今日分數', todayBest != null ? '$todayBest 分' : '尚無', '準時最高'),
                  _buildFlexibleBento('b', '逃脫次數', '${records.length} 次', '持續累積'),
                  _buildFlexibleBento('c', '本月', '${records.where((r) => r.actualTime.month == DateTime.now().month).length} 次', '月度成績'),
                ],
              );
            },
            loading: () => Wrap(
              spacing: 12, runSpacing: 12,
              children: [
                _buildFlexibleBento('a', '今日分數', '---', '載入中'),
                _buildFlexibleBento('b', '逃脫次數', '---', '載入中'),
                _buildFlexibleBento('c', '本月', '---', '載入中'),
              ],
            ),
            error: (_, __) => Wrap(
              spacing: 12, runSpacing: 12,
              children: [
                _buildFlexibleBento('a', '今日分數', '--', '請重新整理'),
                _buildFlexibleBento('b', '逃脫次數', '--', '請重新整理'),
                _buildFlexibleBento('c', '本月', '--', '請重新整理'),
              ],
            ),
          );
        }),

        const SizedBox(height: 16),
        // TWO COL GRID
        Row(
          children: [
            Expanded(child: SurfaceTile(outlineStrong: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
              Text('⚖ 評分規則', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFAA4B0A), letterSpacing: 2)),
              SizedBox(height: 8),
              Text('準時 > 提早 > 延後', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppTheme.text)),
              SizedBox(height: 8),
              Text('讓下班變成最有榮譽感的衝線。', style: TextStyle(fontSize: 12, color: Color(0xFF7A3208), height: 1.5)),
            ]))),
            const SizedBox(width: 12),
            Expanded(child: SurfaceTile(outlineStrong: true, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('⚔ 今日戰報', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFAA4B0A), letterSpacing: 2)),
              const SizedBox(height: 8),
              Text(heroSub, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: AppTheme.text)),
              const SizedBox(height: 8),
              const Text('最後 10 秒會進入滿分時機。', style: TextStyle(fontSize: 12, color: Color(0xFF7A3208), height: 1.5)),
            ]))),
          ],
        ),

        const SizedBox(height: 16),
        // RECENT RUN — connected to real records from provider
        Consumer(builder: (context, ref, _) {
          final recordsAsync = ref.watch(recordNotifierProvider);
          return SurfaceTile(child: Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('RECENT RUN', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFAA4B0A), letterSpacing: 2)),
                Text('下班戰绩', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: AppTheme.text)),
              ]),
              TextButton(onPressed: () => context.go('/history'), child: const Text('看全部', style: TextStyle(color: Color(0xFF963D05), fontWeight: FontWeight.bold))),
            ]),
            const SizedBox(height: 16),
            recordsAsync.when(
              data: (records) {
                if (records.isEmpty) {
                  return const Text('尚無逃脫戰績，快去按「塊陶啊」開始！',
                    style: TextStyle(color: Color(0xFF8D4214), fontSize: 13));
                }
                final recent = records.take(2).toList();
                return Column(children: [
                  ...recent.asMap().entries.map((e) {
                    final record = e.value;
                    final label = e.key == 0 ? '今天' : '昨天';
                    String statusLabel = '準時下班 · 滿分區間';
                    if (record.status == 'early') statusLabel = '提早下班 · 差一點滿分';
                    if (record.status == 'late') statusLabel = '加班逃生 · 努力了';
                    final timeStr = '$label · ${DateFormat('HH:mm:ss').format(record.actualTime)}';
                    return Padding(
                      padding: EdgeInsets.only(bottom: e.key < recent.length - 1 ? 12 : 0),
                      child: _buildRecordRow(timeStr, statusLabel, '${record.score}分'),
                    );
                  }),
                ]);
              },
              loading: () => const Center(child: CircularProgressIndicator(strokeWidth: 2)),
              error: (_, __) => const Text('載入失敗', style: TextStyle(color: Colors.red)),
            ),
          ]));
        }),
      ],
    );
  }

  Widget _buildStatusChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(color: const Color(0xFFFFF2D6), borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('⚡', style: TextStyle(fontSize: 12)),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Color(0xFF8C3B00))),
        ],
      ),
    );
  }

  Widget _buildHeroMascot(String num, String label, String sub) {
    return Container(
      width: 164,
      height: 190,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7EB),
        borderRadius: BorderRadius.circular(36),
        border: Border.all(color: const Color(0x389B3200), width: 3), // rgba(155, 50, 0, 0.22)
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const RunnaoMascot(size: 96),
          const SizedBox(height: 12),
          Text(num, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -1, color: Color(0xFF4C1800), fontFeatures: [FontFeature.tabularFigures()])),
          Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 2.4, color: Color(0xFF9B4900))),
          Text(sub, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF7D3306))),
        ],
      ),
    );
  }

  Widget _buildTimeTile(String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFFFF8EE), borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0x1FBF5515), width: 2)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFFA0480D), letterSpacing: 2.4)),
          const SizedBox(height: 12),
          Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: AppTheme.text, fontFeatures: [FontFeature.tabularFigures()])),
        ],
      ),
    );
  }

  Widget _buildProgressCard(String label, String val, double progress) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xC7FFF5E6), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0x33B64000), width: 2)),
      child: Column(
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Color(0xFF974100))),
            Text(val, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Color(0xFF974100))),
          ]),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: Container(
              height: 14,
              width: double.infinity,
              color: const Color(0xFFFFD0AC),
              child: Stack(
                children: [
                  FractionallySizedBox(
                    widthFactor: progress,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(colors: [Color(0xFFFFF7DC), Color(0xFFFFCA7B), Color(0xFFFF8B2F), Color(0xFFE85312)], stops: [0.0, 0.22, 0.62, 1.0]),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: const [
            Text('- 60s', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xC7AA4A07))),
            Text('金區 ±10s', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xC7AA4A07))),
            Text('+ overtime', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Color(0xC7AA4A07))),
          ]),
        ],
      ),
    );
  }

  Widget _buildOffDutyButton() {
    return GestureDetector(
      onTap: _handleOffDuty,
      child: Container(
        height: 84,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFFFF9F0),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0x598F2F00), width: 3),
          boxShadow: const [
            BoxShadow(color: Color(0xFFBA4B10), offset: Offset(0, 10), blurRadius: 0),
            BoxShadow(color: Color(0x47912D00), offset: Offset(0, 18), blurRadius: 40),
          ],
        ),
        child: const Center(child: Text('✨ 塊陶啊!!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Color(0xFF6E2400)))),
      ),
    );
  }

  Widget _buildRecordRow(String title, String sub, String val) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(color: const Color(0xFFFFF4E5), borderRadius: BorderRadius.circular(22), border: Border.all(color: const Color(0x1FBF5515))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF5F1D00))),
            Text(sub, style: const TextStyle(fontSize: 13, color: Color(0xFF8D4214))),
          ]),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(color: const Color(0xFFFFFAF1), borderRadius: BorderRadius.circular(999)),
            child: Text(val, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Color(0xFF994004))),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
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
          _buildNavBtn('✨', '首頁', true, () {}),
          // B11 Fix: use context.go instead of context.push to avoid back-stack buildup
          _buildNavBtn('🕒', '紀錄', false, () => context.go('/history')),
          _buildNavBtn('👥', '社交', false, () => context.go('/feeds')),
          _buildNavBtn('🏆', '排行', false, () => context.go('/leaderboard')),
          _buildNavBtn('🔥', '成就', false, () => context.go('/achievements')),
          _buildNavBtn('🙂', '我的', false, () => context.go('/profile')),
        ],
      ),
    );
  }

  Widget _buildFlexibleBento(String type, String label, String value, String sub) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 32 - 48) / 3, // Approx 1/3 minus margins/spacings
      child: BentoTile(type: type, label: label, value: value, sub: sub),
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
            const SizedBox(height: 2),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                label,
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
    );
  }
}

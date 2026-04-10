import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';

class LegalPage extends StatelessWidget {

  const LegalPage({
    super.key,
    required this.title,
    required this.content,
  });
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    final sections = _buildSections(title, content);

    return RunnaoAppShell(
      appBar: AppPageHeader(
        eyebrow: title == '服務條款' ? 'TERMS' : 'PRIVACY',
        title: title,
        subtitle: '法務頁面也維持固定頁首與返回按鈕，避免讀一讀整頁飄走。',
        showBackButton: true,
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [
          ...sections.map(
            (section) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: SurfaceTile(
                outlineStrong: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      section.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: AppTheme.text,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      section.body,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF8D4214),
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SurfaceTile(
            child: Text(
              '最後更新：2026-04-09',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF8D4214),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<_LegalSection> _buildSections(
      String currentTitle, String fallbackContent) {
    if (currentTitle == '隱私權政策') {
      return const [
        _LegalSection(
          '我們收集什麼',
          '目前僅使用登入資訊、逃脫紀錄與基礎偏好設定來完成 App 主要功能。',
        ),
        _LegalSection(
          '資料如何被使用',
          '資料會用於顯示首頁結算、排行榜、個人戰報與通知偏好。尚未落地的社交 schema 不會在 live mode 假裝存在。',
        ),
        _LegalSection(
          '你可以做的事',
          '你可以透過設定頁調整偏好，並在紀錄頁刪除本地戰績資料。後續若加入更完整帳號刪除流程，這裡會再補上。',
        ),
      ];
    }

    if (fallbackContent.isNotEmpty &&
        fallbackContent != 'This is the terms content placeholder.' &&
        fallbackContent != 'This is the privacy content placeholder.') {
      return [_LegalSection(currentTitle, fallbackContent)];
    }

    return const [
      _LegalSection(
        '使用原則',
        '塊陶啊！主要提供下班結算、紀錄追蹤與社交互動展示。請不要將它視為正式出勤系統。',
      ),
      _LegalSection(
        '分享與內容',
        '你自行發出的貼文與分享卡內容由你負責。目前社交功能仍有 mock 成分，後續若接入正式後端政策，會在此更新。',
      ),
      _LegalSection(
        '功能狀態',
        '部分功能仍在開發中，例如原生通知排程與完整好友 schema。未完成功能會以文件與 UI 明確標示，不會假裝已上線。',
      ),
    ];
  }
}

class _LegalSection {

  const _LegalSection(this.title, this.body);
  final String title;
  final String body;
}

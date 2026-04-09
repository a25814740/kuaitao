import 'package:flutter/material.dart';
import 'package:kuaitao/app/theme/app_theme.dart';
import 'package:kuaitao/core/constants/app_strings.dart';
import 'package:kuaitao/core/widgets/app_page_header.dart';
import 'package:kuaitao/core/widgets/runnao_app_shell.dart';
import 'package:kuaitao/core/widgets/surface_tile.dart';

class LegalPage extends StatelessWidget {
  final String title;
  final String content;

  const LegalPage({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    final sections = _buildSections(title);

    return RunnaoAppShell(
      appBar: AppPageHeader(
        eyebrow: title == AppStrings.termsTitle ? 'TERMS' : 'PRIVACY',
        title: title,
        subtitle: '內容沿用 App 的品牌語言，不再跳成另一種系統頁風格。',
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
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
          SurfaceTile(
            child: Text(
              '最後更新：2026-04-09',
              style: const TextStyle(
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

  List<_LegalSection> _buildSections(String title) {
    if (title == AppStrings.privacyTitle) {
      return const [
        _LegalSection(
          '我們記錄什麼',
          '我們會保存你主動建立的帳號資訊、下班紀錄、分數與你主動發佈到社交牆的內容。沒有分享出去的戰績，不會平白變成公開排行榜素材。',
        ),
        _LegalSection(
          '資料怎麼用',
          '這些資料主要用來生成你的個人戰報、排行榜、朋友互動與提醒。若未來接上分析工具，也只會拿來改善產品體驗，不會把你的下班秘密拿去做奇怪的事。',
        ),
        _LegalSection(
          '你可以控制什麼',
          '你可以刪除紀錄、調整通知、選擇是否分享內容。如果未來接上更多社交能力，仍會優先以可關閉、可刪除、可理解為原則。',
        ),
      ];
    }

    return const [
      _LegalSection(
        '使用前提',
        '本 App 只負責記錄你何時按下「塊陶啊!!」。任何因準時下班、提早下班或加班後才逃出來所引發的職場後果，仍需要你自己判斷現場情勢。',
      ),
      _LegalSection(
        '戰績與分享',
        '你可以把戰績存到相簿、分享出去，也可以只留在自己的紀錄裡。若你把戰報發到社交牆，代表你願意讓朋友看到那次的分數與留言。',
      ),
      _LegalSection(
        '系統限制',
        '若因網路、裝置時間或權限問題導致紀錄與你預期略有落差，系統會盡量保留可理解的結果，但不保證每一秒都像法庭筆錄一樣精準。',
      ),
    ];
  }
}

class _LegalSection {
  final String title;
  final String body;

  const _LegalSection(this.title, this.body);
}

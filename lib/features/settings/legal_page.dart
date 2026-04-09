import 'package:flutter/material.dart';
import 'package:kuaitao/core/constants/app_strings.dart';

class LegalPage extends StatelessWidget {
  final String title;
  final String content;

  const LegalPage({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Text(
              AppStrings.dummyLegalContent,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    height: 1.6,
                    color: Colors.grey.shade700,
                  ),
            ),
            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 32),
             Text(
              'Last Updated: 2026-04-05',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class AppDialog extends StatelessWidget {

  const AppDialog({
    super.key,
    required this.title,
    required this.message,
    this.confirmText,
    this.onConfirm,
  });
  final String title;
  final String message;
  final String? confirmText;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        if (onConfirm != null)
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              onConfirm!();
            },
            child: Text(confirmText ?? 'OK'),
          ),
      ],
    );
  }
}


import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

class DeleteConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final String confirmText;
  final String cancelText;

  const DeleteConfirmationDialog({
    super.key,
    this.title = 'Delete item?',
    this.message =
        'Are you sure you want to delete this item? '
        'This action cannot be undone.',
    this.confirmText = 'Delete',
    this.cancelText = 'Cancel',
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: AppTheme.errorLight,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.delete_outline_rounded,
          color: AppTheme.error,
          size: 26,
        ),
      ),

      title: Text(
        title,
        textAlign: TextAlign.center,
      ),

      content: Text(
        message,
        textAlign: TextAlign.center,
      ),

      actionsPadding: const EdgeInsets.fromLTRB(
        20,
        0,
        20,
        20,
      ),

      actions: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
                child: Text(cancelText),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: FilledButton(
                onPressed: () {
                  Navigator.of(context).pop(true);
                },
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.error,
                  foregroundColor: Colors.white,
                ),
                child: Text(confirmText),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

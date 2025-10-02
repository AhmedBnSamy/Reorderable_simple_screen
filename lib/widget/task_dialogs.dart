import 'package:flutter/material.dart';
import '../models/model_task.dart';

class TaskDialogs {
  static Future<bool> showDeleteConfirmation(BuildContext context, Task task) async {
    return await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('Delete Task'),
          content: Text(
            'Are you sure you want to delete "${task.title}"?\n\nThis action can be undone using the undo button.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    ) ??
        false;
  }

  static void showInstructions(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text('How to Use'),
        content: const Text(
          '• Tap a task to toggle completion\n'
              '• Drag tasks by the handle to reorder\n'
              '• Swipe left to delete a task\n'
              '• Use the undo button to restore deleted tasks',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}

import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/model_task.dart';
import 'custom_widget_item_task.dart';
import 'task_dialogs.dart';

class TaskListView extends StatelessWidget {
  final List<Task> tasks;
  final void Function(Task, int) onDelete;
  final void Function(int, int) onReorder;
  final void Function(Task) onToggleCompletion;

  const TaskListView({
    super.key,
    required this.tasks,
    required this.onDelete,
    required this.onReorder,
    required this.onToggleCompletion,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ReorderableListView.builder(
      padding: const EdgeInsets.only(bottom: 80),
      itemCount: tasks.length,
      onReorder: onReorder,
      proxyDecorator: (child, index, animation) {
        return AnimatedBuilder(
          animation: animation,
          builder: (BuildContext context, Widget? child) {
            final double animValue = Curves.easeInOut.transform(animation.value);
            final double scale = lerpDouble(1, 1.02, animValue)!;
            return Transform.scale(
              scale: scale,
              child: child,
            );
          },
          child: child,
        );
      },
      itemBuilder: (context, index) {
        final task = tasks[index];
        return Dismissible(
          key: ValueKey(task.id),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: theme.colorScheme.error,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.delete_outline,
                  color: theme.colorScheme.onError,
                  size: 28,
                ),
                const SizedBox(height: 4),
                Text(
                  'Delete',
                  style: TextStyle(
                    color: theme.colorScheme.onError,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          confirmDismiss: (direction) async {
            return await TaskDialogs.showDeleteConfirmation(context, task);
          },
          onDismissed: (direction) {
            onDelete(task, index);
          },
          child: TaskItem(
            key: ValueKey(task.id),
            task: task,
            onTap: () => onToggleCompletion(task),
          ),
        );
      },
    );
  }
}

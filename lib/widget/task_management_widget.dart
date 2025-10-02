import 'package:flutter/material.dart';
import '../controllers/task_controller.dart';
import 'empty_state.dart';
import 'task_list_view.dart';
import 'task_dialogs.dart';

class TaskManagementWidget extends StatefulWidget {
  const TaskManagementWidget({Key? key}) : super(key: key);

  @override
  State<TaskManagementWidget> createState() => _TaskManagementWidgetState();
}

class _TaskManagementWidgetState extends State<TaskManagementWidget> {
  final TaskController _controller = TaskController();

  void _deleteTask(task, index) {
    setState(() => _controller.deleteTask(task, index));

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted "${task.title}"'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () {
            setState(() => _controller.undoDelete());
          },
        ),
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      appBar: AppBar(
        title: const Text(
          'Task Manager',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => TaskDialogs.showInstructions(context),
            tooltip: 'Instructions',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      '${_controller.tasks.length} Tasks',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Swipe to delete • Drag to reorder',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: _controller.tasks.isEmpty
                ? const EmptyState()
                : TaskListView(
              tasks: _controller.tasks,
              onDelete: _deleteTask,
              onReorder: (oldIndex, newIndex) {
                setState(() => _controller.reorderTasks(oldIndex, newIndex));
              },
              onToggleCompletion: (task) {
                setState(() => _controller.toggleTaskCompletion(task));
              },
            ),
          ),
        ],
      ),
    );
  }
}

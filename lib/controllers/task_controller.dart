import '../models/model_task.dart';

class TaskController {
  List<Task> tasks = [];
  Task? lastDeletedTask;
  int? lastDeletedIndex;

  TaskController() {
    _initializeSampleTasks();
  }

  void _initializeSampleTasks() {
    tasks = [
      Task(
        id: '1',
        title: 'Complete Flutter project',
        description: 'Finish the task management widget with all features',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      Task(
        id: '2',
        title: 'Review code changes',
        description: 'Go through the pull requests and provide feedback',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      Task(
        id: '3',
        title: 'Plan team meeting',
        description: 'Schedule and prepare agenda for weekly sync',
        createdAt: DateTime.now(),
        isCompleted: true,
      ),
      Task(
        id: '4',
        title: 'Update documentation',
        description: 'Add new API endpoints to the developer docs',
        createdAt: DateTime.now().add(const Duration(hours: 1)),
      ),
    ];
  }

  void deleteTask(Task task, int index) {
    lastDeletedTask = task;
    lastDeletedIndex = index;
    tasks.removeAt(index);
  }

  void undoDelete() {
    if (lastDeletedTask != null && lastDeletedIndex != null) {
      tasks.insert(lastDeletedIndex!, lastDeletedTask!);
      lastDeletedTask = null;
      lastDeletedIndex = null;
    }
  }

  void reorderTasks(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) newIndex -= 1;
    final task = tasks.removeAt(oldIndex);
    tasks.insert(newIndex, task);
  }

  void toggleTaskCompletion(Task task) {
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    }
  }
}

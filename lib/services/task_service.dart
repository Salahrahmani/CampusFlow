
import '../models/task_model.dart';

class TaskService {
  final List<TaskModel> _tasks = [
    TaskModel(
      id: '1',
      title: 'TP de programmation',
      description: 'Réaliser le travail pratique de programmation.',
      deadline: DateTime(2026, 10, 30),
      priority: 'Élevée',
    ),
    TaskModel(
      id: '2',
      title: 'Travail de réseaux',
      description: 'Préparer le travail pratique de réseaux.',
      deadline: DateTime(2026, 11, 2),
      priority: 'Normale',
    ),
  ];

  List<TaskModel> get tasks => List.unmodifiable(_tasks);

  void addTask(TaskModel task) {
    _tasks.add(task);
  }

  void updateTask(TaskModel updatedTask) {
    final index = _tasks.indexWhere(
      (task) => task.id == updatedTask.id,
    );

    if (index != -1) {
      _tasks[index] = updatedTask;
    }
  }

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
  }

  void toggleTaskStatus(String id) {
    final index = _tasks.indexWhere(
      (task) => task.id == id,
    );

    if (index != -1) {
      _tasks[index].isCompleted =
          !_tasks[index].isCompleted;
    }
  }
}

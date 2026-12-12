
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/task_model.dart';
import '../services/task_service.dart';
import 'task_detail_screen.dart';
import 'task_form_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final TaskService _taskService = TaskService();
  final TextEditingController _searchController =
      TextEditingController();

  String _selectedFilter = 'Toutes';

  List<TaskModel> get _filteredTasks {
    final searchText = _searchController.text.toLowerCase();

    return _taskService.tasks.where((task) {
      final matchesSearch =
          task.title.toLowerCase().contains(searchText);

      final matchesFilter = _selectedFilter == 'Toutes' ||
          (_selectedFilter == 'Terminées' && task.isCompleted) ||
          (_selectedFilter == 'À faire' && !task.isCompleted);

      return matchesSearch && matchesFilter;
    }).toList();
  }

  Future<void> _addTask() async {
    final newTask = await Navigator.push<TaskModel>(
      context,
      MaterialPageRoute(
        builder: (context) => const TaskFormScreen(),
      ),
    );

    if (!mounted) return;

    if (newTask != null) {
      setState(() {
        _taskService.addTask(newTask);
      });

      _showMessage('Tâche ajoutée avec succès !');
    }
  }

  Future<void> _editTask(TaskModel task) async {
    final updatedTask = await Navigator.push<TaskModel>(
      context,
      MaterialPageRoute(
        builder: (context) => TaskFormScreen(task: task),
      ),
    );

    if (!mounted) return;

    if (updatedTask != null) {
      setState(() {
        _taskService.updateTask(updatedTask);
      });

      _showMessage('Tâche modifiée avec succès !');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasks = _filteredTasks;

    return Scaffold(
      backgroundColor: AppColors.background,
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Mes tâches',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Retour >'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Rechercher...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: AppColors.cardBackground,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _TaskFilter(
                    label: 'Terminées',
                    selected: _selectedFilter == 'Terminées',
                    onTap: () => setState(
                      () => _selectedFilter = 'Terminées',
                    ),
                  ),
                  _TaskFilter(
                    label: 'À faire',
                    selected: _selectedFilter == 'À faire',
                    onTap: () => setState(
                      () => _selectedFilter = 'À faire',
                    ),
                  ),
                  _TaskFilter(
                    label: 'Toutes',
                    selected: _selectedFilter == 'Toutes',
                    onTap: () => setState(
                      () => _selectedFilter = 'Toutes',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              ...tasks.map((task) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _TaskCard(
                    task: task,
                    onTap: () async {
  final result = await Navigator.push<bool>(
    context,
    MaterialPageRoute(
      builder: (context) => TaskDetailScreen(
        task: task,
      ),
    ),
  );

  if (!mounted) return;

  if (result == true) {
    setState(() {});
    _showMessage('Tâche marquée comme terminée !');
  }
},
                    onEdit: () => _editTask(task),
                    onToggle: () {
                      setState(() {
                        _taskService.toggleTaskStatus(task.id);
                      });

                      _showMessage(
                        task.isCompleted
                            ? 'Tâche terminée'
                            : 'Tâche marquée comme à faire',
                      );
                    },
                    onDelete: () {
                      setState(() {
                        _taskService.deleteTask(task.id);
                      });

                      _showMessage('Tâche supprimée');
                    },
                  ),
                );
              }),
              if (tasks.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Aucune tâche trouvée.'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskFilter extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _TaskFilter({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary
              : AppColors.cardBackground,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.white : AppColors.primary,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final TaskModel task;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const _TaskCard({
    required this.task,
    required this.onTap,
    required this.onEdit,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final priorityColor = task.priority == 'Élevée'
        ? AppColors.warning
        : AppColors.textSecondary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          InkWell(
            onTap: onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  task.title,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Échéance : ${task.deadline.day}/${task.deadline.month}/${task.deadline.year}',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Priorité ${task.priority.toLowerCase()}',
                  style: TextStyle(
                    color: priorityColor,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: onToggle,
                child: Text(
                  task.isCompleted ? 'À faire' : 'Terminer',
                ),
              ),
              IconButton(
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
                tooltip: 'Modifier',
              ),
              IconButton(
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Supprimer',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

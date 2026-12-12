
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import '../models/task_model.dart';

class TaskDetailScreen extends StatefulWidget {
  final TaskModel task;

  const TaskDetailScreen({
    super.key,
    required this.task,
  });

  @override
  State<TaskDetailScreen> createState() =>
      _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  String get _formattedDate {
    final date = widget.task.deadline;

    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    final task = widget.task;

    return Scaffold(
      backgroundColor: AppColors.background,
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
                    'Détail de la tâche',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text('Retour >'),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      task.title,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'Description',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      task.description.isEmpty
                          ? 'Aucune description.'
                          : task.description,
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontSize: 13),
                    ),

                    const Divider(
                      height: 30,
                      color: AppColors.divider,
                    ),

                    _TaskInfo(
                      label: 'Échéance',
                      value: _formattedDate,
                    ),

                    const SizedBox(height: 16),

                    _TaskInfo(
                      label: 'Priorité',
                      value: task.priority,
                      valueColor: task.priority == 'Élevée'
                          ? AppColors.warning
                          : AppColors.textPrimary,
                    ),

                    const SizedBox(height: 16),

                    _TaskInfo(
                      label: 'Statut',
                      value: task.isCompleted
                          ? 'Terminée'
                          : 'En cours',
                      valueColor: task.isCompleted
                          ? AppColors.success
                          : AppColors.textPrimary,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: task.isCompleted
                      ? null
                      : () {
                          setState(() {
                            task.isCompleted = true;
                          });

                          Navigator.pop(context, true);
                        },
                  child: Text(
                    task.isCompleted
                        ? 'Tâche terminée'
                        : 'Marquer comme terminée',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskInfo extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _TaskInfo({
    required this.label,
    required this.value,
    this.valueColor = AppColors.textPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

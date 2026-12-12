
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import 'task_detail_screen.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                    'Mes tâches',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 20,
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

              const SizedBox(height: 20),

              TextField(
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
                  _TaskFilter(label: 'Terminées'),
                  _TaskFilter(label: 'À faire'),
                  _TaskFilter(label: 'Toutes', selected: true),
                ],
              ),

              const SizedBox(height: 30),

              _TaskCard(
  title: 'TP de programmation',
  deadline: 'Échéance : 30 octobre',
  priority: 'Priorité élevée',
  priorityColor: AppColors.warning,
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TaskDetailScreen(),
      ),
    );
  },
),
              const SizedBox(height: 30),

              _TaskCard(
                title: 'Travail de réseaux',
                deadline: 'Échéance : 2 novembre',
                priority: 'Priorité normale',
                priorityColor: AppColors.textSecondary,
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

  const _TaskFilter({
    required this.label,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}

class _TaskCard extends StatelessWidget {
  final String title;
  final String deadline;
  final String priority;
  final Color priorityColor;
  final VoidCallback? onTap;

 const _TaskCard({
  required this.title,
  required this.deadline,
  required this.priority,
  required this.priorityColor,
  this.onTap,
});
  @override
  Widget build(BuildContext context) {
    return InkWell(
  onTap: onTap,
  borderRadius: BorderRadius.circular(10),
  child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            deadline,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            priority,
            style: TextStyle(
              color: priorityColor,
              fontSize: 10,
            ),
          ),
        ],
      ),
  ),
    );
  }
}
  
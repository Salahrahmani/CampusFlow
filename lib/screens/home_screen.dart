
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import 'agenda_screen.dart';
import 'tasks_screen.dart';
import 'spaces_screen.dart';
import 'resources_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
              const SizedBox(height: 24),

              const Text(
                'CampusFlow',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Bonjour Salah Eddine !',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Voici votre journée',
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 16),

              _DashboardCard(
                title: 'Agenda',
                description: 'Consultez vos cours et horaires.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AgendaScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 18),

              _DashboardCard(
                title: 'Mes tâches',
                description: 'Suivez vos travaux à remettre.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const TasksScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 18),

              _DashboardCard(
                title: 'Espaces d’étude',
                description: 'Trouvez une place disponible.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SpacesScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 18),

              _DashboardCard(
                title: 'Ressources',
                description: 'Accédez à vos ressources académiques.',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ResourcesScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String description;
  final VoidCallback? onTap;

  const _DashboardCard({
    required this.title,
    required this.description,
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              description,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

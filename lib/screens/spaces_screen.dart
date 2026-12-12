
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import 'space_detail_screen.dart';

class SpacesScreen extends StatelessWidget {
  const SpacesScreen({super.key});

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
                    'Espaces d’étude',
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

              const SizedBox(height: 16),

              TextField(
                decoration: InputDecoration(
                  hintText: 'Rechercher un espace...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: AppColors.cardBackground,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _SpaceFilter(label: 'Groupe'),
                  _SpaceFilter(label: 'Salle'),
                  _SpaceFilter(
                    label: 'Bibliothèque',
                    selected: true,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              _SpaceCard(
                title: 'Bibliothèque principale',
                type: 'Bibliothèque',
                availablePlaces: 18,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          const SpaceDetailScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 18),

              _SpaceCard(
                title: 'Salle d’étude B02',
                type: 'Salle individuelle',
                availablePlaces: 6,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SpaceFilter extends StatelessWidget {
  final String label;
  final bool selected;

  const _SpaceFilter({
    required this.label,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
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
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _SpaceCard extends StatelessWidget {
  final String title;
  final String type;
  final int availablePlaces;
  final VoidCallback? onTap;

  const _SpaceCard({
    required this.title,
    required this.type,
    required this.availablePlaces,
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
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              'Type : $type',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              'places disponibles $availablePlaces',
              style: const TextStyle(
                color: AppColors.success,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 16),

            const Text(
              'Voir le détail ›',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

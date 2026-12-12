
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class AgendaScreen extends StatelessWidget {
  const AgendaScreen({super.key});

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
                    'Agenda',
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

              const Divider(color: AppColors.primary),

              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Octobre 2026',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              const _CalendarCard(),

              const SizedBox(height: 30),

              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Aujourd’hui',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const _AgendaEvent(
                title: 'Programmation — 09:00',
                subtitle: 'Cours en classe',
              ),

              const SizedBox(height: 20),

              const _AgendaEvent(
                title: 'Réseaux — 13:00',
                subtitle: 'Laboratoire',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CalendarCard extends StatelessWidget {
  const _CalendarCard();

  static const List<String> days = [
    'Lun',
    'Mar',
    'Mer',
    'Jeu',
    'Ven',
    'Sam',
    'Dim',
  ];

  @override
  Widget build(BuildContext context) {
    // Octobre 2026 commence un jeudi.
    const int firstDayOffset = 3;
    const int numberOfDays = 31;

    final List<int?> calendarDays = List.generate(35, (index) {
      final dayNumber = index - firstDayOffset + 1;

      if (dayNumber < 1 || dayNumber > numberOfDays) {
        return null;
      }

      return dayNumber;
    });

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Row(
            children: days.map((day) {
              return Expanded(
                child: Center(
                  child: Text(
                    day,
                    style: const TextStyle(fontSize: 10),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 14),

          for (int week = 0; week < 5; week++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: List.generate(7, (index) {
                  final day = calendarDays[week * 7 + index];

                  return Expanded(
                    child: Center(
                      child: Text(
                        day?.toString() ?? '',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}

class _AgendaEvent extends StatelessWidget {
  final String title;
  final String subtitle;

  const _AgendaEvent({
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 12,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}

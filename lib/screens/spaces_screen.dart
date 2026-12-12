
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import 'space_detail_screen.dart';

class SpacesScreen extends StatefulWidget {
  const SpacesScreen({super.key});

  @override
  State<SpacesScreen> createState() => _SpacesScreenState();
}

class _SpacesScreenState extends State<SpacesScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  String _selectedFilter = 'Bibliothèque';

  final List<Map<String, dynamic>> _spaces = [
    {
      'title': 'Bibliothèque principale',
      'type': 'Bibliothèque',
      'category': 'Bibliothèque',
      'seats': 8,
      'unavailableSeats': [3, 6],
    },
    {
      'title': 'Salle d’étude B02',
      'type': 'Salle individuelle',
      'category': 'Salle',
      'seats': 6,
      'unavailableSeats': [],
    },
  ];

  List<Map<String, dynamic>> get _filteredSpaces {
    final search = _searchController.text.toLowerCase();

    return _spaces.where((space) {
      final matchesSearch =
          space['title'].toString().toLowerCase().contains(search);

      final matchesFilter =
          _selectedFilter == 'Tous' ||
          space['category'] == _selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spaces = _filteredSpaces;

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
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Retour >'),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              TextField(
                controller: _searchController,
                onChanged: (_) => setState(() {}),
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
                  _SpaceFilter(
                    label: 'Groupe',
                    selected: _selectedFilter == 'Groupe',
                    onTap: () {
                      setState(() {
                        _selectedFilter = 'Groupe';
                      });
                    },
                  ),
                  _SpaceFilter(
                    label: 'Salle',
                    selected: _selectedFilter == 'Salle',
                    onTap: () {
                      setState(() {
                        _selectedFilter = 'Salle';
                      });
                    },
                  ),
                  _SpaceFilter(
                    label: 'Bibliothèque',
                    selected: _selectedFilter == 'Bibliothèque',
                    onTap: () {
                      setState(() {
                        _selectedFilter = 'Bibliothèque';
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 24),

              ...spaces.map((space) {
                final unavailable =
    List<int>.from(space['unavailableSeats']);

                final available =
    (space['seats'] as int) - unavailable.length;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: _SpaceCard(
                    title: space['title'],
                    type: space['type'],
                    availablePlaces: available,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SpaceDetailScreen(
                            title: space['title'],
                            type: space['type'],
                            totalSeats: space['seats'],
                            unavailableSeats: unavailable.toSet(),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),

              if (spaces.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Aucun espace trouvé.'),
                  ),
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
  final VoidCallback onTap;

  const _SpaceFilter({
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
      ),
    );
  }
}

class _SpaceCard extends StatelessWidget {
  final String title;
  final String type;
  final int availablePlaces;
  final VoidCallback onTap;

  const _SpaceCard({
    required this.title,
    required this.type,
    required this.availablePlaces,
    required this.onTap,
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
              'Places disponibles : $availablePlaces',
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

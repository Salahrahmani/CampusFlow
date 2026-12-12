
import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class ResourcesScreen extends StatefulWidget {
  const ResourcesScreen({super.key});

  @override
  State<ResourcesScreen> createState() => _ResourcesScreenState();
}

class _ResourcesScreenState extends State<ResourcesScreen> {
  final TextEditingController _searchController =
      TextEditingController();

  String? _selectedCategory;

  final List<Map<String, String>> _resources = [
    {
      'title': 'Introduction à Dart',
      'category': 'Programmation',
      'type': 'PDF',
    },
    {
      'title': 'Guide réseau',
      'category': 'Réseaux',
      'type': 'Document',
    },
  ];

  final List<String> _categories = [
    'Réseaux',
    'Programmation',
    'Systèmes',
    'Bases de données',
  ];

  List<Map<String, String>> get _filteredResources {
    final search = _searchController.text.toLowerCase();

    return _resources.where((resource) {
      final matchesSearch =
          resource['title']!.toLowerCase().contains(search);

      final matchesCategory = _selectedCategory == null ||
          resource['category'] == _selectedCategory;

      return matchesSearch && matchesCategory;
    }).toList();
  }

  void _showResource(Map<String, String> resource) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(resource['title']!),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Catégorie : ${resource['category']}'),
              const SizedBox(height: 8),
              Text('Type : ${resource['type']}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final resources = _filteredResources;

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
                    'Ressources',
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
                  hintText: 'Rechercher une ressource...',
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

              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Catégories',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _CategoryCard(
                      label: _categories[0],
                      selected: _selectedCategory == _categories[0],
                      onTap: () => _selectCategory(_categories[0]),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _CategoryCard(
                      label: _categories[1],
                      selected: _selectedCategory == _categories[1],
                      onTap: () => _selectCategory(_categories[1]),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _CategoryCard(
                      label: _categories[2],
                      selected: _selectedCategory == _categories[2],
                      onTap: () => _selectCategory(_categories[2]),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _CategoryCard(
                      label: _categories[3],
                      selected: _selectedCategory == _categories[3],
                      onTap: () => _selectCategory(_categories[3]),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  _selectedCategory == null
                      ? 'Ressources récentes'
                      : 'Ressources : $_selectedCategory',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              ...resources.map((resource) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: _ResourceCard(
                    title: resource['title']!,
                    category:
                        '${resource['category']} · ${resource['type']}',
                    onTap: () => _showResource(resource),
                  ),
                );
              }),

              if (resources.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Text('Aucune ressource trouvée.'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _selectCategory(String category) {
    setState(() {
      _selectedCategory =
          _selectedCategory == category ? null : category;
    });
  }
}

class _CategoryCard extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryCard({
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
          vertical: 14,
          horizontal: 6,
        ),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.primary
              : AppColors.cardBackground,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: selected ? Colors.white : AppColors.primary,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}

class _ResourceCard extends StatelessWidget {
  final String title;
  final String category;
  final VoidCallback onTap;

  const _ResourceCard({
    required this.title,
    required this.category,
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
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              category,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Consulter ›',
              style: TextStyle(
                color: AppColors.warning,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class SpaceDetailScreen extends StatefulWidget {
  final String title;
  final String type;
  final int totalSeats;
  final Set<int> unavailableSeats;

  const SpaceDetailScreen({
    super.key,
    required this.title,
    required this.type,
    required this.totalSeats,
    required this.unavailableSeats,
  });

  @override
  State<SpaceDetailScreen> createState() =>
      _SpaceDetailScreenState();
}

class _SpaceDetailScreenState extends State<SpaceDetailScreen> {
  int? selectedSeat;
  final Set<int> bookedSeats = {};

  int get availablePlaces =>
      widget.totalSeats -
      widget.unavailableSeats.length -
      bookedSeats.length;

  void reserveSeat() {
    if (selectedSeat == null) return;

    setState(() {
      bookedSeats.add(selectedSeat!);
      selectedSeat = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Réservation confirmée avec succès !'),
      ),
    );
  }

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
                    'Détail de l’espace',
                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 18,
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

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Type : ${widget.type}',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text(
                      'Capacité',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Places disponibles : $availablePlaces',
                      style: const TextStyle(
                        color: AppColors.success,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: 'Disponibilité : ',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                            ),
                          ),
                          TextSpan(
                            text: 'Disponible',
                            style: TextStyle(
                              color: AppColors.success,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              const Center(
                child: Text(
                  'Choisir une place',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.totalSeats,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.5,
                ),
                itemBuilder: (context, index) {
                  final seatNumber = index + 1;

                  final unavailable =
                      widget.unavailableSeats.contains(seatNumber);
                  final booked = bookedSeats.contains(seatNumber);
                  final selected = selectedSeat == seatNumber;

                  final disabled = unavailable || booked;

                  return GestureDetector(
                    onTap: disabled
                        ? null
                        : () {
                            setState(() {
                              selectedSeat = seatNumber;
                            });
                          },
                    child: Container(
                      decoration: BoxDecoration(
                        color: disabled
                            ? Colors.grey.shade400
                            : selected
                                ? AppColors.primary
                                : Colors.green.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          seatNumber.toString().padLeft(2, '0'),
                          style: TextStyle(
                            color: disabled || selected
                                ? Colors.white
                                : AppColors.success,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:
                      selectedSeat == null ? null : reserveSeat,
                  child: const Text('Réserver une place'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

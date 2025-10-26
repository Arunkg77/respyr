import 'package:flutter/material.dart';

class MealItemCard extends StatelessWidget {
  final int index;
  final String name;
  final String quantity;
  final int calories;
  final IconData icon;
  final Color backgroundColor;

  const MealItemCard({
    Key? key,
    required this.index,
    required this.name,
    required this.quantity,
    required this.calories,
    required this.icon,
    this.backgroundColor = const Color(0xFFFFF3E0),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
// diff
        // color: const Color(0xFFFFE0CC), // <-- REMOVED THIS
        // ADDED THIS GRADIENT FOR THE FADING EFFECT:
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF3E9DC), // Top color (replacing deepOrangeAccent)
            Color(0xFFF6EFE5), // Middle color (replacing white)
            Colors.white.withOpacity(0.0), // Fade to transparent at the bottom
          ],

          stops: const [0.0, 0.5, 1.0], // Controls the fade
        ),
// endiff
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Icon with index
          Container(
            width: 40,
            height: 70,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(icon, color: const Color(0xFFFF8C66)),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 18,
                    height: 18,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF8C66),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        index.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 18),
          // Meal details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      quantity,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      Icons.info_outline,
                      size: 14,
                      color: Colors.black38,
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Calories
          Text(
            '$calories kcal',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
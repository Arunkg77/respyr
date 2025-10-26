import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import '../../data/models/meal_item.dart';
import '../widgets/meal_item_card.dart'; // Import your widget

class BreakfastScreen extends StatelessWidget {
  const BreakfastScreen({Key? key}) : super(key: key);

  // Helper function to map your model's iconType string to an IconData
  IconData _getIconForType(String iconType) {
    switch (iconType) {
      case 'food':
        return Icons.restaurant;
      case 'egg':
        return Icons.egg_outlined;
      case 'tea':
        return Icons.coffee; // Using coffee icon as it was in your original code
      default:
        return Icons.fastfood; // A sensible default
    }
  }

  @override
  Widget build(BuildContext context) {
    // Sample data for breakfast items
    final List<MealItem> breakfastItems = [
      MealItem(
        name: 'Moong Dal Chilla',
        quantity: '2 ladles (60g each)',
        calories: 220,
        iconType: 'food',
        index: 1,
      ),
      MealItem(
        name: 'Boiled Egg',
        quantity: '1 egg (50g)',
        calories: 68,
        iconType: 'egg',
        index: 2,
      ),
      MealItem(
        name: 'Green Tea (No Sugar)',
        quantity: '1 cup (200ml)',
        calories: 3,
        iconType: 'tea',
        index: 3,
      ),
    ];

    // Calculate total calories
    final int totalCalories =
    breakfastItems.fold(0, (sum, item) => sum + item.calories);

    return Scaffold(
      body: Container(
        // Use double.infinity to fill the screen
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFE29F), Color(0xFFFFA99F)],
          ),
        ),
        child: SafeArea(
          // Use SingleChildScrollView to prevent overflow
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0), // Add overall padding
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.stretch, // Stretch children
                children: [
                  // Status bar and greeting
                  Row(
                    children: [
                      const Text(
                        'Hi sparsh\nGood morning',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const Spacer(), // Use Spacer to push icons to the right
                      // Chat button
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE48326),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: const Icon(
                          FeatherIcons.messageCircle,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 15),
                      // Profile button
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE48326),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        padding: const EdgeInsets.all(8),
                        child: const Icon(
                          FeatherIcons.user,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Breakfast title
                  const Text(
                    "It's Breakfast time!",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 34,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.02,
                      color: Color(0xFFDA5747),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Diet plan text
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      children: [
                        TextSpan(
                          text: 'As per your ',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w300,
                            letterSpacing: -0.02,
                            color: Colors.black87,
                          ),
                        ),
                        TextSpan(
                          text: 'diet plan',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.02,
                            color: Color(0xFFDA5747),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Time slot
                  Center(
                    // Center the time slot
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child: const Text(
                        '8:00–9:00 AM',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
// diff
                          color: Color(0xFFDA5747), // <-- ADDED THIS LINE
// endiff
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Meal items - Use the MealItemCard widget
                  // This creates a list of widgets from your data
                  ...breakfastItems.map((item) {
                    return MealItemCard(
                      index: item.index,
                      name: item.name,
                      quantity: item.quantity,
                      calories: item.calories,
                      icon: _getIconForType(item.iconType),
                      // You can adjust the background color in the card's file
                      // or pass one here if you modify the widget
                    );
                  }).toList(),

                  const SizedBox(height: 6), // Spacing

                  // Calorie summary
                  Container(
                    // height: 85, // <-- FIXED: Removed fixed height
                    decoration: BoxDecoration(
                      color: const Color(0xFFE14F3E),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Your Meal Macros goal',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${breakfastItems.length} items',
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Calories',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$totalCalories kcal',
                              style: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // View full plan button
                  Center(
                    // Center the button
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize
                            .min, // This prevents the Row from overflowing
                        children: const [
                          Text(
                            'View full plan',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward,
                            size: 16,
                            color: Colors.black54,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20), // Add some bottom padding
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
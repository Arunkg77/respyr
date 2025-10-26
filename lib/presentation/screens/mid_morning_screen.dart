import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';

class MidMorningScreen extends StatelessWidget {
  const MidMorningScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFCAE1FF), // #CAE1FF at 0%
              Color(0xFFF0F6FD), // #F0F6FD at 45.67%
              Color(0xFFFFFFFF), // #FFFFFF at 100%
            ],
            stops: [0.0, 0.4567, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Main Content Area
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        // Mid-morning meal card
                        Container(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Up Next',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  color: Colors.grey[700],
                                ),
                              ),
                              const SizedBox(height: 15),
                              const Text(
                                'Mid-morning',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Text(
                                    '11:00 AM',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13,
                                      color: Colors.grey[700],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  Container(
                                    height: 12,
                                    width: 1,
                                    color: Colors.grey[400],
                                    margin: const EdgeInsets.symmetric(horizontal: 10),
                                  ),
                                  Text(
                                    '3 items',
                                    style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 13,
                                      color: Colors.grey[700],
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 40),

                              // Grey container with fading effect
                              // Grey container with fading bottom edge
                              // White gradient container with fading bottom edge
                              Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Color(0xFFFFFFFF), // white top
                                      Color.fromRGBO(255, 255, 255, 0), // transparent bottom
                                    ],
                                  ),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(12),
                                    topRight: Radius.circular(12),
                                  ),
                                ),
                                child: Stack(
                                  children: [
                                    // Meal list content
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 30.0),
                                      child: Column(
                                        children: [
                                          _buildMealItem(
                                            context,
                                            icon: Icons.restaurant_menu,
                                            title: '1. Moong Dal Chilla',
                                            quantity: '2 ladles (60g each)',
                                            calories: '220 kcal',
                                          ),
                                          _buildMealItem(
                                            context,
                                            icon: Icons.local_drink,
                                            title: '2. Boiled Egg',
                                            quantity: '1 egg (50g)',
                                            calories: '68 kcal',
                                          ),
                                          _buildMealItem(
                                            context,
                                            icon: FeatherIcons.coffee,
                                            title: '3. Green Tea (No Sugar)',
                                            quantity: '1 cup',
                                            calories: '3 kcal',
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Bottom fade overlay

                                  ],
                                ),
                              ),

// 🔹 Divider line right after the container
                              const Divider(
                                thickness: 1,
                                height: 20, // space around divider
                                color: Color(0xFFE0E0E0), // light grey line
                              ),




                              const SizedBox(height: 10),
                              // View full plan
                              Center(
                                child: TextButton(
                                  onPressed: () {},
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Text(
                                        'View full plan',
                                        style: TextStyle(
                                          fontFamily: 'Poppins',
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF2196F3),
                                        ),
                                      ),
                                      SizedBox(width: 150),
                                      Icon(Icons.arrow_forward_ios,
                                          color: Color(0xFF2196F3), size: 16),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 40),
                        // Made in India Logo
                        Text(
                          'Made In India',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[350],
                            letterSpacing: 1.1,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'All rights reserved HumorsTech Pvt. Ltd.',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 12,
                            color: Colors.grey[400],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              // Bottom "Slide to start test" button
              _buildSlideButton(),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for meal items
  Widget _buildMealItem(BuildContext context,
      {required IconData icon,
        required String title,
        required String quantity,
        required String calories}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white.withOpacity(0.7),
            child: Icon(icon, color: Colors.grey[700], size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Text(
                      quantity,
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.info_outline,
                      color: Colors.grey[500],
                      size: 14,
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            calories,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget for the static slider button
  Widget _buildSlideButton() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        width: 250,
        height: 55,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(30),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Slider Text
            Text(
              'Slide to start test',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
            ),
            // Slider "button"
            Align(
              alignment: Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.all(4),
                width: 47,
                height: 47,
                decoration: const BoxDecoration(
                  color: Color(0xFF2196F3),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

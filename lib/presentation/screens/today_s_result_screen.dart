import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';

class TodaySResultScreen extends StatelessWidget {
  const TodaySResultScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            color: Colors.white,
          ),

          // Human body background image
          Positioned(
            right: -20,
            top: 100,
            bottom: 100,
            child: Image.asset(
              'assets/body.png',
              fit: BoxFit.contain,
              alignment: Alignment.centerRight,
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 22.0, vertical: 46.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Today's Result Title
                  const Text(
                    "Today's Result",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Completed status
                  Row(
                    children: const [
                      Icon(Icons.check_circle, color: Colors.green, size: 16),
                      SizedBox(width: 8),
                      Text(
                        'Completed',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '05 Jul, 12:30pm',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 100),

                  // Gut Fermentation Metabolism Card
                  Container(
                    width: MediaQuery.of(context).size.width * 0.55,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.15),
                          spreadRadius: 0,
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Gut Fermentation\nMetabolism',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 22),
                        const Text(
                          'Absorptive\nMetabolism Score',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 15,
                            color: Colors.grey,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '97%',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const Divider(height: 24, thickness: 0.5, color: Color(0xFFE0E0E0)),
                        const Text(
                          'Fermentative\nMetabolism Score',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 11,
                            color: Colors.grey,
                            height: 1.3,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          '3%',
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE8F5E9),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Text(
                                'Good',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF4CAF50),
                                ),
                              ),
                            ),
                            const Spacer(),
                            const Icon(Icons.show_chart, color: Colors.grey, size: 22),
                            const SizedBox(width: 12),
                            const Icon(Icons.info_outline, color: Colors.grey, size: 22),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Spacer to push bottom elements down
                  const Spacer(),

                  // Bottom navigation buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.chevron_left, color: Colors.grey, size: 28),
                      ),

// diff
                      // --- START OF CHANGES ---
                      // Combined container for all 3 icons
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6), // Padding for the whole silver box
                        decoration: BoxDecoration(
                          color: const Color(0xFFE0E0E0), // Light grey/silver background
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            // "Selected" Gut Icon Button
                            Container(
                              decoration: const BoxDecoration(
                                color: Color(0xFFE3F2FD), // Light blue background
                                shape: BoxShape.circle,
                              ),
                              // Adding constraints to make the tappable area reasonable
                              child: IconButton(
                                onPressed: () {},
                                icon: const Icon(FeatherIcons.droplet, color: Color(0xFF2196F3), size: 20),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                              ),
                            ),
                            const SizedBox(width: 6),

                            // "Unselected" Icon 1
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.circle_outlined, color: Colors.white, size: 20),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                            ),
                            const SizedBox(width: 6),

                            // "Unselected" Icon 2
                            IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.favorite_border, color: Colors.white, size: 20),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                            ),
                          ],
                        ),
                      ),
                      // --- END OF CHANGES ---
// endiff

                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.chevron_right, color: Colors.grey, size: 24),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // View Test Result button
                  Center(
                    child: TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            'View test result',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2196F3),
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(Icons.arrow_forward_ios, color: Color(0xFF2196F3), size: 14),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
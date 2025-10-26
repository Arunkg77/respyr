import 'package:flutter/material.dart';

class DietPlanStrategyScreen extends StatelessWidget {
  const DietPlanStrategyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Light grey background
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 1,
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  const Text(
                    'Diet Plan Strategy',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        'As per',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            color: Colors.grey[600]),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.person_outline,
                          color: Color(0xFF2196F3), size: 18),
                      const SizedBox(width: 4),
                      const Text(
                        'Dt. Manoranjan',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Updated 05 Jul, 12:30pm',
                    style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: Colors.grey[500]),
                  ),
                  const SizedBox(height: 24),

// diff
                  // --- START OF CHANGES ---
                  // New silver card for 2-Week Plan and Daily Target
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      color: Colors.white, // Silver background
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 2-Week Plan
                        Row(
                          children: const [
                            Text(
                              '2-Week Plan',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Spacer(),
                            Text(
                              '05 July - 19 July',
                              style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  color: Colors.grey),
                            ),
                          ],
                        ),
                        TextButton(
                          onPressed: () {},
                          style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              alignment: Alignment.centerLeft),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Text(
                                'View all plans',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFF2196F3),
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(Icons.arrow_forward_ios,
                                  color: Color(0xFF2196F3), size: 14),
                            ],
                          ),
                        ),
                        const Divider(),
                        const SizedBox(height: 16),

                        // Daily Target
                        _buildSectionHeader(
                            Icons.track_changes_outlined, 'Daily Target'),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            _buildMetric('Calories', '1500', 'kcal/day'),
                            _buildMetric('Protein', '70', 'gram/day'),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            _buildMetric('Fiber', '>25', 'gram/day'),
                            _buildMetric('Water', '3', 'liters/day'),
                          ],
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                  // --- END OF CHANGES ---

                  // Goal and Approach are now on the main white card
                  const SizedBox(height: 16),

// endiff
                  const SizedBox(height: 16),
                  _buildSectionHeader(Icons.flag_outlined, 'Goal'),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Text(
                        'Weight Loss',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            fontWeight: FontWeight.w500),
                      ),
                      Container(
                        height: 16,
                        width: 1,
                        color: Colors.grey,
                        margin: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      const Text(
                        'PCOS Management',
                        style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 14,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(),

                  // Approach
                  const SizedBox(height: 16),
                  _buildSectionHeader(Icons.explore_outlined, 'Approach'),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10.0,
                    runSpacing: 10.0,
                    children: [
// diff
                      _buildApproachChip('Low GI'),
                      _buildApproachChip('High Protein'),
                      _buildApproachChip('Balanced Fiber'),
                      _buildApproachChip('Calorie Deficit'),
// endiff
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 12),

                  // View Diet Plan Button
                  Center(
                    child: TextButton(
                      onPressed: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            'View diet plan',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF2196F3),
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward_ios,
                              color: Color(0xFF2196F3), size: 16),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Helper widget for section headers
  Widget _buildSectionHeader(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: Color(0xFF2196F3), size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }

  // Helper widget for metric display
  Widget _buildMetric(String title, String value, String unit) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
                fontFamily: 'Poppins', fontSize: 14, color: Colors.grey[600]),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            unit,
            style: TextStyle(
                fontFamily: 'Poppins', fontSize: 13, color: Colors.grey[500]),
          ),
        ],
      ),
    );
  }

  // Helper widget for approach chips
  Widget _buildApproachChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
// diff
        color: Colors.grey[400], // Back to silver, as it's on the white card
// endiff
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Colors.grey[800],
        ),
      ),
    );
  }
}
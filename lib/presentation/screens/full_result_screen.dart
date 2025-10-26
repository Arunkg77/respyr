// lib/presentation/screens/full_result_screen.dart

import 'package:flutter/material.dart';

import 'dashboard_screen.dart';

class FullResultScreen extends StatelessWidget {
  const FullResultScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Using a light grey background color to match the screenshot's card-based UI
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildSearchBar(),
            const SizedBox(height: 16),
            _buildTopStats(),
            const SizedBox(height: 16),
            _buildBarChartCard(),
            const SizedBox(height: 16),
            _buildEmployeeAnalyticsCard(),
            const SizedBox(height: 16),
            _buildNextLogCard(),
            const SizedBox(height: 16),
            _buildGenderAgeCard(),
            const SizedBox(height: 16),
            _buildGroundedEmployeesCard(),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BUILDER METHODS ---

  /// Builds the top header with menu, title, and profile avatar
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Icon(Icons.menu, size: 30),
        const Column(
          children: [
            Text(
              'Ruku Hospital',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'First floor OPD',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
        const CircleAvatar(
          backgroundColor: Colors.green,
          // Placeholder for the profile image in the screenshot
          child: Icon(Icons.person, color: Colors.white),
        ),
      ],
    );
  }

  /// Builds the search bar
  Widget _buildSearchBar() {
    return TextField(
      decoration: InputDecoration(
        hintText: 'Search `Rajnikanth`',
        prefixIcon: const Icon(Icons.search, color: Colors.blue),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 14.0),
      ),
    );
  }

  /// Builds the two top stat boxes ("2" and "34")
  Widget _buildTopStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            title: '2',
            subtitle: 'Tests Today',
            color: Colors.blue,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard(
            title: '34',
            subtitle: 'Tests Taken',
            color: Colors.grey.shade400,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  /// Placeholder for the bar chart card
  Widget _buildBarChartCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Test Tally',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: 'Concerns',
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: ['Concerns']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (val) {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Placeholder for the bar chart
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Text(
                  'Bar Chart Placeholder',
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Builds the "Employees Test Analytics" card with the gauge
  Widget _buildEmployeeAnalyticsCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Employees Test Analytics',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Recent updates for view employees',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            Center(
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: 'Overall score',
                  icon: const Icon(Icons.keyboard_arrow_down),
                  items: ['Overall score']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) {},
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Gauge Chart Representation
            Center(
              child: SizedBox(
                width: 180,
                height: 180,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Background track
                    CircularProgressIndicator(
                      value: 1.0,
                      strokeWidth: 15,
                      backgroundColor: Colors.grey.shade200,
                      color: Colors.red.shade100, // Fallback color
                    ),
                    // Segmented Progress
                    // This is a simplified representation. A real gauge chart
                    // would use custom painters or a charting library.
                    CircularProgressIndicator(
                      value: 0.75, // Represents 75
                      strokeWidth: 15,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.green.shade400),
                    ),
                    CircularProgressIndicator(
                      value: 0.50, // Represents 50
                      strokeWidth: 15,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.yellow.shade600),
                    ),
                    CircularProgressIndicator(
                      value: 0.25, // Represents 25
                      strokeWidth: 15,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.red.shade400),
                    ),
                    // Center Text
                    Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '24 Jan 2025',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                          const Text(
                            '75',
                            style: TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Latest score',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Legend
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLegendItem(Colors.green, 'Good'),
                _buildLegendItem(Colors.yellow.shade600, 'Fair'),
                _buildLegendItem(Colors.red, 'Poor'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegendItem(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }

  /// Builds the "Next log" card with a list of employees
  Widget _buildNextLogCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Next log',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  'See all',
                  style: TextStyle(fontSize: 12, color: Colors.blue.shade700),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Static list of log items
            _buildLogItem('Anvesh kumar', 'Feb 21, 5:00 pm', '98%', Colors.green),
            _buildLogItem('Anvesh kumar', 'Feb 21, 5:00 pm', '68%', Colors.yellow.shade700),
            _buildLogItem('Anvesh kumar', 'Feb 21, 5:00 pm', '78%', Colors.yellow.shade700),
            _buildLogItem('Anvesh kumar', 'Feb 21, 5:00 pm', '78%', Colors.yellow.shade700),
            _buildLogItem('Anvesh kumar', 'Feb 21, 5:00 pm', '78%', Colors.yellow.shade700),
          ],
        ),
      ),
    );
  }

  Widget _buildLogItem(String name, String time, String score, Color dotColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundColor: Color(0xFFE8EAF6),
            child: Icon(Icons.person, size: 20, color: Color(0xFF7986CB)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                ),
                Text(
                  time,
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: dotColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            score,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }

  /// Placeholder for the "Gender & Age Wise Score Analytics" card
  Widget _buildGenderAgeCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Age & Gender Wise Score Analytics', // Shortened title
            style: TextStyle(
              fontFamily: 'Poppins',
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 15),
          // --- FIX FOR DROPDOWN OVERFLOW ---
          Row(
            children: [
              Expanded( // This dropdown is expanded
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: 'Glucose Metabolism Score',
                      icon: const Icon(Icons.keyboard_arrow_down),
                      isExpanded: true, // OK because parent is Expanded
                      style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          color: Colors.black),
                      items: <String>[
                        'Glucose Metabolism Score',
                        'Fat Metabolism Score'
                      ].map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value, overflow: TextOverflow.ellipsis),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        // TODO: Implement dropdown logic
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded( // <-- WRAPPED IN EXPANDED
                child: Container( // This dropdown is NOW expanded
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: 'Good',
                      icon: const Icon(Icons.keyboard_arrow_down),
                      isExpanded: true, // <-- NOW OK
                      style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          color: Colors.black),
                      items: <String>['Good', 'Fair', 'Poor']
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        // TODO: Implement dropdown logic
                      },
                    ),
                  ),
                ),
              ),
            ],
          ),
          // --- END OF FIX ---
          const SizedBox(height: 15),
          SizedBox(
            height: 200, // Fixed height for the horizontal bar chart
            child: Row(
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text('18-24 yrs',
                        style: TextStyle(fontSize: 10, color: Colors.grey[600])),
                    Text('25-32 yrs',
                        style: TextStyle(fontSize: 10, color: Colors.grey[600])),
                    Text('33-40 yrs',
                        style: TextStyle(fontSize: 10, color: Colors.grey[600])),
                    Text('40-50 yrs',
                        style: TextStyle(fontSize: 10, color: Colors.grey[600])),
                    Text('50+ yrs',
                        style: TextStyle(fontSize: 10, color: Colors.grey[600])),
                  ],
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: HorizontalBarChart(
                    data: [
                      HorizontalBarData(
                        maleValue: 8,
                        femaleValue: 12,
                        maleColor: Colors.orange[400]!,
                        femaleColor: Colors.deepPurple[400]!,
                      ),
                      HorizontalBarData(
                        maleValue: 10,
                        femaleValue: 8,
                        maleColor: Colors.orange[400]!,
                        femaleColor: Colors.deepPurple[400]!,
                      ),
                      HorizontalBarData(
                        maleValue: 12,
                        femaleValue: 6,
                        maleColor: Colors.orange[400]!,
                        femaleColor: Colors.deepPurple[400]!,
                      ),
                      HorizontalBarData(
                        maleValue: 5,
                        femaleValue: 10,
                        maleColor: Colors.orange[400]!,
                        femaleColor: Colors.deepPurple[400]!,
                      ),
                      HorizontalBarData(
                        maleValue: 7,
                        femaleValue: 7,
                        maleColor: Colors.orange[400]!,
                        femaleColor: Colors.deepPurple[400]!,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 15),

        ],
      ),
    );
  }


  /// Builds the final "Employees Grounded" card
  Widget _buildGroundedEmployeesCard() {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.blue.shade100.withOpacity(0.5),
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  '75',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                Text(
                  'Employees Grounded',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Total Employees',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.group,
            size: 40,
            color: Colors.blue.shade700,
          )
        ],
      ),
    );
  }
}
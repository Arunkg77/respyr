import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart'; // Make sure you have fl_chart in your pubspec.yaml

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Light grey background
      body: SafeArea(
        child: Row(
          children: [
            // Left Sidebar
            _buildSidebar(context),

            // Main Content Area
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Bar
                    _buildTopBar(),
                    const SizedBox(height: 20),

                    // ✅ Two Column Layout with 60% - 40%
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // LEFT COLUMN (60%)
                        Expanded(
                          flex: 6,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildTestTokenCard(),
                              const SizedBox(height: 20),
                              _buildCombinedAnalyticsCard(),
                            ],
                          ),
                        ),

                        const SizedBox(width: 20),

                        // RIGHT COLUMN (40%)
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildScoreAnalyticsCard(),
                              const SizedBox(height: 20),
                              _buildBottomInfoCards(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );


  }

  // --- Helper Widgets for Sections ---

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 250, // Fixed width for sidebar
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            blurRadius: 5,
            offset: Offset(2, 0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            // --- FIX FOR SIDEBAR OVERFLOW ---
            child: Row(
              children: [
                // Make sure you have this image in 'assets/respylogo.png'
                Image.asset(
                  'assets/respylogo.png',
                  height: 22,
                  errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.biotech, size: 10, color: Colors.blue), // Placeholder
                ),
                const SizedBox(width: 1),
                Flexible( // Wrapped text in Flexible
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      const Text(
                        'respyr',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'CLINIC',
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2196F3),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            // --- END OF FIX ---
          ),
          const SizedBox(height: 30),
          _buildSidebarItem(
            icon: Icons.dashboard_outlined,
            label: 'Dashboard',
            isSelected: true,
            onTap: () {},
          ),
          _buildSidebarItem(
            icon: Icons.history,
            label: 'Test History',
            isSelected: false,
            onTap: () {},
          ),
          const Spacer(), // Pushes export data to bottom
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildSidebarItem(
                  icon: Icons.upload_file_outlined,
                  label: 'Export Data',
                  isSelected: false,
                  onTap: () {},
                ),
                const SizedBox(height: 20),
                Text(
                  'All rights reserved HumorsTech Pvt. Ltd.',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 10,
                    color: Colors.grey[500],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE3F2FD) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(
                icon,
                color: isSelected ? const Color(0xFF2196F3) : Colors.grey[700],
                size: 20,
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color:
                  isSelected ? const Color(0xFF2196F3) : Colors.grey[700],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Row(
            children: [
              const Icon(Icons.location_on_outlined,
                  color: Colors.grey, size: 20),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Adarsh Clinic',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    'First floor',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          flex: 3,
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: const TextField(
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.grey),
                hintText: 'Search \'Rajnikhanth\'',
                hintStyle: TextStyle(fontFamily: 'Poppins', color: Colors.grey),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 11), // Adjusted
              ),
              style: TextStyle(fontFamily: 'Poppins', fontSize: 14),
            ),
          ),
        ),
        const SizedBox(width: 20),
        const CircleAvatar(
          radius: 20,
          backgroundColor: Colors.white,
          child: Icon(Icons.person_outline, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _buildTestTokenCard() {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Test Token',
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  'One week',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 12,
                    color: Colors.grey[700],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2FD),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: const [
                    Text(
                      '2',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2196F3),
                      ),
                    ),
                    Text(
                      'MAY',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 12,
                        color: Color(0xFF2196F3),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '34',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'test token',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Expanded(
                child: SizedBox(
                  height: 100, // Fixed height for the bar chart
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceBetween,
                      maxY: 60,
                      barTouchData: BarTouchData(enabled: false),
                      // --- FIX for fl_chart version 1.1.1 API ---
                      titlesData: FlTitlesData(
                        show: true,
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 30,
                            // This is the correct parameter for v1.1.1
                            getTitlesWidget: (value, meta) {
                              String text;
                              switch (value.toInt()) {
                                case 0: text = '1 May'; break;
                                case 1: text = '2 May'; break;
                                case 2: text = '3 May'; break;
                                case 3: text = '4 May'; break;
                                case 4: text = '5 May'; break;
                                default: text = '';
                              }
                              return SideTitleWidget( // Correct widget
                                // axisSide: meta.axisSide, // REMOVED: This parameter doesn't exist in 1.1.1
                                  space: 4,
                                  axisSide: meta.axisSide,
                                  child: Text(text, style: TextStyle(fontSize: 10, color: Colors.grey[600]))
                              );
                            },
                          ),
                        ),
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 28,
                            // This is the correct parameter for v1.1.1
                            getTitlesWidget: (value, meta) {
                              if (value == 0 || value == 20 || value == 40 || value == 60) {
                                return SideTitleWidget( // Correct widget
                                  // axisSide: meta.axisSide, // REMOVED
                                    space: 4,
                                    axisSide: meta.axisSide,
                                    child: Text(value.toInt().toString(), style: const TextStyle(fontSize: 10, color: Colors.grey))
                                );
                              }
                              return Container();
                            },
                          ),
                        ),
                        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                      ),
                      // --- END OF FIX ---
                      borderData: FlBorderData(show: false),
                      barGroups: [
                        BarChartGroupData(x: 0, barRods: [
                          BarChartRodData(
                              toY: 30, color: Colors.blue[100], width: 10, borderRadius: BorderRadius.circular(3))
                        ]),
                        BarChartGroupData(x: 1, barRods: [
                          BarChartRodData(
                              toY: 50, color: Colors.blue[100], width: 10, borderRadius: BorderRadius.circular(3))
                        ]),
                        BarChartGroupData(x: 2, barRods: [
                          BarChartRodData(
                              toY: 20, color: Colors.blue[100], width: 10, borderRadius: BorderRadius.circular(3))
                        ]),
                        BarChartGroupData(x: 3, barRods: [
                          BarChartRodData(
                              toY: 40, color: Colors.blue[100], width: 10, borderRadius: BorderRadius.circular(3))
                        ]),
                        BarChartGroupData(x: 4, barRods: [
                          BarChartRodData(
                              toY: 55, color: Color(0xFF2196F3), width: 10, borderRadius: BorderRadius.circular(3))
                        ]),
                      ],
                      gridData: FlGridData(show: false),
                    ),
                  ),
                ),
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScoreAnalyticsCard() {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegend(Colors.orange[400]!, 'Male'),
              const SizedBox(width: 20),
              _buildLegend(Colors.deepPurple[400]!, 'Female'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(Color color, String text) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 5),
        Text(
          text,
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 12,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }

  // --- NEW COMBINED WIDGET ---
  Widget _buildCombinedAnalyticsCard() {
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ---------------- LEFT SIDE (60%) ----------------
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Test Analytics',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 15),

                // Dropdown
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[300]!),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: 'Fat Metabolism Score',
                      icon: const Icon(Icons.keyboard_arrow_down),
                      isExpanded: true,
                      style: const TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13,
                          color: Colors.black),
                      items: <String>[
                        'Fat Metabolism Score',
                        'Glucose Metabolism Score'
                      ].map((value) => DropdownMenuItem(
                        value: value,
                        child: Text(value),
                      )).toList(),
                      onChanged: (String? value) {},
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Pie Chart + Legend Row
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 150,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            PieChart(
                              PieChartData(
                                sectionsSpace: 2,
                                centerSpaceRadius: 50,
                                startDegreeOffset: 270,
                                sections: [
                                  PieChartSectionData(color: Colors.green, value: 50),
                                  PieChartSectionData(color: Colors.yellow, value: 20),
                                  PieChartSectionData(color: Colors.red, value: 30),
                                ],
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text('24 Apr 2025',
                                    style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 12,
                                        color: Colors.grey[700])),
                                const Text(
                                  '34',
                                  style: TextStyle(
                                      fontFamily: 'Poppins',
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold),
                                ),
                                Text('patients\ntaken test',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        fontFamily: 'Poppins',
                                        fontSize: 12,
                                        color: Colors.grey[700])),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildLegend(Colors.green, 'Good'),
                        const SizedBox(height: 8),
                        _buildLegend(Colors.yellow, 'Fair'),
                        const SizedBox(height: 8),
                        _buildLegend(Colors.red, 'Poor'),
                      ],
                    )
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: 20),

          // ---------------- RIGHT SIDE (40%) ----------------
          Expanded(
            flex: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Test log',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: Row(
                        children: const [
                          Text(
                            'See All',
                            style: TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 13,
                              color: Color(0xFF2196F3),
                            ),
                          ),
                          Icon(Icons.keyboard_arrow_right,
                              color: Color(0xFF2196F3), size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                _buildTestLogEntry(Icons.person_outline, 'Anush kumar', 'May 2, 12:05pm', 85, Colors.green),
                _buildTestLogEntry(Icons.person_outline, 'Haylie Baptista', 'May 2, 12:05pm', 65, Colors.red),
                _buildTestLogEntry(Icons.person_outline, 'Zaire Ekstrom', 'May 2, 12:05pm', 75, Colors.yellow),
                _buildTestLogEntry(Icons.person_outline, 'Makenna Donin', 'May 2, 12:05pm', 75, Colors.yellow),
                _buildTestLogEntry(Icons.person_outline, 'Brandon Herwitz', 'May 2, 12:05pm', 75, Colors.yellow),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTestLogEntry(IconData icon, String name, String date,
      int percentage, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey[200],
            child: Icon(icon, color: Colors.grey[600], size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  date,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 11,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '$percentage%',
            style: const TextStyle(
              fontFamily: 'Poppins',
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildBottomInfoCards() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F6FA), // main light background
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.12),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // LEFT SMALL CARD
          Container(
            width: 140, // set width to control size like the screenshot
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.15),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Last synced 12 min ago',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 10,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  '75',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Patients Onboarded',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 22),

          // RIGHT CONTENT (no card)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Last synced 12 min ago',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Progress Bar
                LayoutBuilder(
                  builder: (context, constraints) {
                    double ratio = 750 / 1000;
                    return Container(
                      width: constraints.maxWidth,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: FractionallySizedBox(
                          widthFactor: ratio,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 18),

                const Text(
                  '750/1000',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Total\nTest Taken',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 14,
                    height: 1.3,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Horizontal Bar Chart Widget (for Age & Gender Analytics)
class HorizontalBarChart extends StatelessWidget {
  final List<HorizontalBarData> data;

  const HorizontalBarChart({Key? key, required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Determine the maximum value across all male and female values for scaling
    double maxValue = 0;
    for (var d in data) {
      if (d.maleValue > maxValue) maxValue = d.maleValue;
      if (d.femaleValue > maxValue) maxValue = d.femaleValue;
    }
    // Add a small buffer to maxValue for better visual spacing
    maxValue = maxValue + (maxValue * 0.2); // Add 20% buffer

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: data.map((d) => _buildBarRow(d, maxValue)).toList(),
    );
  }

  Widget _buildBarRow(HorizontalBarData d, double maxValue) {
    return LayoutBuilder(builder: (context, constraints) {
      // Calculate width available for *one side* of the bar chart
      final double totalBarWidth = (constraints.maxWidth / 2) - 30; // 30 for text
      return Row(
        children: [
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                height: 12,
                width: (d.maleValue / maxValue) * totalBarWidth, // Scale width
                decoration: BoxDecoration(
                  color: d.maleColor,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          SizedBox(
            width: 40,
            child: Text(
              d.maleValue.toInt().toString(),
              style: TextStyle(fontSize: 10, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ),
          Container(
            width: 1,
            height: 15,
            color: Colors.grey[300],
          ),
          SizedBox(
            width: 40,
            child: Text(
              d.femaleValue.toInt().toString(),
              style: TextStyle(fontSize: 10, color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                height: 12,
                width: (d.femaleValue / maxValue) * totalBarWidth, // Scale width
                decoration: BoxDecoration(
                  color: d.femaleColor,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}

class HorizontalBarData {
  final double maleValue;
  final double femaleValue;
  final Color maleColor;
  final Color femaleColor;

  HorizontalBarData({
    required this.maleValue,
    required this.femaleValue,
    required this.maleColor,
    required this.femaleColor,
  });
}
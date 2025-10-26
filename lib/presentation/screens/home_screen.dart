import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.orange.shade400,
              Colors.deepOrange.shade600,
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Header Section
              const Text(
                'Welcome Back!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Choose your destination',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
              const SizedBox(height: 40),

              // Menu Cards
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: ListView(
                      children: [
// diff
                        // --- START OF NEW BUTTONS ---
                        _buildMenuCard(
                          context,
                          icon: Icons.dashboard_outlined,
                          title: 'Dashboard',
                          subtitle: 'View clinic analytics',
                          color: Colors.purple,
                          route: '/dashboard', // New route for Dashboard
                        ),
                        const SizedBox(height: 16),
                        _buildMenuCard(
                          context,
                          icon: Icons.receipt_long,
                          title: 'Full Result',
                          subtitle: 'Detailed patient results',
                          color: Colors.pink,
                          route: '/placeholder', // Placeholder for Full Result
                        ),
                        const SizedBox(height: 16),
                        // --- END OF NEW BUTTONS ---
// endiff
                        _buildMenuCard(
                          context,
                          icon: Icons.breakfast_dining,
                          title: 'Breakfast',
                          subtitle: 'Start your day right',
                          color: Colors.amber,
                          route: '/breakfast',
                        ),
                        const SizedBox(height: 16),
                        _buildMenuCard(
                          context,
                          icon: Icons.assessment,
                          title: "Today's Result",
                          subtitle: 'Check your progress',
                          color: Colors.blue,
                          route: '/today_s_result',
                        ),
                        const SizedBox(height: 16),
                        _buildMenuCard(
                          context,
                          icon: Icons.list_alt,
                          title: 'Diet Plan Strategy',
                          subtitle: 'View your 2-week plan',
                          color: Colors.green,
                          route: '/diet_plan',
                        ),
                        const SizedBox(height: 16),
                        _buildMenuCard(
                          context,
                          icon: Icons.person_pin,
                          title: 'Your Consultant',
                          subtitle: 'Message Dt. Manoranjan',
                          color: Colors.purple,
                          route: '/consultant',
                        ),
                        const SizedBox(height: 16),
                        _buildMenuCard(
                          context,
                          icon: Icons.wb_sunny_outlined,
                          title: 'Mid-morning',
                          subtitle: 'Your next meal',
                          color: Colors.teal,
                          route: '/mid_morning',
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required Color color,
        required String route,
      }) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 30,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                color: Colors.grey.shade400,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
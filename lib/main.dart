import 'package:flutter/material.dart';
import 'package:respyr/presentation/screens/breakfast_screen.dart';
import 'package:respyr/presentation/screens/home_screen.dart';
import 'package:respyr/presentation/screens/today_s_result_screen.dart';
import 'package:respyr/presentation/screens/diet_plan_strategy_screen.dart';
import 'package:respyr/presentation/screens/consultant_screen.dart';
import 'package:respyr/presentation/screens/mid_morning_screen.dart';
import 'package:respyr/presentation/screens/full_result_screen.dart'; // <-- IMPORT NEW SCREEN// diff
import 'package:respyr/presentation/screens/dashboard_screen.dart'; // <-- ADD THIS IMPORT
// endiff

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Respyr App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/breakfast': (context) => const BreakfastScreen(),
        '/today_s_result': (context) => const TodaySResultScreen(),
        '/diet_plan': (context) => const DietPlanStrategyScreen(),
        '/consultant': (context) => const ConsultantScreen(),
        '/mid_morning': (context) => const MidMorningScreen(),
// diff
        '/dashboard': (context) => const DashboardScreen(), // <-- ADD THIS ROUTE
// endiff
           '/placeholder': (context) => const FullResultScreen(), // <-- USE NEW SCREEN      },

  },
    );
}}
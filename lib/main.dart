import 'package:flutter/material.dart';
import 'screens/dashboard/dashboard_page.dart';

void main() {
  runApp(const FinTechApp());
}

class FinTechApp extends StatelessWidget {
  const FinTechApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinTech App',

      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: false),

      home: const DashboardPage(),
    );
  }
}

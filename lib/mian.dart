import 'package:flutter/material.dart';
import 'screens/main_navigation.dart';

void main() {
  runApp(const HydraulicApp());
}

class HydraulicApp extends StatelessWidget {
  const HydraulicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hydraulic Calculator',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: MainNavigation(),
    );
  }
}
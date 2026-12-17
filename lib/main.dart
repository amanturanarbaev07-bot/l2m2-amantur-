import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/screens/home_screen.dart';

void main() {
  runApp(const BazarchikApp());
}

class BazarchikApp extends StatelessWidget {
  const BazarchikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bazarchik',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: AppColors.accent,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const HomeScreen(),
    );
  }
}

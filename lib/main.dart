import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';
import 'package:l2m2/screens/home/home_screen.dart';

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
          inputDecorationTheme: InputDecorationTheme(
              filled: true,
              floatingLabelBehavior: FloatingLabelBehavior.auto,
              fillColor: AppColors.backgroundForText,
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.milkDark)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide(color: AppColors.accent)))),
      home: const HomeScreen(),
    );
  }
}

import 'package:flutter/material.dart';

class PromoSlide extends StatelessWidget {
  final String title;
  final String description;
  final String text;
  final Color color;

  const PromoSlide({
    super.key,
    required this.title,
    required this.description,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(description, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 10),
          Text(text, style: const TextStyle(fontSize: 14, color: Colors.white)),
        ],
      ),
    );
  }
}

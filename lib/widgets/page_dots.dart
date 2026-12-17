import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';

class PageDots extends StatelessWidget {
  const PageDots({super.key, required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      for (var i = 0; i < count; i++)
        AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          margin: const EdgeInsets.all(4),
          width: i == current ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: i == current ? AppColors.accent : AppColors.grey,
            borderRadius: BorderRadius.circular(4),
          ),
        )
    ]);
  }
}

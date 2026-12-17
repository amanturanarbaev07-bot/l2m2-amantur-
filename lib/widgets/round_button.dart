
import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';

class RoundButton extends StatelessWidget {
  const RoundButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: const CircleBorder(),
          side: const BorderSide(
            color: AppColors.accent,
            width: 2,
          ),
        ),
        child: Icon(
          icon,
          color: AppColors.accent,
        ),
      ),
    );
  }
}

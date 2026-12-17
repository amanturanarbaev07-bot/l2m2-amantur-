import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';

class QuantityCounter extends StatefulWidget {
  const QuantityCounter({
    super.key,
    required this.onChanged,
  });

  final ValueChanged<int> onChanged;

  @override
  State<QuantityCounter> createState() => _QuantityCounterState();
}

class _QuantityCounterState extends State<QuantityCounter> {
  int quantity = 1;

  void _add() {
    setState(() {
      quantity++;
    });

    widget.onChanged(quantity);
  }

  void _remove() {
    if (quantity > 1) {
      setState(() {
        quantity--;
      });

      widget.onChanged(quantity);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: _remove,
          icon: const Icon(Icons.remove),
          color: AppColors.accent,
        ),
        Text(
          '$quantity',
          style: const TextStyle(
            fontSize: 20,
            color: AppColors.text,
          ),
        ),
        IconButton(
          onPressed: _add,
          icon: const Icon(Icons.add),
          color: AppColors.accent,
        ),
      ],
    );
  }
}
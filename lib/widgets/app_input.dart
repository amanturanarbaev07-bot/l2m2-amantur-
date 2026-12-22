import 'package:flutter/material.dart';
import 'package:l2m2/theme/app_colors.dart';

class AppInput extends StatefulWidget {
  final String label;
  final IconData icon;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final bool isPassword;
  final String? hintText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;

  const AppInput(
      {super.key,
      required this.label,
      required this.icon,
      required this.controller,
      this.validator,
      this.isPassword = false,
      this.hintText,
      this.suffixIcon,
      this.prefixIcon});

  @override
  State<AppInput> createState() => _AppInputState();
}

class _AppInputState extends State<AppInput> {
  bool _hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
      ),
      child: TextFormField(
        controller: widget.controller,
        validator: widget.validator,
        obscureText: widget.isPassword && _hidePassword,
        decoration: InputDecoration(
            hintText: widget.hintText,
            labelText: widget.label,
            prefixIcon: widget.prefixIcon ?? Icon(widget.icon),
            suffixIcon: widget.isPassword
                ? IconButton(
                    icon: Icon(
                      _hidePassword ? Icons.visibility_off : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _hidePassword = !_hidePassword;
                      });
                    },
                  )
                : widget.suffixIcon,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
            filled: true,
            fillColor: AppColors.text),
      ),
    );
  }
}

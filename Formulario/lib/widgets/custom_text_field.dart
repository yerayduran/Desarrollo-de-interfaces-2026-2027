import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.obscureText = false,
    this.icon,
    this.validator,
    this.border = const UnderlineInputBorder(),
  });

  final String label;
  final TextEditingController controller;
  final bool obscureText;
  final IconData? icon;
  final String? Function(String?)? validator;
  final InputBorder border;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon != null ? Icon(icon) : null,
        border: border,
        enabledBorder: border,
        focusedBorder: border is UnderlineInputBorder
            ? const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF2E8B78), width: 2),
        )
            : border,
      ),
    );
  }
}
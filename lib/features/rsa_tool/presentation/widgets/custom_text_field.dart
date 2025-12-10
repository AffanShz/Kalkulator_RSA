import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final bool numericOnly;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    this.numericOnly = true,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: numericOnly ? TextInputType.number : TextInputType.text,
      inputFormatters: numericOnly
          ? [FilteringTextInputFormatter.digitsOnly]
          : [],
      decoration: InputDecoration(labelText: label),
    );
  }
}

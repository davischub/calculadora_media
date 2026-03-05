import 'package:flutter/material.dart';

class InputTexto extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;

  const InputTexto(this.label, this.hint, {super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(),
      ),
    );
  }
}
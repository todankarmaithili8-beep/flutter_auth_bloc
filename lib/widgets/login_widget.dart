import 'package:flutter/material.dart';
import 'package:login_bloc/screens/login_screen.dart';

class LoginWidget extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final String hint;

  const LoginWidget({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: const OutlineInputBorder(),
      ),
    );
  }
}

import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final String label;
  final String hint;
  final bool obScure;
  final String? Function(String?) validator;

  const new({super.key, required this.controller, required this.prefixIcon, this.suffixIcon, required this.label, required this.hint, this.obScure = false, required this.validator});



  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obScure,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(prefixIcon),
        suffixIcon: Icon(suffixIcon),
        border: OutlineInputBorder()
      ),
    );
  }
}
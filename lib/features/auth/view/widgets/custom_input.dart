import 'package:flutter/material.dart';

class CustomInput extends StatelessWidget {
  const CustomInput({
    super.key,
    required this.hint,
    required this.icon,
    required this.controller,
    this.isObscure = false,
  });

  final String? hint;
  final IconData icon;
  final bool isObscure;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (val) {
        if (val!.trim().isEmpty) {
          return "Field is missing";
        }
        return null;
      },
      obscureText: isObscure,
      controller: controller,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        fillColor: Color(0xff1c1b1b),
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.white),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Color(0xff464554), width: 1),
        ),
      ),
    );
  }
}

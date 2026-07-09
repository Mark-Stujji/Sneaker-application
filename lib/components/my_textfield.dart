import 'package:flutter/material.dart';
class MyTextfield extends StatelessWidget {

  final controller;
  final String hintText;
  final bool obscureText;

  const MyTextfield({super.key,
  required this.controller,
  required this.hintText,
  required this.obscureText});

  @override
  Widget build(BuildContext context) {
    return TextField(
        controller: controller,
        obscureText: obscureText,
        decoration: InputDecoration(
          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
          ),
          focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: const Color(0xFF1E7A2F),)
          ),
          fillColor: Colors.grey[200],
          filled: true,
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.grey,fontSize: 14)
        ),
      );

  }
}

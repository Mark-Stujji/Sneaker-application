import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';


class GoogleButton extends StatelessWidget {
  final VoidCallback onTap;
  const GoogleButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Image.asset("lib/images/google.jpg", width: 30, height: 30),
      ),
    );
  }
}

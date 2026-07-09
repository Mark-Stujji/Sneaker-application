import 'dart:ui';

import 'package:flutter/material.dart';
class MyButton extends StatefulWidget {
  final VoidCallback onTap;
  const MyButton({super.key,
  required this.onTap});

  @override
  State<MyButton> createState() => _MyButtonState();
}

class _MyButtonState extends State<MyButton> {
  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(horizontal: 25),
        decoration: BoxDecoration(color: Colors.black,
        borderRadius: BorderRadius.circular(12)),

        width: double.infinity,

        child: Center(
          child: Text("Sign In",
            style: TextStyle(
                color: Colors.white,
                fontSize: 15,
               ),),
        ),
      ),
    );

  }
}

import 'package:flutter/material.dart';
class FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;

  const FilterButton({super.key,
  required this.label,
  required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding:EdgeInsets.symmetric(horizontal: 16,vertical: 10),
      decoration: BoxDecoration(
        color: isSelected? Color(0xFF1E7A2F): Colors.white,
        borderRadius: BorderRadius.circular(40),
        border:Border.all(color: Colors.grey),
        

      ),
      child: Text(label,style: TextStyle(
        color: isSelected? Colors.white :Colors.orange,
        fontWeight:FontWeight.bold,

      ),),
    );
  }
}

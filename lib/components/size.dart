import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product_model.dart';
import '../models/shoes.dart';

final List<String> availableSizes = [
  "35","36","37","38","39","40","41","42","43","44","45",
];

void showSizeDialog(BuildContext context, Product product) {
  String? tempSelectedSize;

  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setDialogState) {
          return AlertDialog(
            title: Text("Select Your Size"),
            content: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: availableSizes.map((size) {
                bool isSelected = tempSelectedSize == size;
                return GestureDetector(
                  onTap: () {
                    setDialogState(() {
                      tempSelectedSize = size;
                    });
                  },
                  child: Container(
                    width: 50,
                    height: 50,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? Color(0xFF1E7A2F) : Colors.grey[200],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected ? Color(0xFF1E7A2F) : Colors.grey,
                      ),
                    ),
                    child: Text(
                      size,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            actions: [
              ElevatedButton(
                onPressed: tempSelectedSize == null
                    ? null
                    : () {
                  context.read<Shoes>().addToCart(
                    product.copyWith(size: tempSelectedSize),
                  );
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "${product.name} (Size $tempSelectedSize) added to cart!",
                      ),
                      backgroundColor: Color(0xFF1E7A2F),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF1E7A2F),
                ),
                child: Text("Confirm", style: TextStyle(color: Colors.white)),
              ),
            ],
          );
        },
      );
    },
  );
}
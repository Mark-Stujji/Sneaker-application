import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../cart_page.dart';
import '../models/product_model.dart';
import '../models/shoes.dart';
import 'size.dart';
import 'detail_sneaker.dart';
class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key,
  required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => DetailSneaker(product: product),));
      },
      child: Container(
        decoration:  BoxDecoration(
      color: Colors.grey[100],   //  background color
        borderRadius: BorderRadius.circular(12),
      ),
        child: Column(
          children: [
            Expanded(
              child: Image.asset(
                product.images[0],  //  shows 1st image
                fit: BoxFit.cover,
                width: double.infinity,
      
              ),
            ),
            Text(
              product.name,
              maxLines: 1,style: TextStyle(
              color: Colors.black,
      
              overflow: TextOverflow.ellipsis,
              fontWeight: FontWeight.bold,
            ),
            ),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("KSH ${product.price}",
                  style: TextStyle(color: Color(0xFF1E7A2F)),),
      
                GestureDetector(
      
                  onTap: (){
                    showSizeDialog(context,product);
                    //add the item to cart
                  },
                  child: Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
      
              ],
            ),
            Text(
              product.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.grey,
                fontSize: 11,
              ),
            ),
      
          ],
        ),
      ),
    );
  }
}

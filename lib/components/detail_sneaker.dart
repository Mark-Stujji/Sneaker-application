import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'size.dart';
 // ← new import, adjust path if your utils folder is elsewhere

class DetailSneaker extends StatefulWidget {
  final Product product;

  const DetailSneaker({super.key, required this.product});

  @override
  State<DetailSneaker> createState() => _DetailSneakerState();
}

class _DetailSneakerState extends State<DetailSneaker> {
  int selectedImageIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.name)),
      body: Column(
        children: [
          // ── Image Carousel ──
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.4,
            child: PageView.builder(
              itemCount: widget.product.images.length,
              onPageChanged: (index) {
                setState(() {
                  selectedImageIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return InteractiveViewer(
                  minScale: 1.0,
                  maxScale: 4.0,
                  child: Image.asset(
                    widget.product.images[index],
                    fit: BoxFit.contain,
                  ),
                );
              },
            ),
          ),

          // ── Description ──
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              widget.product.description,
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ),
        ],
      ),

      // ── Bottom Bar (price + Add to Cart) ──
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, -2)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "KSH ${widget.product.price}",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E7A2F),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                showSizeDialog(context, widget.product);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1E7A2F),
              ),
              child: Text("Add to Cart", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
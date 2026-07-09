import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'databases/firestore.dart';
import 'models/product_model.dart';
import 'models/shoes.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  final nameController = TextEditingController();

  //added to help send itemscleared in cart to firestore db
  final Firestore firestoreService = Firestore();

  // ── Show Payment Dialog ──
  void showPaymentDialog(BuildContext context, List<Product> cartItems, double total) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Complete Payment"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Enter your name",
                ),
              ),
              SizedBox(height: 12),
              Text("Till Number: 4239314", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Amount: KSH ${total.toStringAsFixed(0)}", style: TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                await saveOrderToFirestore(cartItems, total);
                sendOrderToWhatsApp(cartItems, total);
                Navigator.pop(context);
                context.read<Shoes>().clearCart();
              },
              child: Text("Confirm"),
            ),
          ],
        );
      },
    );
  }
  // ── Save Order To Firestore ──
  Future<void> saveOrderToFirestore(List<Product> cartItems, double total) async {
    final user = FirebaseAuth.instance.currentUser;

    List<Map<String, dynamic>> itemsData = cartItems.map((item) {
      return {
        "name": item.name,
        "price": item.price,
        "size":item.size,
      };
    }).toList();
    try{

    await firestoreService.saveOrder(
      userId: user?.uid ?? "unknown",
      customerName: nameController.text,
      items: itemsData,
      totalAmount: total,
    );
    print("ORDER SAVED SUCCESSEFULLY");

  } catch(e){
    print("ORDER SAVE ERROR: $e");}
  }

  // ── Send Order To WhatsApp ──
  void sendOrderToWhatsApp(List<Product> cartItems, double total) async {

    // Build the items list as text
    String itemsList = "";
    for (var item in cartItems) {
      itemsList += "- ${item.name}(Size ${item.size}) - KSH ${item.price}\n";
    }

    // Build the full message
    String message = """
New Order from ${nameController.text}

Items:
$itemsList
Total: KSH ${total.toStringAsFixed(0)}
Complete Payment to till 4239314
""";

    // Encode message for URL
    String encodedMessage = Uri.encodeComponent(message);

    // Build WhatsApp URL
    String url = "https://wa.me/254795023554?text=$encodedMessage";

    // Launch WhatsApp
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  @override
  Widget build(BuildContext context) {
    final products = context.watch<Shoes>().cart;
    final total = context.watch<Shoes>().totalPrice;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Your Cart",
          style: TextStyle(color: Colors.green),
        ),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            leading: SizedBox(
              width: 50,
              height: 50,
              child: Image.asset(
                product.images[0],
                fit: BoxFit.cover,
              ),
            ),
            title: Text(product.name),
            subtitle: Text("KSH ${product.price} • Size ${product.size}"),
            trailing: IconButton(
              onPressed: () {
                context.read<Shoes>().removeFromCart(product);
              },
              icon: Icon(
                Icons.delete,
                color: Colors.red,
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey,
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, -2)),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Total: KSH ${total.toStringAsFixed(0)}",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E7A2F),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                showPaymentDialog(context, products, total);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFF1E7A2F),
              ),
              child: Text("Checkout", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
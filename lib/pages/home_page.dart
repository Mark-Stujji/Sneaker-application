import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sneakers_ke/components/product_card.dart';
import 'package:sneakers_ke/models/shoes.dart';
import 'package:sneakers_ke/pages/profile_page.dart';

import '../cart_page.dart';
import '../components/filter_button.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final searchnameController = TextEditingController();
  String selectedCategory = "ALL";
  String searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final products = context.watch<Shoes>().shoes;

    // Combines category filter AND search filter together
    final filteredProducts = products.where((p) {
      final matchesCategory =
          selectedCategory == "ALL" || p.category == selectedCategory;
      final matchesSearch =
      p.name.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        titleSpacing: 0,
        title: Image.asset("lib/images/fresh.png", width: 200, height: 100),
        actions: [
          IconButton(onPressed: (){
            Navigator.push(context,
                MaterialPageRoute(builder:
                (context)=>ProfilePage()));
          },
            icon: Icon(Icons.person),
            iconSize: 30,
            color: Colors.green,

          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context)=>CartPage()));
                },
                icon: Icon(Icons.shopping_cart),
                iconSize: 30,
                color: Colors.orange,
              ),
              if (context.watch<Shoes>().cart.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    constraints: BoxConstraints(minWidth: 18, minHeight: 18),
                    child: Text(
                      "${context.watch<Shoes>().cart.length}",
                      style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
            ],
          ),



        ],

      ),
      body: Column(
        children: [
          // ── Search Bar ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 20),
            child: TextField(
              controller: searchnameController,
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                hintText: "Search sneakers drops........",
                prefixIcon: Icon(Icons.search, color: Colors.orange),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          // ── Filter Buttons ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SizedBox(width: 8),
                GestureDetector(
                  onTap: () => setState(() => selectedCategory = "ALL"),
                  child: Expanded(
                    child: FilterButton(
                      label: "ALL",
                      isSelected: selectedCategory == "ALL",
                    ),
                  ),
                ),
                SizedBox(width: 8),
                GestureDetector(
                  onTap: () => setState(() => selectedCategory = "SNEAKERS"),
                  child: Expanded(
                    child: FilterButton(
                      label: "SNEAKERS",
                      isSelected: selectedCategory == "SNEAKERS",
                    ),
                  ),
                ),
                SizedBox(width: 8),
                GestureDetector(
                  onTap: () => setState(() => selectedCategory = "OFFICIALS"),
                  child: Expanded(
                    child: FilterButton(
                      label: "OFFICIALS",
                      isSelected: selectedCategory == "OFFICIALS",
                    ),
                  ),
                ),

              ],
            ),
          ),

          // ── Products Grid — uses filteredProducts ──
          Expanded(
            child: filteredProducts.isEmpty
                ? Center(
              child: Text(
                "No sneakers found",
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            )
                : GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 4,
                crossAxisSpacing: 8,
                childAspectRatio: 0.75,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                return ProductCard(product: filteredProducts[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
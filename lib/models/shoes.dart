import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:sneakers_ke/models/product_model.dart';

class Shoes extends ChangeNotifier{

  //products for sale
  final List<Product>_shoes =[
    Product(
        name: "Air force 1",
        price: "2200",
        description: 'Classic white leather sneaker',
        category: "SNEAKERS",
        images:[
          "lib/images/sneakers/forsa2.png",
          "lib/images/sneakers/forsa1.png",
          "lib/images/sneakers/forsa3.png",

        ], size: '',

    ),

    Product(
      name: "Black Air Force 1",
      price: "2200",
      description: "Classic black leather Air Force 1, clean and versatile",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/blackforsa2.png",
        "lib/images/sneakers/blackforsa1.png",
        "lib/images/sneakers/blackforsa3.png",
      ], size: '',
    ),
    Product(
      name: "SB Dunk Black",
      price: "3300",
      description: "Skate inspired black dunk with extra ankle padding",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/sbblack1.png",
        "lib/images/sneakers/sbblack2.png",
        "lib/images/sneakers/sbblack3.png",
      ], size: '',
    ),

    Product(
      name: "SB Dunk Green",
      price: "3300",
      description: "Bold green colorway skate inspired dunk",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/sbgreen1.png",
        "lib/images/sneakers/sbgreen2.png",
        "lib/images/sneakers/sbgreen3.png",
      ], size: '',
    ),
    Product(
      name: "SB Dunk Grey",
      price: "3300",
      description: "Clean grey colorway skate inspired dunk",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/sbgrey1.png",
        "lib/images/sneakers/sbgrey2.png",
        "lib/images/sneakers/sbgrey3.png",
      ], size: '',
    ),
    Product(
      name: "SB Dunk Red",
      price: "3300",
      description: "Bold red colorway skate inspired dunk",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/sbred1.png",
        "lib/images/sneakers/sbred2.png",
        "lib/images/sneakers/sbred3.png",
      ], size: '',
    ),
    Product(
      name: "SB Dunk Red Black",
      price: "3300",
      description: "Premium red and black colorway skate dunk",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/sbredblack1.png",
        "lib/images/sneakers/sbredblack2.png",
        "lib/images/sneakers/sbredblack3.png",
      ], size: '',
    ),
    Product(
      name: "Air Jordan 3",
      price: "3300",
      description: "Premium white and orange colorway skate dunk",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/jordan 3 orange 1.png",
        "lib/images/sneakers/jordan 3 orange 2.png",
        "lib/images/sneakers/jordan 3 orange 3.png",
      ], size: '',
    ),
    Product(
      name: "Nike Shock White",
      price: "3700",
      description: "Comfortable everyday shock-cushioned sneaker in white",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/nikeshock1.png",
        "lib/images/sneakers/nikeshock2.png",
        "lib/images/sneakers/nikeshock3.png",
      ], size: '',
    ),
    Product(
      name: "Nike Shock Black",
      price: "3700",
      description: "Sleek all-black shock-cushioned sneaker",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/nikeshock1black.png",
        "lib/images/sneakers/Nikeshock2black.png",
        "lib/images/sneakers/Nikeshock3black.png",
      ], size: '',
    ),
    Product(
      name: "Nike Shock Blue",
      price: "3700",
      description: "Bold blue colorway shock-cushioned sneaker",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/nikeshockblue1.png",
        "lib/images/sneakers/nikeshockblue2.png",
        "lib/images/sneakers/nikeshockblue3.png",
      ], size: '',
    ),  Product(
      name: "Air Jordan 4",
      price: "3500",
      description: "Iconic Jordan 4 silhouette with visible Air unit",
      category: "SNEAKERS",
      images: [
        "lib/images/sneakers/j41.png",
        "lib/images/sneakers/j42.png",
        "lib/images/sneakers/j43.png",
      ], size: '',
    ),
  ];




  //users cart
      List<Product> _cart = [];

      //sum for products
    double get totalPrice {
    double total = 0;
    for (var item in _cart) {
      total += double.parse(item.price);
    }
    return total;
  }

  // get product list
     List<Product> get shoes => _shoes;

  // get user cart
      List<Product> get cart => _cart;

  // add item to cart
     void addToCart(Product item) {
      _cart.add(item);
      notifyListeners();
    }

  void clearCart() {
    _cart.clear();
    notifyListeners();
  }

  // remove item from cart
     void removeFromCart(Product item) {
    _cart.remove(item);
    notifyListeners();
  }
}




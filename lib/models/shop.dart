import 'package:flutter/material.dart';
import 'package:mini_ecomapp/models/products.dart';

class Shop extends ChangeNotifier{
  // product for sale
  final List<Products>_shop=[
    Products(name: "Product 1", price: "99.9", description: "Item Description", 
    imagepath: "assets/images/watch.jpg"
    
    ),
     Products(name: "Product 2", price: "99.9", description: "Item Description", 
    imagepath: "assets/images/glass.jpg"
    ),
     Products(name: "Product 3", price: "99.9", description: "Item Description", 
    imagepath: "assets/images/shoes.jpg"
    ),
     Products(name: "Product 4", price: "99.9", description: "Item Description", 
    imagepath: "assets/images/hodie.webp"
    ),
  ];
  // User cart
  List<Products>_cart=[];
  // Get Products List
  List<Products> get shop=>_shop;
  //Get user cart
  List<Products> get cart=>_cart;
  // add items to cart
  void addToCart(Products item){
    _cart.add(item);
    notifyListeners();

  }
  // remove item from cart
  void removeFromCart(Products item){
    _cart.remove(item);
    notifyListeners();
  }

}
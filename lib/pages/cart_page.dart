import 'package:flutter/material.dart';
import 'package:mini_ecomapp/components/mybutton.dart';
import 'package:mini_ecomapp/models/products.dart';
import 'package:mini_ecomapp/models/shop.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});
  
  // remove function
  void removeItemFromCart(BuildContext context, Products product) {
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        content: const Text("Remove this item from your cart"),
        actions: [
          // cancel button
          MaterialButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          MaterialButton(
            onPressed: () {
              Navigator.pop(context);
              // remove from cart (not add to cart)
              context.read<Shop>().removeFromCart(product);
            },
            child: const Text("Yes"),
          ),
        ],
      )
    );
  }
void payButtonPressesd(BuildContext content){
  showDialog(context: content, builder: (content)=>AlertDialog(
    content: Text("User wants to pay! Connect app to your payment Backend"),
  ));

}
  @override
  Widget build(BuildContext context) {
    // get access to cart
    final cart = context.watch<Shop>().cart;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: const Text("Cart Page"),
      ),
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(
        children: [
          Expanded(
            child: cart.isEmpty? Center(child: Text("Your Cart is Empty")):ListView.builder(
              itemCount: cart.length,
               // You were missing itemCount
              itemBuilder: (context, index) {
                // individual item to add
                final item = cart[index];
                return ListTile(
                  title: Text(item.name),
                  subtitle: Text(item.price), 
                  trailing: IconButton(
                    onPressed: () {
                      removeItemFromCart(context, item);
                    }, 
                    icon: const Icon(Icons.remove),
                  ),
                );
              },
            ),
          ),
        // pay button
        Padding(
          padding: const EdgeInsets.all(50.0),
          child: Mybutton(child: Text("Pay Now"),
          onTap: (){
            payButtonPressesd(context);
          },
          ),
        )
        ],
      ),
    );
  }
}
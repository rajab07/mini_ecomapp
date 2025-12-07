import 'package:flutter/material.dart';
import 'package:mini_ecomapp/components/my_drawer.dart';
import 'package:mini_ecomapp/components/product_tile.dart';
import 'package:mini_ecomapp/models/products.dart';
import 'package:mini_ecomapp/models/shop.dart';
import 'package:provider/provider.dart';

class ShopPage extends StatelessWidget {
  const ShopPage({super.key});

  @override
  Widget build(BuildContext context) {
    // access products
    final Products=context.watch<Shop>().shop;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
        title: Text("Shop Page"
        ),
        centerTitle: true,
        actions: [
          IconButton(onPressed: (){
            Navigator.pushNamed(context, '/cart_page');
          }, icon: Icon(Icons.shopping_cart),)
        ],
      ),
      drawer: MyDrawer(),
      backgroundColor: Theme.of(context).colorScheme.background,
      body:ListView(
        
        children: [
          SizedBox(height: 25,),
          Center(child: Text("Pick from selected list of premium products", style: TextStyle(
            color: Colors.black,
          ),)),
          


           SizedBox(
        height: 550,
        child: ListView.builder(
          itemCount: Products.length,
          padding: EdgeInsets.all(15),
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index){
          // get individual product from shop
          final products=Products[index];
        
          //return as product tile UI
         return Myproducttile(products: products);
        }),
      ),
        ],
      )
    );
  }
}
import 'package:flutter/material.dart';
import 'package:mini_ecomapp/models/products.dart';
import 'package:mini_ecomapp/models/shop.dart';
import 'package:provider/provider.dart';

class Myproducttile extends StatelessWidget {
  final Products products;
  const Myproducttile({super.key, required this.products});
  // add to cart button
  void addToCart(BuildContext context){
    // dialog box to confirm
    showDialog(context: context, builder: (context)=>AlertDialog(
      content: Text("Add this item to your cart"),
      actions: [
        // cancel button
        MaterialButton(onPressed: (){
          Navigator.pop(context);

        },
        child: Text("Cancel"),
        
        
        ),
         MaterialButton(onPressed: (){
          Navigator.pop(context);
          // add to cart
          context.read<Shop>().addToCart(products);

        },
        child: Text("Yes"),
         ),
      ],


    ));
  }
  

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12),
        

      ),
      margin: EdgeInsets.all(10.0),
      padding: EdgeInsets.all(25.0),
      width: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // product image
        Column(
          children: [
              AspectRatio(
            aspectRatio: 1.0,
            
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color:Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(25),
              child: Image.asset(products.imagepath),),
          ),
          SizedBox(height: 25,),

          // product name 
          Text(products.name,
          style: TextStyle(fontWeight: FontWeight.bold,
          fontSize: 20,
          ),
          ),
           SizedBox(height: 25,),
          // product description
          Text(products.description, style: TextStyle(
            color: Colors.black,
          ),),
          ],
        ),
           SizedBox(height: 25,),
          // price+add to cart button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("\$"+products.price),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: IconButton(
                  onPressed: (){
                    addToCart(context);
                  },
                   icon: Icon(Icons.add)),
              )
            ],
          ),
        ],
      ),
    );
  }
}
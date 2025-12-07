import 'package:flutter/material.dart';
import 'package:mini_ecomapp/components/mylist_tile.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Theme.of(context).colorScheme.background,
      child: Column(
      
        children: [
          Column(
            children: [
              DrawerHeader(
                child: Center(
                child: Icon(Icons.shopping_bag, size: 72,
                color: Colors.black,),
              )
              ),
            ],
          ),
          SizedBox(height: 25,),
          MyListTile(text: "Shop", icon: Icons.home,
          onTap: (){
            Navigator.pop(context);
          },
          ),
           MyListTile(text: "Cart", icon: Icons.shopping_cart,
          onTap: (){
            Navigator.pushNamed(context, '/cart_page');
          },
          ),
          SizedBox(height: 350,),
           MyListTile(text: "Exit", icon: Icons.logout,
          onTap: (){
            Navigator.pushNamedAndRemoveUntil(context, '/intropage', (route)=>false);

          },
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:mini_ecomapp/models/shop.dart';
import 'package:mini_ecomapp/pages/cart_page.dart';
import 'package:mini_ecomapp/pages/intropage.dart';
import 'package:mini_ecomapp/pages/shop_page.dart';
import 'package:mini_ecomapp/themes/lightmode.dart'; // Optional, remove if unused
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Shop(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Ecom App',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Initial screen
      home: const IntroPage(),
      
      // Define named routes
      routes: {
        '/intropage': (context) => const IntroPage(),
        '/shop_page': (context) => const ShopPage(),
        '/cart_page': (context) => const CartPage(),
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas7/cart_model.dart';
import 'package:tugas7/productPage.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartModel(),
      child: const ShopApp(),
    ),
  );
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TokoPaedi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE64A19)),
        scaffoldBackgroundColor: const Color(0xFFFFF4EE),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE64A19),
          foregroundColor: Colors.white,
        ),
      ),
      home: const ProductPage(),
    );
  }
}

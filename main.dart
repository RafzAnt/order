import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(const ByteBurgerApp());
}

class ByteBurgerApp extends StatelessWidget {
  const ByteBurgerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "ByteBurger",
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}
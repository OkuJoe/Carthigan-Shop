import 'package:carthigan_shop/widgets.dart/grocery_list.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(shopApp());
}

class shopApp extends StatelessWidget {
  const shopApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Your groceries',
      theme: ThemeData().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 147, 229, 250),
          surface: Color.fromARGB(255, 42, 51, 59)
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: Color.fromARGB(255, 50, 58, 60)
      ),
      home: GroceryList(),
    );
  }
}

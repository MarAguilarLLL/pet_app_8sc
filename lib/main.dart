import 'package:donut_app_8sc/screens/home_page.dart';
import 'package:donut_app_8sc/screens/login_page.dart';
import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:donut_app_8sc/models/cart_providers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Donut App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(), // Cambiamos HomePage por LoginPage
    );
  }
}
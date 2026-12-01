import 'package:flutter/material.dart';
import 'package:flutter_application_7/providers/auth_provider.dart';
import 'package:flutter_application_7/providers/cart_provider.dart';
import 'package:flutter_application_7/providers/product_provider.dart';
import 'package:flutter_application_7/screens/home_page.dart';
import 'package:flutter_application_7/screens/signup_page.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => CartProvider()),
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider())
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        ),
        home: HomePage(),
      ),
    );
  }
}
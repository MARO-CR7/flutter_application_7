import 'package:flutter/material.dart';
import 'package:flutter_application_7/providers/cart_provider.dart';
import 'package:flutter_application_7/widgets/cart_item.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Your Cart",
          style: TextStyle(fontWeight: .bold, color: Colors.white),
        ),
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final carts = value.cart?.carts;

          if (carts == null) {
            value.getAllCartProvider();
            return Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: carts.length,
            itemBuilder: (context, index) {
              return CartItem(cart: carts[index]);
            },
          );
        },
      ),
    );
  }
}

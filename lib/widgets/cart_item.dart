import 'package:flutter/material.dart';
import 'package:flutter_application_7/models/cart_model.dart';
import 'package:flutter_application_7/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class CartItem extends StatelessWidget {
  final Cart cart;

  const new({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      color: Colors.white,
      child: ListTile(
        leading: ClipRRect(child: Image.network(cart.image)),
        title: Text(cart.name),
        subtitle: Text("${cart.price * cart.quantity}"),
        trailing: Row(
          mainAxisSize: .min,
          children: [
            Container(
              alignment: .center,
              child: Row(
                mainAxisSize: .min,
                children: [
                  IconButton(
                    onPressed: () {
                        context.read<CartProvider>().updateCartProvider(
                          id: cart.id,
                          quantity: cart.quantity + 1,
                        );
                    },
                    icon: Icon(Icons.add),
                  ),
              Text("${cart.quantity}"),
              IconButton(
                    onPressed: () {
                      if (cart.quantity > 1) {
                        context.read<CartProvider>().updateCartProvider(
                          id: cart.id,
                          quantity: cart.quantity - 1
                        );
                      }
                    },
                    icon: Icon(Icons.remove),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

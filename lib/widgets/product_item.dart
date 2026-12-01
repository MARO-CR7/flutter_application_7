import 'package:flutter/material.dart';
import 'package:flutter_application_7/models/product_model.dart';
import 'package:flutter_application_7/providers/cart_provider.dart';
import 'package:provider/provider.dart';

class ProductItem extends StatelessWidget {
  final Product product;

  const new({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    var provider = context.read<CartProvider>();
    return Card(
      elevation: 5,
      color: Colors.white,
      child: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .center,
        children: [
          ClipRRect(
            child: Image.network(
              product.image,
              width: double.infinity,
              height: 95,
            ),
          ),
          Text(product.name),
          Text(product.description),
          Row(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              Text("${product.price}", style: TextStyle(fontWeight: .bold)),

              Padding(
                padding: const EdgeInsets.all(50),
                child: FilledButton.icon(
                  onPressed: () async {
                    await provider.addCartProvider(
                      productId: product.id,
                      quantity: 1,
                    );
                  },
                  icon: Icon(Icons.add_shopping_cart),
                  label: Text("Add"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

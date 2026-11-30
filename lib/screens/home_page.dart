import 'package:flutter/material.dart';
import 'package:flutter_application_7/providers/product_provider.dart';
import 'package:flutter_application_7/screens/cart_page.dart';
import 'package:flutter_application_7/widgets/product_item.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "Shopping",
          style: TextStyle(color: Colors.white, fontWeight: .bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          final products = value.product?.products;

          if (products == null) {
            value.getAllProvider();
            return Center(child: CircularProgressIndicator());
          }

          return GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 5,
              mainAxisSpacing: 5,
            ),
            itemBuilder: (context, index) {
              return ProductItem(product: products[index]);
            },
            itemCount: products.length,
          );
        },
      ),
    );
  }
}

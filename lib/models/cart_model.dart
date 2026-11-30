class Cart {
  final int id;
  final String name;
  final num price;
  final String image;
  final int productId;
  final int quantity;

  new({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.productId,
    required this.quantity,
  });
}

class CartModel {
  final List<Cart> carts;

  new({required this.carts});

  factory CartModel.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"]
        .map<Cart>(
          (item) => Cart(
            id: item["id"],
            name: item["productName"],
            price: item["price"],
            image: item["image"],
            productId: item["productId"],
            quantity: item["quantity"],
          ),
        )
        .toList();

    return CartModel(carts: tempList);
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_application_7/models/cart_model.dart';
import 'package:flutter_application_7/services/cart_service.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cart;

  Future<void> getAllCartProvider() async {
    cart = await CartService.getCart();
    notifyListeners();
  }

  Future<void> addCartProvider({
    required int productId,
    required int quantity,
  }) async {
    await CartService.addCart(productId: productId, quantity: quantity);
    await getAllCartProvider();
    notifyListeners();
  }

  Future<void> updateCartProvider({
    required int id,
    required int quantity,
  }) async {
    await CartService.updateCart(id: id, quantity: quantity);
    await getAllCartProvider();
    notifyListeners();
  }

  Future<void> deleteCartProvider({required int id}) async {
    await CartService.deleteCart(id: id);
    await getAllCartProvider();
    notifyListeners();
  }
}

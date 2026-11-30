import 'package:flutter/material.dart';
import 'package:flutter_application_7/models/product_model.dart';
import 'package:flutter_application_7/services/product_service.dart';

class ProductProvider extends ChangeNotifier{
  ProductModel? product;

  Future<void> getAllProvider()async{
    product = await ProductService.getAll();
    notifyListeners();
  }
}
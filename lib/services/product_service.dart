import 'package:dio/dio.dart';
import 'package:flutter_application_7/models/product_model.dart';

class ProductService {
  static Dio dio = Dio();

  static Future<ProductModel> getAll() async{
    try{
      Response response = await dio.get("https://e-shoppingapi.runasp.net/api/products");
      return ProductModel.fromJson(response.data);
    }on DioException catch(dioError) {
      throw Exception(dioError.message);
    }catch(other) {
      throw Exception(other.toString());
    }
  }
}
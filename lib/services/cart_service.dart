import 'package:dio/dio.dart';
import 'package:flutter_application_7/models/cart_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static Dio dio = Dio();

  static Future<CartModel> getCart() async{
    try{
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      Response response = await dio.get("https://e-shoppingapi.runasp.net/api/Cart",
      options: Options(headers: {"Authorization": "Bearer $token"})
      );

      return CartModel.fromJson(response.data);
    }on DioException catch(dioError) {
      throw Exception(dioError.message);
    }catch(other) {
      throw Exception(other.toString());
    }
  }

  static Future<void> addCart({
    required int productId,
    required int quantity
  }) async{
    try{
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      await dio.post("https://e-shoppingapi.runasp.net/api/Cart",
      data: {"productId": productId, "quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"})
      );
    }on DioException catch(dioError) {
      throw Exception(dioError.message);
    }catch(other) {
      throw Exception(other.toString());
    }
  }

  static Future<void> updateCart({
    required int id,
    required int quantity
  }) async{
    try{
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      await dio.put("https://e-shoppingapi.runasp.net/api/Cart/$id",
      data: {"quantity": quantity},
      options: Options(headers: {"Authorization": "Bearer $token"})
      );
    }on DioException catch(dioError) {
      throw Exception(dioError.message);
    }catch(other) {
      throw Exception(other.toString());
    }
  }

   static Future<void> deleteCart({
    required int id
  }) async{
    try{
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? token = prefs.getString("token");

      await dio.delete("https://e-shoppingapi.runasp.net/api/Cart/$id",
      options: Options(headers: {"Authorization": "Bearer $token"})
      );
    }on DioException catch(dioError) {
      throw Exception(dioError.message);
    }catch(other) {
      throw Exception(other.toString());
    }
  }
}
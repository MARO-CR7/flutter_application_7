import 'package:dio/dio.dart';
import 'package:flutter_application_7/models/auth_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<Auth> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );

      Auth model = Auth.fromJson(response.data);

      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString("token", model.data!["token"]);

      return model;
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }

  static Future<Auth> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );

      return Auth.fromJson(response.data);
    } on DioException catch (dioError) {
      throw Exception(dioError.message);
    } catch (other) {
      throw Exception(other.toString());
    }
  }
}

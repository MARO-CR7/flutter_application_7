import 'package:flutter/material.dart';
import 'package:flutter_application_7/models/auth_model.dart';
import 'package:flutter_application_7/services/auth_service.dart';

class AuthProvider extends ChangeNotifier{
  Auth? auth;

  Future<bool> signUpProvider({
     required String name,
    required String email,
    required String phone,
    required String password,
  })async{
    final tempModel = await AuthService.signup(name: name, email: email, phone: phone, password: password);
    auth = tempModel;

    return tempModel.status;
  }

    Future<bool> loginProvider({
    required String email,
    required String password,
  })async{
    final tempModel = await AuthService.login(email: email, password: password);
    auth = tempModel;

    return tempModel.status;
  }
}
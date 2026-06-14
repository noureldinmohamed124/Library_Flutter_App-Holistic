import 'package:flutter/material.dart';
import 'package:library_holistic_flutter_app/Models/sign_model.dart';
import 'package:library_holistic_flutter_app/Services/sign_service.dart';

class SignProvider extends ChangeNotifier {
  SignModel? signInModel;
  SignModel? signUpModel;

  Future<void> SignUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    signUpModel = await SignService.signUp(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );
    notifyListeners();
  }

  Future<void> SignIn({required String email, required String password}) async {
    signInModel = await SignService.signIn(email: email, password: password);
    notifyListeners();
  }
}

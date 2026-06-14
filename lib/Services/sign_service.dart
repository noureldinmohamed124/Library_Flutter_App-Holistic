import 'package:dio/dio.dart';
import 'package:library_holistic_flutter_app/Models/sign_model.dart';

class SignService {
  static Dio dio = Dio();

  static Future<SignModel> signUp({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignUp",
        data: {
          "email": email,
          "password": password,
          "name": name,
          "phone": phone,
        },
      );
      return SignModel.Fromjson(response.data);
    } on DioException catch (dioex) {
      throw Exception(dioex.message);
    } catch (otherex) {
      throw Exception(otherex);
    }
  }

  static Future<SignModel> signIn({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://librarysystemflutterteam.runasp.net/api/Registration/SignIn",
        data: {"email": email, "password": password},
      );
      return SignModel.Fromjson(response.data);
    } on DioException catch (dioex) {
      throw Exception(dioex.message);
    } catch (otherex) {
      throw Exception(otherex);
    }
  }
}

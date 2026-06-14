import 'package:dio/dio.dart';
import 'package:library_holistic_flutter_app/Models/book_model.dart';

class BookService {
  static Dio dio = Dio();

  static Future<BookModel> getAllBooks() async {
    try {
      Response response = await dio.get(
        "https://librarysystemflutterteam.runasp.net/api/Book/GetBooks",
      );
      return BookModel.fromjson(response.data);
    } on DioException catch (dioex) {
      throw Exception(dioex.message);
    } catch (otherex) {
      throw Exception(otherex);
    }
  }
}

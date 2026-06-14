import 'package:flutter/material.dart';
import 'package:library_holistic_flutter_app/Models/book_model.dart';
import 'package:library_holistic_flutter_app/Services/book_service.dart';

class BookProvider extends ChangeNotifier {
  BookModel? bookModel;

  Future<void> getAllBooks() async {
    bookModel = await BookService.getAllBooks();
    notifyListeners();
  }
}

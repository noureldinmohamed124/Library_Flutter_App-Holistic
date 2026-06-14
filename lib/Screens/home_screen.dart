import 'package:flutter/material.dart';
import 'package:library_holistic_flutter_app/Providers/book_provider.dart';
import 'package:library_holistic_flutter_app/Widgets/custom_book_list_tile.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  final Color? themeColor = Colors.orange[700];

  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Book Store",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        foregroundColor: Colors.black,
        backgroundColor: themeColor,
      ),
      body: Container(
        padding: EdgeInsets.all(15),
        child: Consumer<BookProvider>(
          builder: (context, booksProv, child) {
            var books = booksProv.bookModel?.books;
            if (books == null) {
              booksProv.getAllBooks();
              return Center(child: CircularProgressIndicator());
            } else {
              return ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) =>
                    CustomBookListTile(book: books[index]),
              );
            }
          },
        ),
      ),
    );
  }
}

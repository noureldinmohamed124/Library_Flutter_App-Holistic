import 'package:flutter/material.dart';
import 'package:library_holistic_flutter_app/Models/book_model.dart';

class BookDetailsScreen extends StatelessWidget {
  final Book book;
  final Color? themeColor = Colors.orange[700];

  BookDetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Book Details",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: themeColor,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 350,
              child: Image.network(
                book.imageUrl,
                errorBuilder: (context, error, stackTrace) =>
                    Icon(Icons.book, size: 150),
              ),
            ),
            SizedBox(height: 15),
            Text(
              book.title,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            // Written By subtitle
            Text(
              "Written By ${book.author}",
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 15),
            Text(
              "${book.price}\$",
              style: TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 15),
            Text(book.description),
          ],
        ),
      ),
    );
  }
}

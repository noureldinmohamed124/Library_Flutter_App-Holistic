import 'package:flutter/material.dart';
import 'package:library_holistic_flutter_app/Models/book_model.dart';
import 'package:library_holistic_flutter_app/Screens/book_details_screen.dart';

class CustomBookListTile extends StatelessWidget {
  final Book book;

  const CustomBookListTile({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (nav) => BookDetailsScreen(book: book)),
        );
      },
      child: Card(
        elevation: 5,
        child: ListTile(
          leading: Image.network(
            book.imageUrl,
            errorBuilder: (context, error, stackTrace) => Icon(Icons.book),
          ),
          title: Text(
            book.title,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            "${book.price}\$",
            style: TextStyle(color: Colors.green),
          ),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.star, color: Colors.yellow),
              Text("${book.rate}"),
            ],
          ),
        ),
      ),
    );
  }
}

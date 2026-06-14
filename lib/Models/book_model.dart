class BookModel {
  List<Book> books;

  BookModel({required this.books});

  factory BookModel.fromjson(List json) {
    List<Book> b = json.map<Book>((book) {
      return Book(
        id: book["id"],
        imageUrl: book["imageUrl"],
        price: book["price"],
        title: book["title"],
        author: book["author"],
        description: book["description"],
        rate: book["rate"],
      );
    }).toList();
    return BookModel(books: b);
  }
}

class Book {
  final int id;
  final String imageUrl;
  final int price;
  final String title;
  final String author;
  final String description;
  final num rate;

  Book({
    required this.id,
    required this.imageUrl,
    required this.price,
    required this.title,
    required this.author,
    required this.description,
    required this.rate,
  });
}

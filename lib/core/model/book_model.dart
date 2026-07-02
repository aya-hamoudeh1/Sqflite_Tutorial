class Book {
  final int? id;
  final String title;
  final String author;

  Book({this.id, required this.title, required this.author});


  // Book (
  // id : 1,
  // title : "ghjk",
  // author : "ytghjk",
  // )

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'author': author,
    };
  }

  factory Book.fromMap(Map<String, dynamic> map) {
    return Book(
      id: map['id'],
      title: map['title'],
      author: map['author'],
    );
  }
}
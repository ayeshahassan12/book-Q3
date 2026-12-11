
class BookModel {
  final String title;
  final String author;
  final String genre;
  final String pages;
  final String rating;
  final String description;
  final String cover;
  bool isSaved;

  BookModel({
    required this.title,
    required this.author,
    required this.genre,
    required this.pages,
    required this.rating,
    required this.description,
    required this.cover,
    this.isSaved = false,
  });
}

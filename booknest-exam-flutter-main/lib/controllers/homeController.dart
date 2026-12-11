
import 'package:get/get.dart';
import '../model/bookModel.dart';

class HomeController extends GetxController {

  var searchText = ''.obs;

  RxList<BookModel> books = <BookModel>[
    BookModel(
      title: 'The Silent Forest',
      author: 'Areeba Khan',
      genre: 'Mystery',
      pages: '220',
      rating: '4.8',
      description: 'A beautiful story filled with mystery and adventure.',
      cover: 'Silent Forest',
    ),

    BookModel(
      title: 'The Hidden Forest',
      author: 'Sarah Ahmed',
      genre: 'Fantasy',
      pages: '180',
      rating: '4.7',
      description: 'Explore a magical world full of secrets.',
      cover: 'Hidden Forest',
    ),

    BookModel(
      title: 'The Last Forest',
      author: 'Ali Hassan',
      genre: 'Adventure',
      pages: '250',
      rating: '4.5',
      description: 'An exciting journey through an unknown world.',
      cover: 'Last Forest',
    ),
  ].obs;

  List<BookModel> get filteredBooks {
    return books.where((book) {
      return book.title.toLowerCase().contains(
        searchText.value.toLowerCase(),
      );
    }).toList();
  }

  List<BookModel> get savedBooks {
    return books.where((book) => book.isSaved).toList();
  }

  void updateSearch(String value) {
    searchText.value = value;
  }

  void toggleSaved(BookModel book) {
    book.isSaved = !book.isSaved;
    books.refresh();
  }
}

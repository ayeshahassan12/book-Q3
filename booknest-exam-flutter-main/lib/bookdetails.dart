
import 'package:booknest_exam/controllers/homeController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/bookModel.dart';
import '../controllers/homeController.dart';

class BookDetailsScreen extends StatelessWidget {
  final BookModel book;

  const BookDetailsScreen({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Details'),
        backgroundColor: const Color(0xffF8F7FC),
      ),

      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            Container(
              height: 210,
              width: 145,
              decoration: BoxDecoration(
                color: const Color(0xffDCD3F5),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.menu_book,
                size: 70,
                color: Color(0xff6650B8),
              ),
            ),

            const SizedBox(height: 18),

            Text(
              book.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              book.author,
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 18),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.star, color: Colors.amber),
                Text(' ${book.rating}'),
                const SizedBox(width: 30),
                Text(book.genre),
                const SizedBox(width: 30),
                Text('${book.pages} pages'),
              ],
            ),

            const SizedBox(height: 30),

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Description',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                book.description,
                style: const TextStyle(color: Colors.grey),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: OutlinedButton(
                onPressed: () {
                  controller.toggleSaved(book);
                },
                child: Obx(() => Text(
                  book.isSaved
                      ? 'Remove from Saved'
                      : 'Add to Saved',
                  style: const TextStyle(
                    color: Color(0xff6650B8),
                  ),
                )),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

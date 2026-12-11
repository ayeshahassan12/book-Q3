
import 'package:booknest_exam/bookdetails.dart';
import 'package:booknest_exam/controllers/homeController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/bookmodel.dart';
import '../controllers/homecontroller.dart' hide HomeController;
import '../bookdetails.dart';

class BookCard extends StatelessWidget {
  final BookModel book;

  const BookCard({super.key, required this.book});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return GestureDetector(
      onTap: () {
        Get.to(() => BookDetailsScreen(book: book));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Container(
              height: 85,
              width: 65,
              decoration: BoxDecoration(
                color: const Color(0xffDCD3F5),
                borderRadius: BorderRadius.circular(7),
              ),
              child: const Icon(
                Icons.menu_book,
                color: Color(0xff6650B8),
                size: 35,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    book.author,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 16,
                      ),
                      Text(
                        ' ${book.rating}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () {
                controller.toggleSaved(book);
              },
              icon: Obx(() => Icon(
                book.isSaved
                    ? Icons.bookmark
                    : Icons.bookmark_border,
                color: const Color(0xff6650B8),
              )),
            ),
          ],
        ),
      ),
    );
  }
}

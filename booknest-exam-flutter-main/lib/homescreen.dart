
import 'package:booknest_exam/controllers/navigationController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/homecontroller.dart';
import '../controllers/navigationcontroller.dart' hide NavigationController;
import '../bookCard.dart';

import 'profileScreen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nav = Get.find<NavigationController>();

    return Scaffold(
      body: SafeArea(
        child: Obx(() {
          if (nav.selectedIndex.value == 1) {
            return const SavedBooksScreen();
          }

          if (nav.selectedIndex.value == 2) {
            return const ProfileScreen();
          }

          return const HomeContent();
        }),
      ),

      bottomNavigationBar: Obx(() => BottomNavigationBar(
        currentIndex: nav.selectedIndex.value,
        onTap: nav.changeIndex,
        selectedItemColor: const Color(0xff6650B8),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            label: 'Saved',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      )),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<HomeController>();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Hello, Areeba Khan',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            'What would you like to read today?',
            style: TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 22),

          TextField(
            onChanged: controller.updateSearch,
            decoration: InputDecoration(
              hintText: 'Search books by title or author',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            'Discover Books',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: Obx(() {
              final books = controller.filteredBooks;

              if (books.isEmpty) {
                return const Center(
                  child: Text('No books found'),
                );
              }

              return ListView.builder(
                itemCount: books.length,
                itemBuilder: (context, index) {
                  return BookCard(book: books[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}

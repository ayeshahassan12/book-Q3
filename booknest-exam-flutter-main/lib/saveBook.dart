
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/authcontroller.dart';
import '../controllers/homecontroller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final home = Get.find<HomeController>();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15),

          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 35),

          const Center(
            child: CircleAvatar(
              radius: 35,
              backgroundColor: Color(0xffDCD3F5),
              child: Text(
                'AK',
                style: TextStyle(
                  fontSize: 23,
                  color: Color(0xff6650B8),
                ),
              ),
            ),
          ),

          const SizedBox(height: 12),

          const Center(
            child: Text(
              'Areeba Khan',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ),

          const Center(
            child: Text(
              'areeba@example.com',
              style: TextStyle(color: Colors.grey),
            ),
          ),

          const SizedBox(height: 35),

          Obx(() => Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.bookmark_border,
                  color: Color(0xff6650B8),
                ),

                const SizedBox(width: 12),

                const Expanded(
                  child: Text('Saved Books'),
                ),

                Text('${home.savedBooks.length}'),
              ],
            ),
          )),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: auth.logout,
              icon: const Icon(Icons.logout, color: Colors.red),
              label: const Text(
                'Logout',
                style: TextStyle(color: Colors.red),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

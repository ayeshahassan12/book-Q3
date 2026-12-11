
import 'package:get/get.dart';
import '../homeScreen.dart';
import '../login.dart';

class AuthController extends GetxController {

  var obscurePassword = true.obs;

  void togglePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void login() {
    Get.offAll(() => const HomeScreen());
  }

  void signup() {
    Get.offAll(() => const HomeScreen());
  }

  void logout() {
    Get.offAll(() => const LoginScreen());
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/routes/routes.dart';


class AuthController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

 
  final _dummyUsername = 'admin';
  final _dummyPassword = '1234';

  void login() {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Missing Fields',
        'Please enter both username and password',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (username == _dummyUsername && password == _dummyPassword) {
      // success → go to dashboard
      Get.offAllNamed(AppRoutes.dashboard);
    } else {
      // error
      Get.snackbar(
        'Login Failed',
        'Invalid username or password',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void logout() {
    usernameController.clear();
    passwordController.clear();
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/custom_snackbar.dart';

class AuthController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  final user = 'admin';
  final passvard = '1234';

  void login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username == user && password == passvard) {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString("username", username);
      Get.offAllNamed(AppRoutes.dashboard);
      CustomSnackbar.show(
        "Success",
        "welcome back $username",
        bgColor: Colors.green,
      );
    } else {
      CustomSnackbar.show(
        "you fool...",
        "wrong username or password",
        bgColor: Colors.red,
      );
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Get.offAllNamed(AppRoutes.login);
  }

  var ismobile = true.obs;

  void updatelayout(BoxConstraints constraints) {
    ismobile.value = constraints.maxWidth < 800;
  }

}

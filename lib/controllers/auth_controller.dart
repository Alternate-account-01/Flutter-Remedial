import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/routes/routes.dart';
import '../widgets/custom_snackbar.dart';


class AuthController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

 
  final user = 'admin';
  final passvard = '1234';

  void login() {
  
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      CustomSnackbar.show(
      "Bruh",
      "Enter your username and password",
      bgColor: Colors.red,
    );
      return;
    }

    if (username == user && password == passvard) {

      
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
}

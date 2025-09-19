import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/primary_button.dart';


class LoginPage extends StatelessWidget {

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Welcome Back',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),

                CustomTextField(
                  controller: authController.usernameController,
                  label: 'Username',
                ),
                const SizedBox(height: 20),

                CustomTextField(
                  controller: authController.passwordController,
                  label: 'Password',
                  obscure: true,
                ),
                const SizedBox(height: 30),

                PrimaryButton(
                  text: 'Login',
                  onPressed: authController.login,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

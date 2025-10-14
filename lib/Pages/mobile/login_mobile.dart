import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/controllers/auth_controller.dart';
import 'package:group_inshallah/widgets/custom_textfield.dart';
import 'package:group_inshallah/widgets/primary_button.dart';


class LoginMobile extends StatelessWidget {
  LoginMobile({super.key});

  final controller = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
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
                  controller: controller.usernameController,
                  label: 'Username',
                ),
                const SizedBox(height: 20),

                CustomTextField(
                  controller: controller.passwordController,
                  label: 'Password',
                  obscure: true,
                ),
                const SizedBox(height: 30),

                PrimaryButton(
                  text: 'Login',
                  onPressed: controller.login,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/Pages/mobile/login_mobile.dart';
import 'package:group_inshallah/Pages/widescreen/login_widescreen.dart';
import '../controllers/auth_controller.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final controller = Get.find<AuthController>();
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          //detection width screen
          controller.updatelayout(constraints);
          return Obx(
            () => controller.ismobile.value
                ? LoginMobile()
                : LoginWidescreen(),
          );
        },
      ),
    );
  }
}
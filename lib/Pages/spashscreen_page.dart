import 'package:flutter/material.dart';
import '../controllers/spashscreen_controller.dart';
import 'package:get/get.dart';

class SplashscreenPage extends StatelessWidget {
  SplashscreenPage({super.key});

  final SplashscreenController controller = Get.find<SplashscreenController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Container(child: Text("Splashing the screen",style: TextStyle(fontSize: 20),))),
    );
  }
}

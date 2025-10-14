import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/Pages/mobile/home_mobile.dart';
import 'package:group_inshallah/Pages/widescreen/home_widescreen.dart';
import '../controllers/home_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            homeController.updatelayout(constraints);
          });
          return Obx(
            () =>
                homeController.ismobile.value ? HomeMobile() : HomeWidescreen(),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/Pages/mobile/history_mobile.dart';
import 'package:group_inshallah/Pages/widescreen/history_widescreen.dart';
import '../controllers/home_controller.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});

  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            controller.updatelayout(constraints);
          });
          return Obx(
            () =>
                controller.ismobile.value ? HistoryMobile() : HistoryWidescreen(),
          );
        },
      ),
    );
  }
}

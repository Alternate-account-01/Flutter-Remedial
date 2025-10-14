import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/Pages/mobile/dashboard_mobile.dart';
import 'package:group_inshallah/Pages/widescreen/dashboard_widescreen.dart';
import 'package:group_inshallah/controllers/nav_controller.dart';


class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final controller = Get.find<NavController>();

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
                controller.ismobile.value ? DashboardMobile() : DashboardWidescreen(),
          );
        },
      ),
    );
  }
}

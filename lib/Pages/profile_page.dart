import 'package:flutter/material.dart';
import 'package:group_inshallah/Pages/mobile/proflie_mobile.dart';
import 'package:group_inshallah/Pages/widescreen/profile_widescreen.dart';
import '../controllers/auth_controller.dart';
import 'package:get/get.dart';

class ProfilePage extends StatelessWidget {

  ProfilePage({super.key});
  final controller = Get.find<AuthController>();
  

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
                controller.ismobile.value ? ProflieMobile() : ProfileWide(),
          );
        },
      ),
    );
  }
}

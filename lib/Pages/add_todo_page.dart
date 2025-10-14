import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/Pages/mobile/add_todo_mobile.dart';
import 'package:group_inshallah/Pages/widescreen/add_todo_widescreen.dart';
import '../controllers/home_controller.dart';

class AddTodoPage extends StatelessWidget {
  AddTodoPage({super.key});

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
                homeController.ismobile.value ? AddTodoMobile() : AddTodoWidescreen(),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/controllers/home_controller.dart';
import 'package:group_inshallah/widgets/todo_card.dart';


class HistoryMobile extends StatelessWidget {
  HistoryMobile({super.key});

  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (controller.completedTodos.isEmpty) {
          return Center(
            child: Opacity(
              opacity: 0.5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.history, size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Text("No completed tasks yet",
                      style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.completedTodos.length,
          itemBuilder: (context, index) {
            final todo = controller.completedTodos[index];
            return TodoCard(todo: todo, index: index);
          },
        );
      }),
    );
  }
}

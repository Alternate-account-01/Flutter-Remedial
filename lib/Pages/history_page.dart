import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/todo_card.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});

  final HomeController controller = Get.find<HomeController>();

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
      //  displays the completed todos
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

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/controllers/home_controller.dart';
import 'package:group_inshallah/widgets/todo_card.dart';

class HistoryWidescreen extends StatelessWidget {
  HistoryWidescreen({super.key});

  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Obx(() {
            if (controller.completedTodos.isEmpty) {
              return Center(
                child: Opacity(
                  opacity: 0.5,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.history, size: 80, color: Colors.grey),
                      SizedBox(height: 10),
                      Text(
                        "No completed tasks yet",
                        style: TextStyle(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              );
            }

            return GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 3.5,
              children: List.generate(
                controller.completedTodos.length,
                (index) {
                  final todo = controller.completedTodos[index];
                  return TodoCard(todo: todo, index: index);
                },
              ),
            );
          }),
        ),
      ),
    );
  }
}

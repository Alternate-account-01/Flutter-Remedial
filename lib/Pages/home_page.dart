import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/routes/routes.dart';
import '../controllers/home_controller.dart';
import '../widgets/todo_card.dart';
import 'add_todo_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        if (homeController.todos.isEmpty) {
          return Center(
            child: Opacity(
              opacity: 0.5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.inbox, size: 80, color: Colors.grey),
                  SizedBox(height: 10),
                  Text(
                    "nothing here, go add some",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: homeController.activeTodos.length,
          itemBuilder: (context, index) {
            final todo = homeController.activeTodos[index];
            return TodoCard(todo: todo, index: index);
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(AppRoutes.addTodo);
        },
        backgroundColor: const Color.fromARGB(255, 165, 11, 139),
        child: const Icon(Icons.add),
      ),
    );
  }
}

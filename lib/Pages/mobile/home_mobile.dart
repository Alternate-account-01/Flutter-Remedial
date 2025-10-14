import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/controllers/home_controller.dart';
import 'package:group_inshallah/routes/routes.dart';
import 'package:group_inshallah/widgets/todo_card.dart';

class HomeMobile extends StatelessWidget {
  HomeMobile({super.key});

  final homeController = Get.find<HomeController>();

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
        backgroundColor: const Color.fromARGB(255, 255, 210, 248),

        child: const Icon(Icons.add),
      ),
    );
  }
}

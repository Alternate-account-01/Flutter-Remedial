import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/controllers/home_controller.dart';
import 'package:group_inshallah/routes/routes.dart';
import 'package:group_inshallah/widgets/todo_card.dart';

class HomeWidescreen extends StatelessWidget {
  HomeWidescreen({super.key});

  final homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          constraints: const BoxConstraints(maxWidth: 1000), 
          child: Obx(() {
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

            return GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 3.5,
              children: List.generate(
                homeController.activeTodos.length,
                (index) {
                  final todo = homeController.activeTodos[index];
                  return TodoCard(todo: todo, index: index);
                },
              ),
            );
          }),
        ),
      ),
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

import 'package:get/get.dart';
import 'package:group_inshallah/routes/routes.dart';
import '../models/todo_model.dart';
import 'package:flutter/material.dart';
import '../widgets/custom_snackbar.dart';

class HomeController extends GetxController {
  var todos = <Todo>[].obs;

  List<Todo> get activeTodos => todos.where((t) => !t.isDone).toList();

  List<Todo> get completedTodos => todos.where((t) => t.isDone).toList();

  void checkmarkdone(Todo todo, bool? value) {
  final index = todos.indexOf(todo);
  if (index == -1) return;
  todos[index].isDone = value ?? false;
  todos.refresh();

  if (value == true) {
    CustomSnackbar.show(
      "Completed",
      "You completed a task, very nice",
      bgColor: Colors.green,
    );
  } else {
    CustomSnackbar.show("Undone", "you un-did it", bgColor: Colors.orange);
  }
}


  final txtTitle = TextEditingController();
  final txtDescription = TextEditingController();
  var selectedCategory = "".obs;

  void addList() {
    if (txtTitle.text.isEmpty ||
        txtDescription.text.isEmpty ||
        selectedCategory.value.isEmpty) {
      CustomSnackbar.show(
        "Warning",
        "All fields must be filled",
        bgColor: Colors.red,
      );
      return;
    }

    todos.add(
      Todo(
        title: txtTitle.text,
        description: txtDescription.text,
        category: selectedCategory.value,
      ),
    );

    txtTitle.clear();
    txtDescription.clear();
    selectedCategory.value = "";

    CustomSnackbar.show(
      "Success",
      "Todo added successfully",
      bgColor: Colors.green,
    );

    Get.toNamed(AppRoutes.dashboard);
  }

  void deleteTodo(int index) {
    todos.removeAt(index);
    CustomSnackbar.show(
      "Deleted",
      "Bravo, you deleted a todo, congrats",
      bgColor: Colors.red,
    );
  }
}

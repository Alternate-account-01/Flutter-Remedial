import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:group_inshallah/database/database_helper.dart';
import '../models/todo_model.dart';

import '../widgets/custom_snackbar.dart';
import '../routes/routes.dart';

class HomeController extends GetxController {
  final TextEditingController txtTitle = TextEditingController();
  final TextEditingController txtDescription = TextEditingController();
  var selectedCategory = "".obs;
  final List<String> categories = ["Work", "Personal", "School"];

  var todos = <Todo>[].obs;
  final DBHelper _dbHelper = DBHelper();


  List<Todo> get activeTodos => todos.where((t) => !t.isDone).toList();
  List<Todo> get completedTodos => todos.where((t) => t.isDone).toList();

  @override
  void onInit() {
    super.onInit();
    fetchTodos();
  }

  Future<void> fetchTodos() async {
    final data = await _dbHelper.getTodos();
    todos.assignAll(data);
  }

  Future<void> addTodo() async {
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

    final newTodo = Todo(
      title: txtTitle.text,
      description: txtDescription.text,
      category: selectedCategory.value,
      isDone: false,
    );

    await _dbHelper.insertTodo(newTodo);
    await fetchTodos();

    txtTitle.clear();
    txtDescription.clear();
    selectedCategory.value = "";

    CustomSnackbar.show("Success", "Todo added successfully",
        bgColor: Colors.green);

    Get.offAllNamed(AppRoutes.dashboard);

}

  Future<void> deleteTodoAt(int index) async {
    final todo = todos[index];
    if (todo.id != null) {
      await _dbHelper.deleteTodo(todo.id!);
    }
    await fetchTodos();

    CustomSnackbar.show(
      "Deleted",
      "Bravo, you deleted a todo, congrats",
      bgColor: Colors.red,
    );
  }

  Future<void> toggleDone(Todo todo, bool? value) async {
    final updated = Todo(
      id: todo.id,
      title: todo.title,
      description: todo.description,
      category: todo.category,
      isDone: value ?? false,
    );

    if (todo.id != null) {
      await _dbHelper.updateTodo(todo.id!, updated);
      await fetchTodos();
    }

    if (value == true) {
      CustomSnackbar.show(
        "Completed",
        "You completed a task, very nice",
        bgColor: Colors.green,
      );
    } else {
      CustomSnackbar.show(
        "Undone",
        "You un-did it",
        bgColor: Colors.orange,
      );
    }
  }


  var ismobile = true.obs;
  void updatelayout(BoxConstraints constraints) {
    ismobile.value = constraints.maxWidth < 800;
  }
}

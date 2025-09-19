import 'package:get/get.dart';
import '../models/todo_model.dart';
import 'package:flutter/material.dart';
import '../widgets/custom_snackbar.dart';

class HomeController extends GetxController {
  var todos = <Todo>[
    Todo(
      title: "Learn Flutter",
      description: "Finish state management section",
      category: "Study",
    ),
    Todo(
      title: "Read a book",
      description: "30 minutes reading",
      category: "Personal",
    ),
  ].obs;

  void toggleDone(int index, bool? value) {
    todos[index].isDone = value ?? false;
    todos.refresh();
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
        bgColor: Colors.redAccent,
      );
      return;
    }

    todos.add(Todo(
      title: txtTitle.text,
      description: txtDescription.text,
      category: selectedCategory.value,
    ));

    
    txtTitle.clear();
    txtDescription.clear();
    selectedCategory.value = "";

    
    CustomSnackbar.show(
      "Success",
      "Todo added successfully",
      bgColor: Colors.green,
    );

    //fix later
    Get.back();
  }

  void deleteTodo(int index) {
    todos.removeAt(index);
    CustomSnackbar.show(
      "Deleted",
      "Todo removed",
      bgColor: Colors.orange,
    );
  }
}

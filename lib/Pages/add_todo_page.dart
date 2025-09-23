import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../widgets/custom_dropdown.dart';

class AddTodoPage extends StatelessWidget {
  AddTodoPage({super.key});

  final HomeController controller = Get.find<HomeController>();

  final List<String> categories = ["Work", "Personal", "School"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Add New Todo",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF6F02AD),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: controller.txtTitle,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller.txtDescription,
              decoration: const InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),

            Obx(
              () => CustomDropdown(
                label: "Category",
                items: categories,
                value: controller.selectedCategory.value.isEmpty
                    ? null
                    : controller.selectedCategory.value,
                onChanged: (value) {
                  controller.selectedCategory.value = value ?? "";
                },
              ),
            ),
            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: controller.addList,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 133, 17, 156),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                "Add Todo",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

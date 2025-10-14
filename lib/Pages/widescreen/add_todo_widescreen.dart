import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/controllers/home_controller.dart';
import 'package:group_inshallah/widgets/custom_dropdown.dart';
import 'package:group_inshallah/widgets/custom_textfield.dart';

class AddTodoWidescreen extends StatelessWidget {
  AddTodoWidescreen({super.key});

  final homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text(
          "Add New Todo",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF6F02AD),
        centerTitle: true,
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: 900,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                  color: Colors.black12,
                ),
              ],
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left column (details)
                Expanded(
                  flex: 2,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Todo Details',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: homeController.txtTitle,
                        label: "Title",
                      ),
                      const SizedBox(height: 16),
                      CustomTextField(
                        controller: homeController.txtDescription,
                        label: "Description (optional)",
                      ),
                      const SizedBox(height: 32),
                      Text(
                        'Category',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 16),
                      Obx(
                        () => CustomDropdown(
                          label: "Select Category",
                          items: homeController.categories,
                          value: homeController.selectedCategory.value.isEmpty
                              ? null
                              : homeController.selectedCategory.value,
                          onChanged: (value) {
                            homeController.selectedCategory.value =
                                value ?? "";
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 40),

                // Right column (overview + button)
                Expanded(
                  flex: 1,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: const [
                          Text(
                            'Overview',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 20),
                          Icon(
                            Icons.note_add,
                            size: 120,
                            color: Color(0xFF6F02AD),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "Create a new task here",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF6F02AD),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),

                      // Bottom button
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: ElevatedButton(
                          onPressed: homeController.addTodo,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF85119C),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 18,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            "Add Todo",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

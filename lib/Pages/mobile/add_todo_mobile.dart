import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/controllers/home_controller.dart';
import 'package:group_inshallah/widgets/custom_dropdown.dart';
import 'package:group_inshallah/widgets/custom_textfield.dart';

class AddTodoMobile extends StatelessWidget {
  AddTodoMobile({super.key});

  final homeController = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text(
          "Add New Todo",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: const Color(0xFF6F02AD),
        centerTitle: true,
        elevation: 0,
        
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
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
              const SizedBox(height: 24),
          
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
                    homeController.selectedCategory.value = value ?? "";
                  },
                ),
              ),

              const SizedBox(height: 32),

              // --- Section 3: Action Button ---
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: homeController.addTodo,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF85119C),
                    padding: const EdgeInsets.symmetric(vertical: 16),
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
      ),
    );
  }
}

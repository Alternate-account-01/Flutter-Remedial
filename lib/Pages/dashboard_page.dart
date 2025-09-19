import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/todo_controller.dart';
import 'home_page.dart';
import 'profile_page.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final menuController = Get.put(TodoController());

  final List<Widget> pages = [
    HomePage(),    
    ProfilePage(), 
  ];

  final List<String> titles = const ["Taskbar", "Profile"];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: Text(
            titles[menuController.selectedIndex.value],
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF6F02AD),
        ),
        body: pages[menuController.selectedIndex.value],
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16),
              topRight: Radius.circular(16),
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            currentIndex: menuController.selectedIndex.value,
            onTap: menuController.changeTab,
            selectedItemColor: const Color.fromARGB(255, 111, 2, 173),
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
              BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
            ],
          ),
        ),
      ),
    );
  }
}

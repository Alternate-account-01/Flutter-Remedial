import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/controllers/nav_controller.dart';

class DashboardMobile extends StatelessWidget {
  DashboardMobile({super.key});

  final menucontroller = Get.find<NavController>();

  @override
  Widget build(BuildContext context) {
  
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: Text(
            menucontroller.titles[menucontroller.selectedIndex.value],
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF6F02AD),
        ),

        body: menucontroller.pages[menucontroller.selectedIndex.value],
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
            currentIndex: menucontroller.selectedIndex.value,
            onTap: menucontroller.changeTab,
            selectedItemColor: const Color.fromARGB(255, 111, 2, 173),
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "List"),
              BottomNavigationBarItem(
                icon: Icon(Icons.history),
                label: "History",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: "Profile",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

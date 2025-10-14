import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/controllers/nav_controller.dart';

class DashboardWidescreen extends StatelessWidget {
  DashboardWidescreen({super.key});

  final menucontroller = Get.find<NavController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.grey[300],
        body: Center(
          child: Container(
            margin: const EdgeInsets.all(0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: Scaffold(
                backgroundColor: Colors.grey[200],
                appBar: AppBar(
                  title: Text(
                    menucontroller.titles[menucontroller.selectedIndex.value],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  centerTitle: true,
                  backgroundColor: const Color(0xFF6F02AD),
                  elevation: 3,
                  toolbarHeight: 48,
                ),
                body: menucontroller.pages[menucontroller.selectedIndex.value],


                bottomNavigationBar: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),

                  
                  child: BottomNavigationBar(
                    backgroundColor: Colors.white,
                    elevation: 6,
                    currentIndex: menucontroller.selectedIndex.value,
                    onTap: menucontroller.changeTab,
                    selectedItemColor: const Color(0xFF6F02AD),
                    unselectedItemColor: Colors.grey,
                    iconSize: 22,
                    selectedFontSize: 11,
                    unselectedFontSize: 10,
                    type: BottomNavigationBarType.fixed,
                    items: const [
                      BottomNavigationBarItem(
                        icon: Icon(Icons.home),
                        label: "List",
                      ),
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
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:group_inshallah/Pages/history_page.dart';
import '../controllers/nav_controller.dart';
import 'home_page.dart';
import 'profile_page.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final menucontroller = Get.put(NavController());

  final List<Widget> pages = [HomePage(), HistoryPage(), ProfilePage()];

  final List<String> titles = const ["List", "History", "Profile"];

  @override
  Widget build(BuildContext context) {
    //title changes in different pages
    return Obx(
      () => Scaffold(
        backgroundColor: Colors.grey[200],
        appBar: AppBar(
          title: Text(
            titles[menucontroller.selectedIndex.value],
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          backgroundColor: const Color(0xFF6F02AD),
        ),

        //displays the pagess
        body: pages[menucontroller.selectedIndex.value],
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
          //self explanatory
          child: BottomNavigationBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            currentIndex: menucontroller.selectedIndex.value,
            onTap: menucontroller.changeTab,
            selectedItemColor: const Color.fromARGB(255, 111, 2, 173),
            unselectedItemColor: Colors.grey,
            items: const [
              BottomNavigationBarItem(icon: Icon(Icons.home), label: "List"),
              BottomNavigationBarItem(icon: Icon(Icons.history),label: "History",),
              BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile",)
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import '../Pages/history_page.dart';
import '../Pages/home_page.dart';
import '../Pages/profile_page.dart';

class NavController extends GetxController {
  var selectedIndex = 0.obs;

  final List<String> titles = ["List", "History", "Profile"];
  
  final List<Widget> pages = [
    HomePage(), 
    HistoryPage(), 
    ProfilePage()
  ];
  
  void changeTab(int index) {
    selectedIndex.value = index;
  }

  var ismobile = true.obs;

  void updatelayout(BoxConstraints constraints) {
    ismobile.value = constraints.maxWidth < 800;
  }
}

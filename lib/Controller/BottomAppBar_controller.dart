import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamic_project/View/Screens/Home/HomePage.dart';
import 'package:islamic_project/View/Screens/PrayerTime/PrayrsTimePage.dart';
import 'package:islamic_project/View/Screens/Settings/Settings.dart';

class BottomappbarController extends GetxController {
  int selected = 0;
  final controller = PageController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  thedepartmen(index) {  
    selected = index;
    update();
  }

  // int current = 0;
  List<String> names = ["18".tr, "19".tr, "17".tr]; // Home, Prayer Times, Settings
  List<Widget> pages = [Homepage(), PrayerTimePage(), Settings()];
  List<IconData> pagesIcon = [
    Icons.home,
    Icons.mosque,
    // Icons.scanner,
    // Icons.notifications,
    Icons.settings,
  ];
  // @override
  changePage(int val) {
    selected = val;
    update();
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TasbihController extends GetxController { 
  List<DhikrCounter> dhikrCounters = [
    DhikrCounter("20".tr, 0),
    DhikrCounter("21".tr, 0),
    DhikrCounter("22".tr, 0),
    DhikrCounter("23".tr, 0),
    DhikrCounter("24".tr, 0),
    DhikrCounter("25".tr, 0),
  ];

  int currentDhikrIndex = 0;

  String get currentDhikr => dhikrCounters[currentDhikrIndex].dhikr;

  int getCurrentCounter() => dhikrCounters[currentDhikrIndex].counter;

  void incrementCounter() {
    dhikrCounters[currentDhikrIndex].counter++;
    update();
  }

  void resetCurrentCounter() {
    dhikrCounters[currentDhikrIndex].counter = 0;
    update();
  }

  void changeDhikr() {
    currentDhikrIndex = (currentDhikrIndex + 1) % dhikrCounters.length;
    update();
  }

  Widget buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).primaryColorLight,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Theme.of(context).primaryColor, size: 20),
            SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DhikrCounter {
  final String dhikr;
  int counter;

  DhikrCounter(this.dhikr, this.counter);
}

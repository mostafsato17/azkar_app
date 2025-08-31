import 'dart:ui';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:islamic_project/Controller/HomeControllers/azkarController.dart';
import 'package:islamic_project/Core/Shared/all_in_one_scaffold_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyWidget extends StatelessWidget {
  const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AzkarcontrollerTemp());
    return GetBuilder<AzkarcontrollerTemp>(
      builder: (controller) {
        return ScaffoldUpgrade(
          body: Column(
            children: [
              IconButton(
                onPressed: () {
                  _showBlurredOverlay(context);
                },
                icon: Icon(Icons.account_circle_outlined),
              ),
            ],
          ),
        );
      },
    );
  }
}

void _showBlurredOverlay(BuildContext context) {
  showDialog(
    context: context,
    barrierColor: Colors.black.withOpacity(0.5),
    builder: (BuildContext context) {
      return BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: Dialog(
          backgroundColor: Theme.of(context).primaryColorLight,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Container(
            padding: EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "أضف ملاحظاتك التي تريدها",
                  style: TextStyle(fontSize: 18, color: Colors.blue),
                  textAlign: TextAlign.right,
                ),

                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: Text("أرسل ملاحظاتك"),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

void savePreferences() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  await prefs.setStringList('favorites', ['item1', 'item2']);

  await prefs.setBool('darkMode', true);
  await prefs.setString('language', 'en');

  await prefs.setDouble('latitude', 36.7525);
  await prefs.setDouble('longitude', 3.0420);
}

void loadPreferences() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  List<String>? favorites = prefs.getStringList('favorites');

  bool darkMode = prefs.getBool('darkMode') ?? false;
  String language = prefs.getString('language') ?? 'en';

  double latitude = prefs.getDouble('latitude') ?? 0.0;
  double longitude = prefs.getDouble('longitude') ?? 0.0;

  print('Favorites: $favorites');
  print('Dark Mode: $darkMode');
  print('Language: $language');
  print('Location: ($latitude, $longitude)');
}

void clearPreferences() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  await prefs.remove('favorites');
  await prefs.remove('darkMode');
  await prefs.remove('language');
  await prefs.remove('latitude');
  await prefs.remove('longitude');
}

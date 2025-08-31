import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamic_project/themes/dark_mode.dart';
import 'package:islamic_project/themes/light_mode.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends GetxController { 
  ThemeData? _themeData;
  bool? _isDarkMode;

  ThemeController() {
    loadThemeFromPrefs();  
  }

  ThemeData get theme => _themeData ?? lightMode; 
  bool get isDarkMode => _isDarkMode ?? false;

  Future<void> loadThemeFromPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();  
    _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    _themeData = _isDarkMode! ? darkMode : lightMode;
    update();
  }

  Future<void> saveThemeToPrefs() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode!);
  }

  void toggleTheme() {
    _isDarkMode = !_isDarkMode!;
    _themeData = _isDarkMode! ? darkMode : lightMode;
    saveThemeToPrefs();
    update();
  }
}
 
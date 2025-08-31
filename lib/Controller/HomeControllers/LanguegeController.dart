// import 'package:get/get.dart';
// import 'package:islamic_project/Core/Localasation/Trans_controller.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class Languegecontroller extends GetxController {
//   bool isar = true;
//   bool isArabic = true;
//   final TransController transController = Get.put(TransController());
//   late SharedPreferences prefs;

//   @override
//   void onInit() async {
//     prefs = await SharedPreferences.getInstance();
//     super.onInit();
//   }

//   xxx() async {
//     String? appLanguage = prefs.getString("lang");
//     (appLanguage == "en" ? isar = false : isar = true);
//     update();
//   }

//   void toggleLanguage() {
//     isArabic = !isArabic;
//     final lang = isArabic ? 'ar' : 'en';
//     transController.changeLang(lang);
//     xxx();
//     update();
//   }
// }
import 'package:get/get.dart';
import 'package:islamic_project/Core/Localasation/Trans_controller.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Languegecontroller extends GetxController {
  bool isar = true;
  bool isArabic = true;
  final TransController transController = Get.put(TransController());
  SharedPreferences? prefs; // Make it nullable

  @override
  void onInit() async {
    await initializePrefs();
    super.onInit();
  }

  Future<void> initializePrefs() async {
    prefs = await SharedPreferences.getInstance();
    await loadLanguage();
  }

  Future<void> loadLanguage() async {
    String? appLanguage = prefs?.getString("lang");
    isar = appLanguage != "en";
    isArabic = appLanguage != "en";
    update();
  }

  Future<void> toggleLanguage() async {
    if (prefs == null) {
      await initializePrefs();
    }
    isArabic = !isArabic;
    final lang = isArabic ? 'ar' : 'en';
    await prefs?.setString("lang", lang);
    transController.changeLang(lang);
    await loadLanguage();
  }

  bool get isEnglish => prefs?.getString("lang") == "en";
}
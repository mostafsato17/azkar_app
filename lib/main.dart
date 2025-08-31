import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamic_project/Core/Localasation/Trans_controller.dart';
import 'package:islamic_project/Core/Localasation/Translation.dart';
import 'package:islamic_project/Core/services/servises.dart';
import 'package:islamic_project/View/Screens/HomeScreens.dart';
import 'package:islamic_project/themes/theme_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initservice();
  Get.put(ThemeController());
  Get.put(TransController());
  runApp(const MyApp());
  // runApp(
  //   ChangeNotifierProvider(create: (_) => ThemeProvider(), child: MyApp()),
  // );
}

class MyApp extends StatefulWidget { 
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    Get.put(Transleter());

    return GetBuilder<ThemeController>(
      builder: (controller) {
        return GetMaterialApp(
          translations: Transleter(),
          locale: Get.find<TransController>().language,
          debugShowCheckedModeBanner: false,
          theme: controller.theme,
          home: Directionality(
            textDirection: TextDirection.ltr,
            child: Scaffold(
              body: Homescreens(),
            ),
          ),
        );
      },
    );
  }
}

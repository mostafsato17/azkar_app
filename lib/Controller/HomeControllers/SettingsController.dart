import 'package:get/get.dart';
import 'package:islamic_project/Core/services/servises.dart';

abstract class Settingscontroller extends GetxController {}

class SettingscontrollerTemp extends Settingscontroller {
  Myservicec myservicec = Get.find();
  bool isActive = false;
  Map<String, bool> settings = {};

  @override
  void onInit() {
    loadSettings();
    super.onInit();
  }

  void onTapFunction(String key) async { 
    bool current = settings[key] ?? false;
    settings[key] = !current;
    update();

    await myservicec.sharedd.setBool(key, settings[key]!);
  }

  void loadSettings() async {
    final keys = ['الفجر', 'الظهر', 'العصر', 'المغرب', 'العشاء'];
    for (var key in keys) {
      settings[key] = myservicec.sharedd.getBool(key) ?? false;
    }
    print(settings);
    update();
  }

  bool getSetting(String key) {
    return settings[key] ?? false;
  }

  void toggleVolume(String name) async {
    bool current = settings[name] ?? false;
    settings[name] = !current;
    update(['volume-$name']); // Use ID to update only this part
    await myservicec.sharedd.setBool(name, settings[name]!);
  }
}

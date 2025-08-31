import 'package:get/get.dart';

abstract class Calendercontroller extends GetxController {
  changeToFalse();
  changeToTrue();
}

class CalendercontrollerTemp extends Calendercontroller {
  bool? isSelected;

  @override
  void onInit() async {
    isSelected = false;
    super.onInit();
  }

  @override
  changeToFalse() {
    isSelected = false;
    update();
  }

  @override
  changeToTrue() {
    isSelected = true;
    update();
  }
}

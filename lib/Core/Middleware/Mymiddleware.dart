import 'package:islamic_project/Core/Constant/approutes.dart';
import 'package:islamic_project/Core/services/servises.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Mymiddleware extends GetMiddleware {
  @override
  int? priority = 1;
  Myservicec myservicec = Get.find();
  @override
  RouteSettings? redirect(String? route) {
    if (myservicec.sharedd.getString("step") == "2") {
      return const RouteSettings(name: Approutes.Homescreen);
    }
    if (myservicec.sharedd.getString("step") == "1") {
      return const RouteSettings(name: Approutes.intro);
    }
    return null;
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

Exitalert() {
  return Get.defaultDialog(
    title: "67".tr,
    middleText: "68".tr,
    actions: [
      ElevatedButton(
          onPressed: () {
            exit(0);
          },
          child: Text("69".tr))
    ],
  );
}

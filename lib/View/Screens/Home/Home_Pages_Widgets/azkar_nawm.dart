import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamic_project/Controller/HomeControllers/azkarController.dart';
import 'package:islamic_project/Core/Shared/all_in_one_scaffold_widget.dart';
import 'package:islamic_project/Core/Shared/title_widget.dart';
import 'package:islamic_project/View/Widgets/Azkar_Widgets/adkar_fetch_data.dart';

class AzkarNawm extends StatelessWidget {
  const AzkarNawm({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AzkarcontrollerTemp());
    return ScaffoldUpgrade(
      body: Column(
        children: [
          TitleWidget(
            isTitle: false,
            name: "37".tr,
            icon: Icons.arrow_forward,
          ),
          Expanded(child: AdkarFetchData(azkarType: "37".tr)),
        ],
      ),
    );
  }
}

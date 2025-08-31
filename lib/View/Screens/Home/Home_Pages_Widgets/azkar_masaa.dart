import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamic_project/Controller/HomeControllers/azkarController.dart';
import 'package:islamic_project/Core/Shared/all_in_one_scaffold_widget.dart';
import 'package:islamic_project/Core/Shared/title_widget.dart';
import 'package:islamic_project/View/Widgets/Azkar_Widgets/adkar_fetch_data.dart';

class AzkarMasaa extends StatelessWidget {
  const AzkarMasaa({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(AzkarcontrollerTemp());
    // Get.put(Languegecontroller());

    return ScaffoldUpgrade(
      body: Column(
        children: [
          TitleWidget(isTitle: false, name: "35".tr, icon: Icons.arrow_forward), 
          //  GetBuilder<ThemeController>(
          //   builder: (controller) {
          //     return AzkarSettingMainWidget(
          //       name: "30".tr,
          //       isActive: false,
          //       leftOne: MiniCupertinoSwitch(
          //         onChanged: (bool value) {
          //           controller.toggleTheme();
          //         },
          //         value: controller.isDarkMode,
          //       ),
          //     );
          //   },
          // ),
          Expanded(child: AdkarFetchData(azkarType: "35".tr)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamic_project/Controller/HomeControllers/azkarController.dart';
import 'package:islamic_project/Core/Shared/all_in_one_scaffold_widget.dart';
import 'package:islamic_project/Core/Shared/title_widget.dart';
import 'package:islamic_project/View/Screens/Settings/ErrorWidget.dart';
import 'package:islamic_project/View/Screens/Settings/LoadingWidget.dart';
import 'package:islamic_project/View/Widgets/Azkar_Widgets/adkar_widget.dart';

class AzkarOthers extends StatelessWidget {
  const AzkarOthers({super.key});

  @override 
  Widget build(BuildContext context) {
    Get.put(AzkarcontrollerTemp());
    return ScaffoldUpgrade(
      body: Column(
        children: [
          TitleWidget(isTitle: false, name: '43'.tr, icon: Icons.arrow_forward),
          Expanded(
            child: GetBuilder<AzkarcontrollerTemp>(
              builder: (controller) {
                if (!controller.hasTimedOut) {
                  return buildLoadingWidget(
                    name: 'جاري تحميل الأذكار',
                    isLoad: false,
                  );
                } else if (controller.responseBody != null) {
                  List<dynamic> combinedAzkarList = [];

                  if (controller.responseBody!["62".tr] != null) {
                    combinedAzkarList.addAll(controller.responseBody!["62".tr]);
                  }

                  if (controller
                          .responseBody!["أذكار بعد السلام من الصلاة المفروضة"] !=
                      null) {
                    combinedAzkarList.addAll(
                      controller
                          .responseBody!["أذكار بعد السلام من الصلاة المفروضة"],
                    );
                  }

                  if (combinedAzkarList.isNotEmpty) {
                    return ListView.builder(
                      itemCount: combinedAzkarList.length,
                      itemBuilder: (context, index) {
                        return AdkarWidget(
                          id: combinedAzkarList[index]['id'],
                          zkr: combinedAzkarList[index]['content'],
                          count: combinedAzkarList[index]['count'],
                          zkrCategory: combinedAzkarList[index]['category'],
                        );
                      },
                    );
                  } else {
                    return buildErrorWidget(
                      onPressed: () => controller.fetchAzkar(),
                    );
                  }
                } else {
                  return buildErrorWidget(
                    onPressed: () => controller.fetchAzkar(),
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}

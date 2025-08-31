import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamic_project/Controller/HomeControllers/HomePageController.dart';
import 'package:islamic_project/Controller/HomeControllers/countDownController.dart';
import 'package:islamic_project/Core/Shared/all_in_one_scaffold_widget.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/adia_all.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/azkar_masaa.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/azkar_nawm.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/azkar_others.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/azkar_sabah.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/tasbih.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/Favorite.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/calender.dart';
import 'package:islamic_project/View/Screens/Home/Home_Pages_Widgets/near_mosque.dart';
import 'package:islamic_project/View/Screens/Settings/ErrorWidget.dart';
import 'package:islamic_project/View/Screens/Settings/LoadingWidget.dart';
import 'package:islamic_project/View/Widgets/PrayerTime_Widgets/prayer_time_current_place.dart';
import 'package:islamic_project/View/Widgets/home_Widgets/home_banner_widget.dart';
import 'package:islamic_project/View/Widgets/home_Widgets/homa_all_prayer_banner_widget.dart';
import 'package:islamic_project/View/Widgets/home_Widgets/home_all_the_adkar_widget.dart';
import 'package:islamic_project/View/Widgets/home_Widgets/home_middle_banner_widget.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomepagecontrollerTemp());
    Get.put(CountdownController());

    return ScaffoldUpgrade(
      body: GetBuilder<HomepagecontrollerTemp>(
        builder: (controller) {
          if (!controller.hasTimedOut) {
            return buildLoadingWidget(name: 'جاري تحميل الواجهة', isLoad: true);
          } else if (!controller.isDataLoaded) {
            return buildErrorWidget();
          } else {
            return SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  const PrayerTimeCurrentPlace(),
                  const SizedBox(height: 8),

                  PrayerTimesWidget(),

                  HomeMiddleBannerWidget(),

                  const HomeAllPrayerBannerWidget(),
                  Wrap(
                    children: [
                      HomeAllTheAdkarWidget(
                        name: '35'.tr,
                        image: 'moon',
                        onTap: () {
                          Get.to(AzkarMasaa());
                        },
                      ),
                      HomeAllTheAdkarWidget(
                        name: '36'.tr,
                        image: 'sun',
                        onTap: () {
                          Get.to(AzkarSabah());
                        },
                      ),
                      HomeAllTheAdkarWidget(
                        name: '37'.tr,
                        image: 'salat',
                        onTap: () {
                          Get.to(AzkarNawm());
                        },
                      ),
                      HomeAllTheAdkarWidget(
                        name: '38'.tr,
                        image: 'duaa',
                        onTap: () {
                          Get.to(AdiaAll());
                        },
                      ),
                      HomeAllTheAdkarWidget(
                        name: '39'.tr,
                        image: 'tasbih',
                        onTap: () {
                          Get.to(Tasbih());
                        },
                      ),
                      HomeAllTheAdkarWidget(
                        name: '40'.tr,
                        image: 'takwim',
                        onTap: () {
                          Get.to(Calender());
                        },
                      ),
                      HomeAllTheAdkarWidget(
                        name: '41'.tr,
                        image: 'heart',
                        onTap: () {
                          Get.to(Favorite());
                        },
                      ),
                      HomeAllTheAdkarWidget(
                        name: '42'.tr,
                        image: 'mosq',
                        onTap: () {
                          Get.to(NearMosque());
                        },
                      ),
                      HomeAllTheAdkarWidget(
                        name: '43'.tr,
                        image: 'book',
                        onTap: () {
                          Get.to(AzkarOthers());
                        },
                      ),
                    ],
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}

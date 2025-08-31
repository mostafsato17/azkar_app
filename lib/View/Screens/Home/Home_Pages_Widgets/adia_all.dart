import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:islamic_project/Controller/HomeControllers/DuaaController.dart';
import 'package:islamic_project/Core/Shared/all_in_one_scaffold_widget.dart';
import 'package:islamic_project/Core/Shared/title_widget.dart';
import 'package:islamic_project/Data/Duaa_data.dart';
import 'package:islamic_project/View/Widgets/Azkar_Widgets/adkar_widget.dart';

class AdiaAll extends StatelessWidget {
  const AdiaAll({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(Duaacontroller());
    return ScaffoldUpgrade(
      body: Column(
        children: [
          TitleWidget(isTitle: false, name: "38".tr, icon: Icons.arrow_forward),
          Expanded(
            child: ListView.builder(
              itemCount: duas.length,
              itemBuilder: (context, index) {
                final dua = duas[index];
                return AdkarWidget(
                  id: dua['id'],
                  zkr: dua['text'],
                  count: dua['count'],
                  zkrCategory: dua['category'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

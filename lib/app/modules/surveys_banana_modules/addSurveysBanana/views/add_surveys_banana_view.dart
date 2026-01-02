import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/constants/app_colors.dart';
import '../../../../data/partials/surveys_banana_partials/formulaire_banana.dart';
import '../controllers/add_surveys_banana_controller.dart';

class AddSurveysBananaView extends GetView<AddSurveysBananaController> {
  const AddSurveysBananaView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'survs'.tr,
        ),
        // centerTitle: true,
        backgroundColor: AppColors.waveGreenColor,
        foregroundColor: AppColors.waveWhiteColor,
        actions: [
          DropdownButton(
              iconSize: 35,
              hint: Text(
                'language'.tr,
                style: TextStyle(color: AppColors.waveWhiteColor),
              ),
              items: [
                buildDropItem('English', 'en'),
                buildDropItem('Français', 'fr'),
              ],
              onChanged: (value) {
                Get.updateLocale(Locale(value));
              })
        ],
      ),
      body: SurveyPaginationBanana(),
    );
  }

  DropdownMenuItem buildDropItem(String langue, String value) {
    return DropdownMenuItem(
      value: value,
      child: Text(
        langue,
        style: const TextStyle(fontSize: 20, color: Colors.black),
      ),
    );
  }
}

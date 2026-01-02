import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../modules/surveys_banana_modules/addSurveysBanana/controllers/general_information_banana_controller.dart';
import '../modules/surveys_cassava_modules/addSurveysCassava/controllers/general_information_controller.dart';

final GeneralInformationController generalInformationController =
    Get.put(GeneralInformationController());

final GeneralInformationControllerBanana generalInformationControllerBanana =
    Get.put(GeneralInformationControllerBanana());

class Functions {
  static Future<void> selectDatePage1(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: generalInformationController.selectedDatePage1.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null &&
        picked != generalInformationController.selectedDatePage1.value) {
      generalInformationController.updateDatePage1(picked);
    }
  }

  static Future<void> selectTimePage1(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: generalInformationController.selectedTimePage1.value,
    );
    if (picked != null &&
        picked != generalInformationController.selectedTimePage1.value) {
      generalInformationController.updateTime(picked);
    }
  }
}

class FunctionsBanana {
  static Future<void> selectDatePage1(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: generalInformationControllerBanana.selectedDatePage1.value,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null &&
        picked != generalInformationControllerBanana.selectedDatePage1.value) {
      generalInformationControllerBanana.updateDatePage1(picked);
    }
  }

  static Future<void> selectTimePage1(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: generalInformationControllerBanana.selectedTimePage1.value,
    );
    if (picked != null &&
        picked != generalInformationControllerBanana.selectedTimePage1.value) {
      generalInformationControllerBanana.updateTime(picked);
    }
  }
}

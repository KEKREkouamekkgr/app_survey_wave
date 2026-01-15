import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant27.dart';

class Plant27ControllerBanana extends GetxController {
  final ImagePickerPlant27Controller imagePickerPlant27Controller =
      Get.put(ImagePickerPlant27Controller());
  //TODO: Implement SurveyController
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

// Variable observable pour le bouton radio sélectionné
  final TextEditingController totalSuckerNumberPlant27Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant27Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant27 = RxnString();

  var no_symptomsPlant27 = false.obs;
  var bunchingPlant27 = false.obs;
  var dotDashSymptomsOnLeavesPlant27 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked = false.obs;
  final selectedOptionSeverityScorePlant27 = RxnString();
  final selectedOptionVarietyPlant27 = RxnString();
  final TextEditingController localVarietyOtherPlant27Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant27 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant27 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant27 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant27 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant27 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant27 =
      TextEditingController();
  final selectedOptionCMVPlant27 = RxnString();
  final selectedOptionBSVPlant27 = RxnString();
  final selectedOptionBXWPlant27 = RxnString();
  final selectedOptionSigatokaPlant27 = RxnString();
  final selectedOptionFusariumWiltPlant27 = RxnString();
  final TextEditingController sampleCollectedPlant27Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant27.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant27Checkbox() {
    no_symptomsPlant27.value = !no_symptomsPlant27.value;
  }

  void toggleBunchingSymptomsPlant27Checkbox() {
    bunchingPlant27.value = !bunchingPlant27.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant27Checkbox() {
    dotDashSymptomsOnLeavesPlant27.value =
        !dotDashSymptomsOnLeavesPlant27.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant27Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant27.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant27.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant27.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant27.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant27.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant27.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant27.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant27Checkboxes() {
    no_symptomsPlant27.value = false;
    bunchingPlant27.value = false;
    dotDashSymptomsOnLeavesPlant27.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked.value = false;
  }
}

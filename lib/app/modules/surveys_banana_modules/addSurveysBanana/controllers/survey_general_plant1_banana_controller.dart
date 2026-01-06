import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant01.dart';

class Plant1ControllerBanana extends GetxController {
  final ImagePickerPlant1Controller imagePickerPlant1Controller =
      Get.put(ImagePickerPlant1Controller());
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
  final TextEditingController totalSuckerNumberPlant1Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant1Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant1 = RxnString();

  var no_symptomsPlant1 = false.obs;
  var bunchingPlant1 = false.obs;
  var dotDashSymptomsOnLeavesPlant1 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked = false.obs;
  final selectedOptionSeverityScorePlant1 = RxnString();
  final selectedOptionVarietyPlant1 = RxnString();
  final TextEditingController localVarietyOtherPlant1Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant1 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant1 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant1 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant1 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant1 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant1 =
      TextEditingController();
  final selectedOptionCMVPlant1 = RxnString();
  final selectedOptionBSVPlant1 = RxnString();
  final selectedOptionBXWPlant1 = RxnString();
  final selectedOptionSigatokaPlant1 = RxnString();
  final selectedOptionFusariumWiltPlant1 = RxnString();
  final TextEditingController sampleCollectedPlant1Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant1.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant1Checkbox() {
    no_symptomsPlant1.value = !no_symptomsPlant1.value;
  }

  void toggleBunchingSymptomsPlant1Checkbox() {
    bunchingPlant1.value = !bunchingPlant1.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant1Checkbox() {
    dotDashSymptomsOnLeavesPlant1.value = !dotDashSymptomsOnLeavesPlant1.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant1Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant1.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant1.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant1.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant1.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant1.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant1.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant1.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant1Checkboxes() {
    no_symptomsPlant1.value = false;
    bunchingPlant1.value = false;
    dotDashSymptomsOnLeavesPlant1.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value = false;
  }
}

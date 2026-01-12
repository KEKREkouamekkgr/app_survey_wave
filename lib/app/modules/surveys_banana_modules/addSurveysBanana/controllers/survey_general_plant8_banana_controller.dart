import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant08.dart';

class Plant8ControllerBanana extends GetxController {
  final ImagePickerPlant8Controller imagePickerPlant8Controller =
      Get.put(ImagePickerPlant8Controller());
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
  final TextEditingController totalSuckerNumberPlant8Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant8Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant8 = RxnString();

  var no_symptomsPlant8 = false.obs;
  var bunchingPlant8 = false.obs;
  var dotDashSymptomsOnLeavesPlant8 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked = false.obs;
  final selectedOptionSeverityScorePlant8 = RxnString();
  final selectedOptionVarietyPlant8 = RxnString();
  final TextEditingController localVarietyOtherPlant8Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant8 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant8 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant8 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant8 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant8 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant8 =
      TextEditingController();
  final selectedOptionCMVPlant8 = RxnString();
  final selectedOptionBSVPlant8 = RxnString();
  final selectedOptionBXWPlant8 = RxnString();
  final selectedOptionSigatokaPlant8 = RxnString();
  final selectedOptionFusariumWiltPlant8 = RxnString();
  final TextEditingController sampleCollectedPlant8Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant8.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant8Checkbox() {
    no_symptomsPlant8.value = !no_symptomsPlant8.value;
  }

  void toggleBunchingSymptomsPlant8Checkbox() {
    bunchingPlant8.value = !bunchingPlant8.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant8Checkbox() {
    dotDashSymptomsOnLeavesPlant8.value = !dotDashSymptomsOnLeavesPlant8.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant8Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant8.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant8.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant8.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant8.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant8.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant8.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant8.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant8Checkboxes() {
    no_symptomsPlant8.value = false;
    bunchingPlant8.value = false;
    dotDashSymptomsOnLeavesPlant8.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked.value = false;
  }
}

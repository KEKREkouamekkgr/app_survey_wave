import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant21.dart';

class Plant21ControllerBanana extends GetxController {
  final ImagePickerPlant21Controller imagePickerPlant21Controller =
      Get.put(ImagePickerPlant21Controller());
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
  final TextEditingController totalSuckerNumberPlant21Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant21Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant21 = RxnString();

  var no_symptomsPlant21 = false.obs;
  var bunchingPlant21 = false.obs;
  var dotDashSymptomsOnLeavesPlant21 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked = false.obs;
  final selectedOptionSeverityScorePlant21 = RxnString();
  final selectedOptionVarietyPlant21 = RxnString();
  final TextEditingController localVarietyOtherPlant21Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant21 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant21 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant21 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant21 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant21 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant21 =
      TextEditingController();
  final selectedOptionCMVPlant21 = RxnString();
  final selectedOptionBSVPlant21 = RxnString();
  final selectedOptionBXWPlant21 = RxnString();
  final selectedOptionSigatokaPlant21 = RxnString();
  final selectedOptionFusariumWiltPlant21 = RxnString();
  final TextEditingController sampleCollectedPlant21Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant21.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant21Checkbox() {
    no_symptomsPlant21.value = !no_symptomsPlant21.value;
  }

  void toggleBunchingSymptomsPlant21Checkbox() {
    bunchingPlant21.value = !bunchingPlant21.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant21Checkbox() {
    dotDashSymptomsOnLeavesPlant21.value =
        !dotDashSymptomsOnLeavesPlant21.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant21Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant21.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant21.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant21.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant21.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant21.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant21.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant21.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant21Checkboxes() {
    no_symptomsPlant21.value = false;
    bunchingPlant21.value = false;
    dotDashSymptomsOnLeavesPlant21.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked.value = false;
  }
}

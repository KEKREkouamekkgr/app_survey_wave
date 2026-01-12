import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant09.dart';

class Plant9ControllerBanana extends GetxController {
  final ImagePickerPlant9Controller imagePickerPlant9Controller =
      Get.put(ImagePickerPlant9Controller());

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
  final TextEditingController totalSuckerNumberPlant9Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant9Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant9 = RxnString();

  var no_symptomsPlant9 = false.obs;
  var bunchingPlant9 = false.obs;
  var dotDashSymptomsOnLeavesPlant9 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked = false.obs;
  final selectedOptionSeverityScorePlant9 = RxnString();
  final selectedOptionVarietyPlant9 = RxnString();
  final TextEditingController localVarietyOtherPlant9Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant9 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant9 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant9 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant9 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant9 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant9 =
      TextEditingController();
  final selectedOptionCMVPlant9 = RxnString();
  final selectedOptionBSVPlant9 = RxnString();
  final selectedOptionBXWPlant9 = RxnString();
  final selectedOptionSigatokaPlant9 = RxnString();
  final selectedOptionFusariumWiltPlant9 = RxnString();
  final TextEditingController sampleCollectedPlant9Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant9.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant9Checkbox() {
    no_symptomsPlant9.value = !no_symptomsPlant9.value;
  }

  void toggleBunchingSymptomsPlant9Checkbox() {
    bunchingPlant9.value = !bunchingPlant9.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant9Checkbox() {
    dotDashSymptomsOnLeavesPlant9.value = !dotDashSymptomsOnLeavesPlant9.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant9Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant9.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant9.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant9.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant9.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant9.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant9.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant9.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant9Checkboxes() {
    no_symptomsPlant9.value = false;
    bunchingPlant9.value = false;
    dotDashSymptomsOnLeavesPlant9.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked.value = false;
  }
}

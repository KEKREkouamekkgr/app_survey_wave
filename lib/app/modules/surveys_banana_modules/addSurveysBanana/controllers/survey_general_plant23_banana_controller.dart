import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant23.dart';

class Plant23ControllerBanana extends GetxController {
  final ImagePickerPlant23Controller imagePickerPlant23Controller =
      Get.put(ImagePickerPlant23Controller());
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
  final TextEditingController totalSuckerNumberPlant23Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant23Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant23 = RxnString();

  var no_symptomsPlant23 = false.obs;
  var bunchingPlant23 = false.obs;
  var dotDashSymptomsOnLeavesPlant23 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked = false.obs;
  final selectedOptionSeverityScorePlant23 = RxnString();
  final selectedOptionVarietyPlant23 = RxnString();
  final TextEditingController localVarietyOtherPlant23Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant23 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant23 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant23 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant23 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant23 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant23 =
      TextEditingController();
  final selectedOptionCMVPlant23 = RxnString();
  final selectedOptionBSVPlant23 = RxnString();
  final selectedOptionBXWPlant23 = RxnString();
  final selectedOptionSigatokaPlant23 = RxnString();
  final selectedOptionFusariumWiltPlant23 = RxnString();
  final TextEditingController sampleCollectedPlant23Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant23.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant23Checkbox() {
    no_symptomsPlant23.value = !no_symptomsPlant23.value;
  }

  void toggleBunchingSymptomsPlant23Checkbox() {
    bunchingPlant23.value = !bunchingPlant23.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant23Checkbox() {
    dotDashSymptomsOnLeavesPlant23.value =
        !dotDashSymptomsOnLeavesPlant23.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant23Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant23.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant23.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant23.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant23.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant23.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant23.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant23.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant23Checkboxes() {
    no_symptomsPlant23.value = false;
    bunchingPlant23.value = false;
    dotDashSymptomsOnLeavesPlant23.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked.value = false;
  }
}

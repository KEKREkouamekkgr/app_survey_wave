import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant17.dart';

class Plant17ControllerBanana extends GetxController {
  final ImagePickerPlant17Controller imagePickerPlant17Controller =
      Get.put(ImagePickerPlant17Controller());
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
  final TextEditingController totalSuckerNumberPlant17Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant17Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant17 = RxnString();

  var no_symptomsPlant17 = false.obs;
  var bunchingPlant17 = false.obs;
  var dotDashSymptomsOnLeavesPlant17 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked = false.obs;
  final selectedOptionSeverityScorePlant17 = RxnString();
  final selectedOptionVarietyPlant17 = RxnString();
  final TextEditingController localVarietyOtherPlant17Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant17 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant17 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant17 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant17 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant17 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant17 =
      TextEditingController();
  final selectedOptionCMVPlant17 = RxnString();
  final selectedOptionBSVPlant17 = RxnString();
  final selectedOptionBXWPlant17 = RxnString();
  final selectedOptionSigatokaPlant17 = RxnString();
  final selectedOptionFusariumWiltPlant17 = RxnString();
  final TextEditingController sampleCollectedPlant17Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant17.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant17Checkbox() {
    no_symptomsPlant17.value = !no_symptomsPlant17.value;
  }

  void toggleBunchingSymptomsPlant17Checkbox() {
    bunchingPlant17.value = !bunchingPlant17.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant17Checkbox() {
    dotDashSymptomsOnLeavesPlant17.value =
        !dotDashSymptomsOnLeavesPlant17.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant17Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant17.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant17.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant17.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant17.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant17.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant17.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant17.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant17Checkboxes() {
    no_symptomsPlant17.value = false;
    bunchingPlant17.value = false;
    dotDashSymptomsOnLeavesPlant17.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked.value = false;
  }
}

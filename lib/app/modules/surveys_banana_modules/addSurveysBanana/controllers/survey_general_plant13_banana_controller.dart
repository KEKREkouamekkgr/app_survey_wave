import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant13.dart';

class Plant13ControllerBanana extends GetxController {
  final ImagePickerPlant13Controller imagePickerPlant13Controller =
      Get.put(ImagePickerPlant13Controller());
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
  final TextEditingController totalSuckerNumberPlant13Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant13Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant13 = RxnString();

  var no_symptomsPlant13 = false.obs;
  var bunchingPlant13 = false.obs;
  var dotDashSymptomsOnLeavesPlant13 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked = false.obs;
  final selectedOptionSeverityScorePlant13 = RxnString();
  final selectedOptionVarietyPlant13 = RxnString();
  final TextEditingController localVarietyOtherPlant13Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant13 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant13 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant13 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant13 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant13 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant13 =
      TextEditingController();
  final selectedOptionCMVPlant13 = RxnString();
  final selectedOptionBSVPlant13 = RxnString();
  final selectedOptionBXWPlant13 = RxnString();
  final selectedOptionSigatokaPlant13 = RxnString();
  final selectedOptionFusariumWiltPlant13 = RxnString();
  final TextEditingController sampleCollectedPlant13Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant13.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant13Checkbox() {
    no_symptomsPlant13.value = !no_symptomsPlant13.value;
  }

  void toggleBunchingSymptomsPlant13Checkbox() {
    bunchingPlant13.value = !bunchingPlant13.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant13Checkbox() {
    dotDashSymptomsOnLeavesPlant13.value =
        !dotDashSymptomsOnLeavesPlant13.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant13Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant13.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant13.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant13.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant13.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant13.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant13.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant13.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant13Checkboxes() {
    no_symptomsPlant13.value = false;
    bunchingPlant13.value = false;
    dotDashSymptomsOnLeavesPlant13.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked.value = false;
  }
}

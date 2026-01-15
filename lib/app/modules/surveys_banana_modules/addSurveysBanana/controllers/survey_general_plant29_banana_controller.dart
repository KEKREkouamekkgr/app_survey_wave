import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant29.dart';

class Plant29ControllerBanana extends GetxController {
  final ImagePickerPlant29Controller imagePickerPlant29Controller =
      Get.put(ImagePickerPlant29Controller());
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
  final TextEditingController totalSuckerNumberPlant29Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant29Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant29 = RxnString();

  var no_symptomsPlant29 = false.obs;
  var bunchingPlant29 = false.obs;
  var dotDashSymptomsOnLeavesPlant29 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked = false.obs;
  final selectedOptionSeverityScorePlant29 = RxnString();
  final selectedOptionVarietyPlant29 = RxnString();
  final TextEditingController localVarietyOtherPlant29Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant29 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant29 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant29 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant29 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant29 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant29 =
      TextEditingController();
  final selectedOptionCMVPlant29 = RxnString();
  final selectedOptionBSVPlant29 = RxnString();
  final selectedOptionBXWPlant29 = RxnString();
  final selectedOptionSigatokaPlant29 = RxnString();
  final selectedOptionFusariumWiltPlant29 = RxnString();
  final TextEditingController sampleCollectedPlant29Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant29.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant29Checkbox() {
    no_symptomsPlant29.value = !no_symptomsPlant29.value;
  }

  void toggleBunchingSymptomsPlant29Checkbox() {
    bunchingPlant29.value = !bunchingPlant29.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant29Checkbox() {
    dotDashSymptomsOnLeavesPlant29.value =
        !dotDashSymptomsOnLeavesPlant29.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant29Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant29.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant29.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant29.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant29.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant29.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant29.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant29.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant29Checkboxes() {
    no_symptomsPlant29.value = false;
    bunchingPlant29.value = false;
    dotDashSymptomsOnLeavesPlant29.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked.value = false;
  }
}

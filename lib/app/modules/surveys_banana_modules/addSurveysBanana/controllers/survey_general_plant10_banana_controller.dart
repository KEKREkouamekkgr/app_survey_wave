import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant10.dart';

class Plant10ControllerBanana extends GetxController {
  final ImagePickerPlant10Controller imagePickerPlant10Controller =
      Get.put(ImagePickerPlant10Controller());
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
  final TextEditingController totalSuckerNumberPlant10Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant10Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant10 = RxnString();

  var no_symptomsPlant10 = false.obs;
  var bunchingPlant10 = false.obs;
  var dotDashSymptomsOnLeavesPlant10 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked = false.obs;
  final selectedOptionSeverityScorePlant10 = RxnString();
  final selectedOptionVarietyPlant10 = RxnString();
  final TextEditingController localVarietyOtherPlant10Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant10 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant10 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant10 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant10 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant10 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant10 =
      TextEditingController();
  final selectedOptionCMVPlant10 = RxnString();
  final selectedOptionBSVPlant10 = RxnString();
  final selectedOptionBXWPlant10 = RxnString();
  final selectedOptionSigatokaPlant10 = RxnString();
  final selectedOptionFusariumWiltPlant10 = RxnString();
  final TextEditingController sampleCollectedPlant10Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant10.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant10Checkbox() {
    no_symptomsPlant10.value = !no_symptomsPlant10.value;
  }

  void toggleBunchingSymptomsPlant10Checkbox() {
    bunchingPlant10.value = !bunchingPlant10.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant10Checkbox() {
    dotDashSymptomsOnLeavesPlant10.value =
        !dotDashSymptomsOnLeavesPlant10.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant10Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant10.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant10.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant10.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant10.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant10.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant10.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant10.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant10Checkboxes() {
    no_symptomsPlant10.value = false;
    bunchingPlant10.value = false;
    dotDashSymptomsOnLeavesPlant10.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked.value = false;
  }
}

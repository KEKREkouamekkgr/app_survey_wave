import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant12.dart';

class Plant12ControllerBanana extends GetxController {
  final ImagePickerPlant12Controller imagePickerPlant12Controller =
      Get.put(ImagePickerPlant12Controller());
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
  final TextEditingController totalSuckerNumberPlant12Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant12Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant12 = RxnString();

  var no_symptomsPlant12 = false.obs;
  var bunchingPlant12 = false.obs;
  var dotDashSymptomsOnLeavesPlant12 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked = false.obs;
  final selectedOptionSeverityScorePlant12 = RxnString();
  final selectedOptionVarietyPlant12 = RxnString();
  final TextEditingController localVarietyOtherPlant12Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant12 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant12 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant12 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant12 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant12 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant12 =
      TextEditingController();
  final selectedOptionCMVPlant12 = RxnString();
  final selectedOptionBSVPlant12 = RxnString();
  final selectedOptionBXWPlant12 = RxnString();
  final selectedOptionSigatokaPlant12 = RxnString();
  final selectedOptionFusariumWiltPlant12 = RxnString();
  final TextEditingController sampleCollectedPlant12Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant12.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant12Checkbox() {
    no_symptomsPlant12.value = !no_symptomsPlant12.value;
  }

  void toggleBunchingSymptomsPlant12Checkbox() {
    bunchingPlant12.value = !bunchingPlant12.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant12Checkbox() {
    dotDashSymptomsOnLeavesPlant12.value =
        !dotDashSymptomsOnLeavesPlant12.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant12Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant12.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant12.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant12.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant12.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant12.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant12.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant12.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant12Checkboxes() {
    no_symptomsPlant12.value = false;
    bunchingPlant12.value = false;
    dotDashSymptomsOnLeavesPlant12.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked.value = false;
  }
}

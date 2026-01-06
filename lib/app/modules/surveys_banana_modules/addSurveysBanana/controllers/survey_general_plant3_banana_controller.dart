import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant03.dart';

class Plant3ControllerBanana extends GetxController {
  final ImagePickerPlant3Controller imagePickerPlant3Controller =
      Get.put(ImagePickerPlant3Controller());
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
  final TextEditingController totalSuckerNumberPlant3Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant3Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant3 = RxnString();

  var no_symptomsPlant3 = false.obs;
  var bunchingPlant3 = false.obs;
  var dotDashSymptomsOnLeavesPlant3 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked = false.obs;
  final selectedOptionSeverityScorePlant3 = RxnString();
  final selectedOptionVarietyPlant3 = RxnString();
  final TextEditingController localVarietyOtherPlant3Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant3 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant3 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant3 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant3 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant3 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant3 =
      TextEditingController();
  final selectedOptionCMVPlant3 = RxnString();
  final selectedOptionBSVPlant3 = RxnString();
  final selectedOptionBXWPlant3 = RxnString();
  final selectedOptionSigatokaPlant3 = RxnString();
  final selectedOptionFusariumWiltPlant3 = RxnString();
  final TextEditingController sampleCollectedPlant3Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant3.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant3Checkbox() {
    no_symptomsPlant3.value = !no_symptomsPlant3.value;
  }

  void toggleBunchingSymptomsPlant3Checkbox() {
    bunchingPlant3.value = !bunchingPlant3.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant3Checkbox() {
    dotDashSymptomsOnLeavesPlant3.value = !dotDashSymptomsOnLeavesPlant3.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant3Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant3.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant3.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant3.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant3.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant3.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant3.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant3.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant3Checkboxes() {
    no_symptomsPlant3.value = false;
    bunchingPlant3.value = false;
    dotDashSymptomsOnLeavesPlant3.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked.value = false;
  }
}

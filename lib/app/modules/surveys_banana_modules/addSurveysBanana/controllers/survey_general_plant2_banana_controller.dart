import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant02.dart';

class Plant2ControllerBanana extends GetxController {
  final ImagePickerPlant2Controller imagePickerPlant2Controller =
      Get.put(ImagePickerPlant2Controller());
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
  final TextEditingController totalSuckerNumberPlant2Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant2Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant2 = RxnString();

  var no_symptomsPlant2 = false.obs;
  var bunchingPlant2 = false.obs;
  var dotDashSymptomsOnLeavesPlant2 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked = false.obs;
  final selectedOptionSeverityScorePlant2 = RxnString();
  final selectedOptionVarietyPlant2 = RxnString();
  final TextEditingController localVarietyOtherPlant2Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant2 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant2 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant2 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant2 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant2 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant2 =
      TextEditingController();
  final selectedOptionCMVPlant2 = RxnString();
  final selectedOptionBSVPlant2 = RxnString();
  final selectedOptionBXWPlant2 = RxnString();
  final selectedOptionSigatokaPlant2 = RxnString();
  final selectedOptionFusariumWiltPlant2 = RxnString();
  final TextEditingController sampleCollectedPlant2Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant2.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant2Checkbox() {
    no_symptomsPlant2.value = !no_symptomsPlant2.value;
  }

  void toggleBunchingSymptomsPlant2Checkbox() {
    bunchingPlant2.value = !bunchingPlant2.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant2Checkbox() {
    dotDashSymptomsOnLeavesPlant2.value = !dotDashSymptomsOnLeavesPlant2.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant2Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant2.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant2.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant2.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant2.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant2.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant2.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant2.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant2Checkboxes() {
    no_symptomsPlant2.value = false;
    bunchingPlant2.value = false;
    dotDashSymptomsOnLeavesPlant2.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant07.dart';

class Plant7ControllerBanana extends GetxController {
  final ImagePickerPlant7Controller imagePickerPlant7Controller =
      Get.put(ImagePickerPlant7Controller());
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
  final TextEditingController totalSuckerNumberPlant7Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant7Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant7 = RxnString();
  var no_symptomsPlant7 = false.obs;
  var bunchingPlant7 = false.obs;
  var dotDashSymptomsOnLeavesPlant7 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked = false.obs;
  final selectedOptionSeverityScorePlant7 = RxnString();
  final selectedOptionVarietyPlant7 = RxnString();
  final TextEditingController localVarietyOtherPlant7Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant7 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant7 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant7 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant7 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant7 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant7 =
      TextEditingController();
  final selectedOptionCMVPlant7 = RxnString();
  final selectedOptionBSVPlant7 = RxnString();
  final selectedOptionBXWPlant7 = RxnString();
  final selectedOptionSigatokaPlant7 = RxnString();
  final selectedOptionFusariumWiltPlant7 = RxnString();
  final TextEditingController sampleCollectedPlant7Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant7.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant7Checkbox() {
    no_symptomsPlant7.value = !no_symptomsPlant7.value;
  }

  void toggleBunchingSymptomsPlant7Checkbox() {
    bunchingPlant7.value = !bunchingPlant7.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant7Checkbox() {
    dotDashSymptomsOnLeavesPlant7.value = !dotDashSymptomsOnLeavesPlant7.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant7Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant7.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant7.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant7.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant7.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant7.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant7.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant7.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant7Checkboxes() {
    no_symptomsPlant7.value = false;
    bunchingPlant7.value = false;
    dotDashSymptomsOnLeavesPlant7.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked.value = false;
  }
}

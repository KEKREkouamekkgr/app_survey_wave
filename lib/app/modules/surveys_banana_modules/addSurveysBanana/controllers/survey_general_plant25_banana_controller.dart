import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant25.dart';

class Plant25ControllerBanana extends GetxController {
  final ImagePickerPlant25Controller imagePickerPlant25Controller =
      Get.put(ImagePickerPlant25Controller());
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
  final TextEditingController totalSuckerNumberPlant25Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant25Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant25 = RxnString();

  var no_symptomsPlant25 = false.obs;
  var bunchingPlant25 = false.obs;
  var dotDashSymptomsOnLeavesPlant25 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked = false.obs;
  final selectedOptionSeverityScorePlant25 = RxnString();
  final selectedOptionVarietyPlant25 = RxnString();
  final TextEditingController localVarietyOtherPlant25Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant25 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant25 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant25 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant25 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant25 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant25 =
      TextEditingController();
  final selectedOptionCMVPlant25 = RxnString();
  final selectedOptionBSVPlant25 = RxnString();
  final selectedOptionBXWPlant25 = RxnString();
  final selectedOptionSigatokaPlant25 = RxnString();
  final selectedOptionFusariumWiltPlant25 = RxnString();
  final TextEditingController sampleCollectedPlant25Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant25.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant25Checkbox() {
    no_symptomsPlant25.value = !no_symptomsPlant25.value;
  }

  void toggleBunchingSymptomsPlant25Checkbox() {
    bunchingPlant25.value = !bunchingPlant25.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant25Checkbox() {
    dotDashSymptomsOnLeavesPlant25.value =
        !dotDashSymptomsOnLeavesPlant25.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant25Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant25.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant25.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant25.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant25.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant25.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant25.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant25.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant25Checkboxes() {
    no_symptomsPlant25.value = false;
    bunchingPlant25.value = false;
    dotDashSymptomsOnLeavesPlant25.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked.value = false;
  }
}

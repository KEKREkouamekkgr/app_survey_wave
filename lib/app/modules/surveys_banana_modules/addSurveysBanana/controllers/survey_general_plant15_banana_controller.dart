import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant15.dart';

class Plant15ControllerBanana extends GetxController {
  final ImagePickerPlant15Controller imagePickerPlant15Controller =
      Get.put(ImagePickerPlant15Controller());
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
  final TextEditingController totalSuckerNumberPlant15Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant15Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant15 = RxnString();

  var no_symptomsPlant15 = false.obs;
  var bunchingPlant15 = false.obs;
  var dotDashSymptomsOnLeavesPlant15 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked = false.obs;
  final selectedOptionSeverityScorePlant15 = RxnString();
  final selectedOptionVarietyPlant15 = RxnString();
  final TextEditingController localVarietyOtherPlant15Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant15 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant15 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant15 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant15 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant15 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant15 =
      TextEditingController();
  final selectedOptionCMVPlant15 = RxnString();
  final selectedOptionBSVPlant15 = RxnString();
  final selectedOptionBXWPlant15 = RxnString();
  final selectedOptionSigatokaPlant15 = RxnString();
  final selectedOptionFusariumWiltPlant15 = RxnString();
  final TextEditingController sampleCollectedPlant15Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant15.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant15Checkbox() {
    no_symptomsPlant15.value = !no_symptomsPlant15.value;
  }

  void toggleBunchingSymptomsPlant15Checkbox() {
    bunchingPlant15.value = !bunchingPlant15.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant15Checkbox() {
    dotDashSymptomsOnLeavesPlant15.value =
        !dotDashSymptomsOnLeavesPlant15.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant15Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant15.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant15.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant15.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant15.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant15.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant15.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant15.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant15Checkboxes() {
    no_symptomsPlant15.value = false;
    bunchingPlant15.value = false;
    dotDashSymptomsOnLeavesPlant15.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked.value = false;
  }
}

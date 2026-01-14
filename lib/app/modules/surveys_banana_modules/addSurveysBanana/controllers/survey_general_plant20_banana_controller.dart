import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant20.dart';

class Plant20ControllerBanana extends GetxController {
  final ImagePickerPlant20Controller imagePickerPlant20Controller =
      Get.put(ImagePickerPlant20Controller());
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
  final TextEditingController totalSuckerNumberPlant20Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant20Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant20 = RxnString();

  var no_symptomsPlant20 = false.obs;
  var bunchingPlant20 = false.obs;
  var dotDashSymptomsOnLeavesPlant20 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked = false.obs;
  final selectedOptionSeverityScorePlant20 = RxnString();
  final selectedOptionVarietyPlant20 = RxnString();
  final TextEditingController localVarietyOtherPlant20Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant20 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant20 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant20 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant20 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant20 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant20 =
      TextEditingController();
  final selectedOptionCMVPlant20 = RxnString();
  final selectedOptionBSVPlant20 = RxnString();
  final selectedOptionBXWPlant20 = RxnString();
  final selectedOptionSigatokaPlant20 = RxnString();
  final selectedOptionFusariumWiltPlant20 = RxnString();
  final TextEditingController sampleCollectedPlant20Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant20.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant20Checkbox() {
    no_symptomsPlant20.value = !no_symptomsPlant20.value;
  }

  void toggleBunchingSymptomsPlant20Checkbox() {
    bunchingPlant20.value = !bunchingPlant20.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant20Checkbox() {
    dotDashSymptomsOnLeavesPlant20.value =
        !dotDashSymptomsOnLeavesPlant20.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant20Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant20.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant20.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant20.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant20.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant20.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant20.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant20.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant20Checkboxes() {
    no_symptomsPlant20.value = false;
    bunchingPlant20.value = false;
    dotDashSymptomsOnLeavesPlant20.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked.value = false;
  }
}

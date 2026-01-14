import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant16.dart';

class Plant16ControllerBanana extends GetxController {
  final ImagePickerPlant16Controller imagePickerPlant16Controller =
      Get.put(ImagePickerPlant16Controller());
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
  final TextEditingController totalSuckerNumberPlant16Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant16Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant16 = RxnString();

  var no_symptomsPlant16 = false.obs;
  var bunchingPlant16 = false.obs;
  var dotDashSymptomsOnLeavesPlant16 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked = false.obs;
  final selectedOptionSeverityScorePlant16 = RxnString();
  final selectedOptionVarietyPlant16 = RxnString();
  final TextEditingController localVarietyOtherPlant16Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant16 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant16 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant16 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant16 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant16 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant16 =
      TextEditingController();
  final selectedOptionCMVPlant16 = RxnString();
  final selectedOptionBSVPlant16 = RxnString();
  final selectedOptionBXWPlant16 = RxnString();
  final selectedOptionSigatokaPlant16 = RxnString();
  final selectedOptionFusariumWiltPlant16 = RxnString();
  final TextEditingController sampleCollectedPlant16Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant16.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant16Checkbox() {
    no_symptomsPlant16.value = !no_symptomsPlant16.value;
  }

  void toggleBunchingSymptomsPlant16Checkbox() {
    bunchingPlant16.value = !bunchingPlant16.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant16Checkbox() {
    dotDashSymptomsOnLeavesPlant16.value =
        !dotDashSymptomsOnLeavesPlant16.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant16Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant16.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant16.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant16.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant16.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant16.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant16.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant16.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant16Checkboxes() {
    no_symptomsPlant16.value = false;
    bunchingPlant16.value = false;
    dotDashSymptomsOnLeavesPlant16.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked.value = false;
  }
}

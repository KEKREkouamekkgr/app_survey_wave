import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant30.dart';

class Plant30ControllerBanana extends GetxController {
  final ImagePickerPlant30Controller imagePickerPlant30Controller =
      Get.put(ImagePickerPlant30Controller());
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
  final TextEditingController totalSuckerNumberPlant30Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant30Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant30 = RxnString();

  var no_symptomsPlant30 = false.obs;
  var bunchingPlant30 = false.obs;
  var dotDashSymptomsOnLeavesPlant30 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked = false.obs;
  final selectedOptionSeverityScorePlant30 = RxnString();
  final selectedOptionVarietyPlant30 = RxnString();
  final TextEditingController localVarietyOtherPlant30Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant30 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant30 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant30 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant30 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant30 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant30 =
      TextEditingController();
  final selectedOptionCMVPlant30 = RxnString();
  final selectedOptionBSVPlant30 = RxnString();
  final selectedOptionBXWPlant30 = RxnString();
  final selectedOptionSigatokaPlant30 = RxnString();
  final selectedOptionFusariumWiltPlant30 = RxnString();
  final TextEditingController sampleCollectedPlant30Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant30.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant30Checkbox() {
    no_symptomsPlant30.value = !no_symptomsPlant30.value;
  }

  void toggleBunchingSymptomsPlant30Checkbox() {
    bunchingPlant30.value = !bunchingPlant30.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant30Checkbox() {
    dotDashSymptomsOnLeavesPlant30.value =
        !dotDashSymptomsOnLeavesPlant30.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant30Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant30.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant30.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant30.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant30.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant30.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant30.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant30.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant30Checkboxes() {
    no_symptomsPlant30.value = false;
    bunchingPlant30.value = false;
    dotDashSymptomsOnLeavesPlant30.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked.value = false;
  }
}

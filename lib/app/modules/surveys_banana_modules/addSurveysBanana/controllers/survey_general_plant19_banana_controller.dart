import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant19.dart';

class Plant19ControllerBanana extends GetxController {
  final ImagePickerPlant19Controller imagePickerPlant19Controller =
      Get.put(ImagePickerPlant19Controller());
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
  final TextEditingController totalSuckerNumberPlant19Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant19Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant19 = RxnString();

  var no_symptomsPlant19 = false.obs;
  var bunchingPlant19 = false.obs;
  var dotDashSymptomsOnLeavesPlant19 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked = false.obs;
  final selectedOptionSeverityScorePlant19 = RxnString();
  final selectedOptionVarietyPlant19 = RxnString();
  final TextEditingController localVarietyOtherPlant19Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant19 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant19 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant19 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant19 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant19 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant19 =
      TextEditingController();
  final selectedOptionCMVPlant19 = RxnString();
  final selectedOptionBSVPlant19 = RxnString();
  final selectedOptionBXWPlant19 = RxnString();
  final selectedOptionSigatokaPlant19 = RxnString();
  final selectedOptionFusariumWiltPlant19 = RxnString();
  final TextEditingController sampleCollectedPlant19Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant19.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant19Checkbox() {
    no_symptomsPlant19.value = !no_symptomsPlant19.value;
  }

  void toggleBunchingSymptomsPlant19Checkbox() {
    bunchingPlant19.value = !bunchingPlant19.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant19Checkbox() {
    dotDashSymptomsOnLeavesPlant19.value =
        !dotDashSymptomsOnLeavesPlant19.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant19Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant19.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant19.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant19.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant19.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant19.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant19.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant19.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant19Checkboxes() {
    no_symptomsPlant19.value = false;
    bunchingPlant19.value = false;
    dotDashSymptomsOnLeavesPlant19.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked.value = false;
  }
}

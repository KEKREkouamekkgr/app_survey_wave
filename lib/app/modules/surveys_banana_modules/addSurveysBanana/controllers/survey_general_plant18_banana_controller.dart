import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant18.dart';

class Plant18ControllerBanana extends GetxController {
  final ImagePickerPlant18Controller imagePickerPlant18Controller =
      Get.put(ImagePickerPlant18Controller());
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
  final TextEditingController totalSuckerNumberPlant18Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant18Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant18 = RxnString();

  var no_symptomsPlant18 = false.obs;
  var bunchingPlant18 = false.obs;
  var dotDashSymptomsOnLeavesPlant18 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked = false.obs;
  final selectedOptionSeverityScorePlant18 = RxnString();
  final selectedOptionVarietyPlant18 = RxnString();
  final TextEditingController localVarietyOtherPlant18Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant18 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant18 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant18 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant18 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant18 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant18 =
      TextEditingController();
  final selectedOptionCMVPlant18 = RxnString();
  final selectedOptionBSVPlant18 = RxnString();
  final selectedOptionBXWPlant18 = RxnString();
  final selectedOptionSigatokaPlant18 = RxnString();
  final selectedOptionFusariumWiltPlant18 = RxnString();
  final TextEditingController sampleCollectedPlant18Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant18.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant18Checkbox() {
    no_symptomsPlant18.value = !no_symptomsPlant18.value;
  }

  void toggleBunchingSymptomsPlant18Checkbox() {
    bunchingPlant18.value = !bunchingPlant18.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant18Checkbox() {
    dotDashSymptomsOnLeavesPlant18.value =
        !dotDashSymptomsOnLeavesPlant18.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant18Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant18.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant18.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant18.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant18.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant18.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant18.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant18.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant18Checkboxes() {
    no_symptomsPlant18.value = false;
    bunchingPlant18.value = false;
    dotDashSymptomsOnLeavesPlant18.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked.value = false;
  }
}

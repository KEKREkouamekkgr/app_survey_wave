import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant04.dart';

class Plant4ControllerBanana extends GetxController {
  final ImagePickerPlant4Controller imagePickerPlant4Controller =
      Get.put(ImagePickerPlant4Controller());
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
  final TextEditingController totalSuckerNumberPlant4Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant4Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant4 = RxnString();

  var no_symptomsPlant4 = false.obs;
  var bunchingPlant4 = false.obs;
  var dotDashSymptomsOnLeavesPlant4 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked = false.obs;
  final selectedOptionSeverityScorePlant4 = RxnString();
  final selectedOptionVarietyPlant4 = RxnString();
  final TextEditingController localVarietyOtherPlant4Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant4 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant4 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant4 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant4 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant4 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant4 =
      TextEditingController();
  final selectedOptionCMVPlant4 = RxnString();
  final selectedOptionBSVPlant4 = RxnString();
  final selectedOptionBXWPlant4 = RxnString();
  final selectedOptionSigatokaPlant4 = RxnString();
  final selectedOptionFusariumWiltPlant4 = RxnString();
  final TextEditingController sampleCollectedPlant4Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant4.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant4Checkbox() {
    no_symptomsPlant4.value = !no_symptomsPlant4.value;
  }

  void toggleBunchingSymptomsPlant4Checkbox() {
    bunchingPlant4.value = !bunchingPlant4.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant4Checkbox() {
    dotDashSymptomsOnLeavesPlant4.value = !dotDashSymptomsOnLeavesPlant4.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant4Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant4.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant4.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant4.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant4.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant4.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant4.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant4.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant4Checkboxes() {
    no_symptomsPlant4.value = false;
    bunchingPlant4.value = false;
    dotDashSymptomsOnLeavesPlant4.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked.value = false;
  }
}

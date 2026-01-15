import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant28.dart';

class Plant28ControllerBanana extends GetxController {
  final ImagePickerPlant28Controller imagePickerPlant28Controller =
      Get.put(ImagePickerPlant28Controller());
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
  final TextEditingController totalSuckerNumberPlant28Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant28Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant28 = RxnString();

  var no_symptomsPlant28 = false.obs;
  var bunchingPlant28 = false.obs;
  var dotDashSymptomsOnLeavesPlant28 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked = false.obs;
  final selectedOptionSeverityScorePlant28 = RxnString();
  final selectedOptionVarietyPlant28 = RxnString();
  final TextEditingController localVarietyOtherPlant28Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant28 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant28 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant28 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant28 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant28 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant28 =
      TextEditingController();
  final selectedOptionCMVPlant28 = RxnString();
  final selectedOptionBSVPlant28 = RxnString();
  final selectedOptionBXWPlant28 = RxnString();
  final selectedOptionSigatokaPlant28 = RxnString();
  final selectedOptionFusariumWiltPlant28 = RxnString();
  final TextEditingController sampleCollectedPlant28Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant28.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant28Checkbox() {
    no_symptomsPlant28.value = !no_symptomsPlant28.value;
  }

  void toggleBunchingSymptomsPlant28Checkbox() {
    bunchingPlant28.value = !bunchingPlant28.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant28Checkbox() {
    dotDashSymptomsOnLeavesPlant28.value =
        !dotDashSymptomsOnLeavesPlant28.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant28Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant28.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant28.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant28.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant28.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant28.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant28.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant28.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant28Checkboxes() {
    no_symptomsPlant28.value = false;
    bunchingPlant28.value = false;
    dotDashSymptomsOnLeavesPlant28.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked.value = false;
  }
}

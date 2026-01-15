import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant24.dart';

class Plant24ControllerBanana extends GetxController {
  final ImagePickerPlant24Controller imagePickerPlant24Controller =
      Get.put(ImagePickerPlant24Controller());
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
  final TextEditingController totalSuckerNumberPlant24Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant24Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant24 = RxnString();

  var no_symptomsPlant24 = false.obs;
  var bunchingPlant24 = false.obs;
  var dotDashSymptomsOnLeavesPlant24 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked = false.obs;
  final selectedOptionSeverityScorePlant24 = RxnString();
  final selectedOptionVarietyPlant24 = RxnString();
  final TextEditingController localVarietyOtherPlant24Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant24 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant24 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant24 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant24 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant24 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant24 =
      TextEditingController();
  final selectedOptionCMVPlant24 = RxnString();
  final selectedOptionBSVPlant24 = RxnString();
  final selectedOptionBXWPlant24 = RxnString();
  final selectedOptionSigatokaPlant24 = RxnString();
  final selectedOptionFusariumWiltPlant24 = RxnString();
  final TextEditingController sampleCollectedPlant24Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant24.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant24Checkbox() {
    no_symptomsPlant24.value = !no_symptomsPlant24.value;
  }

  void toggleBunchingSymptomsPlant24Checkbox() {
    bunchingPlant24.value = !bunchingPlant24.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant24Checkbox() {
    dotDashSymptomsOnLeavesPlant24.value =
        !dotDashSymptomsOnLeavesPlant24.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant24Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant24.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant24.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant24.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant24.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant24.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant24.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant24.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant24Checkboxes() {
    no_symptomsPlant24.value = false;
    bunchingPlant24.value = false;
    dotDashSymptomsOnLeavesPlant24.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked.value = false;
  }
}

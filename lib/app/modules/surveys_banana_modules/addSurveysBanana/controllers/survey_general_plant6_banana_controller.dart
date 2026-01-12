import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant06.dart';

class Plant6ControllerBanana extends GetxController {
  final ImagePickerPlant6Controller imagePickerPlant6Controller =
      Get.put(ImagePickerPlant6Controller());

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
  final TextEditingController totalSuckerNumberPlant6Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant6Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant6 = RxnString();

  var no_symptomsPlant6 = false.obs;
  var bunchingPlant6 = false.obs;
  var dotDashSymptomsOnLeavesPlant6 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked = false.obs;
  final selectedOptionSeverityScorePlant6 = RxnString();
  final selectedOptionVarietyPlant6 = RxnString();
  final TextEditingController localVarietyOtherPlant6Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant6 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant6 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant6 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant6 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant6 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant6 =
      TextEditingController();
  final selectedOptionCMVPlant6 = RxnString();
  final selectedOptionBSVPlant6 = RxnString();
  final selectedOptionBXWPlant6 = RxnString();
  final selectedOptionSigatokaPlant6 = RxnString();
  final selectedOptionFusariumWiltPlant6 = RxnString();
  final TextEditingController sampleCollectedPlant6Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant6.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant6Checkbox() {
    no_symptomsPlant6.value = !no_symptomsPlant6.value;
  }

  void toggleBunchingSymptomsPlant6Checkbox() {
    bunchingPlant6.value = !bunchingPlant6.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant6Checkbox() {
    dotDashSymptomsOnLeavesPlant6.value = !dotDashSymptomsOnLeavesPlant6.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant6Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant6.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant6.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant6.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant6.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant6.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant6.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant6.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant6Checkboxes() {
    no_symptomsPlant6.value = false;
    bunchingPlant6.value = false;
    dotDashSymptomsOnLeavesPlant6.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked.value = false;
  }
}

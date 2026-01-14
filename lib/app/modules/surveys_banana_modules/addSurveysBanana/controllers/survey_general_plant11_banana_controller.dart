import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant11.dart';

class Plant11ControllerBanana extends GetxController {
  final ImagePickerPlant11Controller imagePickerPlant11Controller =
      Get.put(ImagePickerPlant11Controller());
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
  final TextEditingController totalSuckerNumberPlant11Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant11Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant11 = RxnString();

  var no_symptomsPlant11 = false.obs;
  var bunchingPlant11 = false.obs;
  var dotDashSymptomsOnLeavesPlant11 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked = false.obs;
  final selectedOptionSeverityScorePlant11 = RxnString();
  final selectedOptionVarietyPlant11 = RxnString();
  final TextEditingController localVarietyOtherPlant11Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant11 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant11 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant11 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant11 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant11 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant11 =
      TextEditingController();
  final selectedOptionCMVPlant11 = RxnString();
  final selectedOptionBSVPlant11 = RxnString();
  final selectedOptionBXWPlant11 = RxnString();
  final selectedOptionSigatokaPlant11 = RxnString();
  final selectedOptionFusariumWiltPlant11 = RxnString();
  final TextEditingController sampleCollectedPlant11Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant11.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant11Checkbox() {
    no_symptomsPlant11.value = !no_symptomsPlant11.value;
  }

  void toggleBunchingSymptomsPlant11Checkbox() {
    bunchingPlant11.value = !bunchingPlant11.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant11Checkbox() {
    dotDashSymptomsOnLeavesPlant11.value =
        !dotDashSymptomsOnLeavesPlant11.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant11Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant11.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant11.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant11.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant11.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant11.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant11.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant11.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant11Checkboxes() {
    no_symptomsPlant11.value = false;
    bunchingPlant11.value = false;
    dotDashSymptomsOnLeavesPlant11.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked.value = false;
  }
}

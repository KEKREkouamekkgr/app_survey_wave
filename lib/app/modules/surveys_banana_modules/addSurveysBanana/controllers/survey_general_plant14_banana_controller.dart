import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant14.dart';

class Plant14ControllerBanana extends GetxController {
  final ImagePickerPlant14Controller imagePickerPlant14Controller =
      Get.put(ImagePickerPlant14Controller());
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
  final TextEditingController totalSuckerNumberPlant14Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant14Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant14 = RxnString();

  var no_symptomsPlant14 = false.obs;
  var bunchingPlant14 = false.obs;
  var dotDashSymptomsOnLeavesPlant14 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked = false.obs;
  final selectedOptionSeverityScorePlant14 = RxnString();
  final selectedOptionVarietyPlant14 = RxnString();
  final TextEditingController localVarietyOtherPlant14Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant14 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant14 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant14 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant14 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant14 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant14 =
      TextEditingController();
  final selectedOptionCMVPlant14 = RxnString();
  final selectedOptionBSVPlant14 = RxnString();
  final selectedOptionBXWPlant14 = RxnString();
  final selectedOptionSigatokaPlant14 = RxnString();
  final selectedOptionFusariumWiltPlant14 = RxnString();
  final TextEditingController sampleCollectedPlant14Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant14.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant14Checkbox() {
    no_symptomsPlant14.value = !no_symptomsPlant14.value;
  }

  void toggleBunchingSymptomsPlant14Checkbox() {
    bunchingPlant14.value = !bunchingPlant14.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant14Checkbox() {
    dotDashSymptomsOnLeavesPlant14.value =
        !dotDashSymptomsOnLeavesPlant14.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant14Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant14.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant14.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant14.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant14.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant14.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant14.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant14.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant14Checkboxes() {
    no_symptomsPlant14.value = false;
    bunchingPlant14.value = false;
    dotDashSymptomsOnLeavesPlant14.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked.value = false;
  }
}

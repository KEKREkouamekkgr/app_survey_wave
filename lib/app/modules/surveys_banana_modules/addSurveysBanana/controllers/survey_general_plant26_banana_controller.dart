import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant26.dart';

class Plant26ControllerBanana extends GetxController {
  final ImagePickerPlant26Controller imagePickerPlant26Controller =
      Get.put(ImagePickerPlant26Controller());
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
  final TextEditingController totalSuckerNumberPlant26Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant26Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant26 = RxnString();

  var no_symptomsPlant26 = false.obs;
  var bunchingPlant26 = false.obs;
  var dotDashSymptomsOnLeavesPlant26 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked = false.obs;
  final selectedOptionSeverityScorePlant26 = RxnString();
  final selectedOptionVarietyPlant26 = RxnString();
  final TextEditingController localVarietyOtherPlant26Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant26 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant26 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant26 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant26 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant26 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant26 =
      TextEditingController();
  final selectedOptionCMVPlant26 = RxnString();
  final selectedOptionBSVPlant26 = RxnString();
  final selectedOptionBXWPlant26 = RxnString();
  final selectedOptionSigatokaPlant26 = RxnString();
  final selectedOptionFusariumWiltPlant26 = RxnString();
  final TextEditingController sampleCollectedPlant26Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant26.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant26Checkbox() {
    no_symptomsPlant26.value = !no_symptomsPlant26.value;
  }

  void toggleBunchingSymptomsPlant26Checkbox() {
    bunchingPlant26.value = !bunchingPlant26.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant26Checkbox() {
    dotDashSymptomsOnLeavesPlant26.value =
        !dotDashSymptomsOnLeavesPlant26.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant26Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant26.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant26.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant26.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant26.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant26.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant26.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant26.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant26Checkboxes() {
    no_symptomsPlant26.value = false;
    bunchingPlant26.value = false;
    dotDashSymptomsOnLeavesPlant26.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked.value = false;
  }
}

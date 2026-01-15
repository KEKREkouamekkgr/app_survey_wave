import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant22.dart';

class Plant22ControllerBanana extends GetxController {
  final ImagePickerPlant22Controller imagePickerPlant22Controller =
      Get.put(ImagePickerPlant22Controller());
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
  final TextEditingController totalSuckerNumberPlant22Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant22Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant22 = RxnString();

  var no_symptomsPlant22 = false.obs;
  var bunchingPlant22 = false.obs;
  var dotDashSymptomsOnLeavesPlant22 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked = false.obs;
  final selectedOptionSeverityScorePlant22 = RxnString();
  final selectedOptionVarietyPlant22 = RxnString();
  final TextEditingController localVarietyOtherPlant22Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant22 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant22 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant22 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant22 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant22 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant22 =
      TextEditingController();
  final selectedOptionCMVPlant22 = RxnString();
  final selectedOptionBSVPlant22 = RxnString();
  final selectedOptionBXWPlant22 = RxnString();
  final selectedOptionSigatokaPlant22 = RxnString();
  final selectedOptionFusariumWiltPlant22 = RxnString();
  final TextEditingController sampleCollectedPlant22Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant22.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant22Checkbox() {
    no_symptomsPlant22.value = !no_symptomsPlant22.value;
  }

  void toggleBunchingSymptomsPlant22Checkbox() {
    bunchingPlant22.value = !bunchingPlant22.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant22Checkbox() {
    dotDashSymptomsOnLeavesPlant22.value =
        !dotDashSymptomsOnLeavesPlant22.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant22Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant22.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant22.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant22.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant22.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant22.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant22.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant22.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant22Checkboxes() {
    no_symptomsPlant22.value = false;
    bunchingPlant22.value = false;
    dotDashSymptomsOnLeavesPlant22.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked.value = false;
  }
}

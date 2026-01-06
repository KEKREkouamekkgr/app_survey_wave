import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant05.dart';

class Plant5ControllerBanana extends GetxController {
  final ImagePickerPlant5Controller imagePickerPlant5Controller =
      Get.put(ImagePickerPlant5Controller());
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
  final TextEditingController totalSuckerNumberPlant5Controller =
      TextEditingController();
  final TextEditingController surveyedSuckerPlant5Controller =
      TextEditingController();
  final selectedOptionDiseaseStatePlant5 = RxnString();

  var no_symptomsPlant5 = false.obs;
  var bunchingPlant5 = false.obs;
  var dotDashSymptomsOnLeavesPlant5 = false.obs;
  var dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked = false.obs;
  final selectedOptionSeverityScorePlant5 = RxnString();
  final selectedOptionVarietyPlant5 = RxnString();
  final TextEditingController localVarietyOtherPlant5Controller =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesLeafSheathPlant5 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesLeafSheathPlant5 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesNeckPlant5 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesNeckPlant5 =
      TextEditingController();

  final TextEditingController numberOfWinglessColoniesBaseOfPseudostemPlant5 =
      TextEditingController();
  final TextEditingController numberOfWingedColoniesBaseOfPseudostemPlant5 =
      TextEditingController();
  final selectedOptionCMVPlant5 = RxnString();
  final selectedOptionBSVPlant5 = RxnString();
  final selectedOptionBXWPlant5 = RxnString();
  final selectedOptionSigatokaPlant5 = RxnString();
  final selectedOptionFusariumWiltPlant5 = RxnString();
  final TextEditingController sampleCollectedPlant5Controller =
      TextEditingController();

  selectOptionSeverityScore(String choice) {
    selectedOptionSeverityScorePlant5.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleNoSymptomsPlant5Checkbox() {
    no_symptomsPlant5.value = !no_symptomsPlant5.value;
  }

  void toggleBunchingSymptomsPlant5Checkbox() {
    bunchingPlant5.value = !bunchingPlant5.value;
  }

  void toggledotDashSymptomsOnLeavesSymptomsPlant5Checkbox() {
    dotDashSymptomsOnLeavesPlant5.value = !dotDashSymptomsOnLeavesPlant5.value;
  }

  void toggledotDashSymptomsOnPetiolesOrPseudostemPlant5Checkbox() {
    dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked.value =
        !dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked.value;
  }

  void selectVariety(String choice) {
    selectedOptionVarietyPlant5.value = choice;
  }

  void selectOptionDiseaseState(String choice) {
    selectedOptionDiseaseStatePlant5.value = choice;
  }

  void selectedCMV(String choice) {
    selectedOptionCMVPlant5.value = choice;
  }

  void selectBSV(String choice) {
    selectedOptionBSVPlant5.value = choice;
  }

  void selectBXW(String choice) {
    selectedOptionBXWPlant5.value = choice;
  }

  void selectSigatoka(String choice) {
    selectedOptionSigatokaPlant5.value = choice;
  }

  void selectFusariumWilt(String choice) {
    selectedOptionFusariumWiltPlant5.value = choice;
  }

  void resetCmdSymptomsDescriptionPlant5Checkboxes() {
    no_symptomsPlant5.value = false;
    bunchingPlant5.value = false;
    dotDashSymptomsOnLeavesPlant5.value = false;
    dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked.value = false;
  }
}

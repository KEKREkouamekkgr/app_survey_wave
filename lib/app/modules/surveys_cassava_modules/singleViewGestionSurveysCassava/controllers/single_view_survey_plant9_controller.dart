import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant9SurveyController extends GetxController {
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
  var selectedPlant9Cultivar = "".obs;
  var whiteflyCountChoicePlant9 = "".obs;
  var selectedCmdSymptomSeverityPlant9 = 0.obs;
  var selectedCmdInfectionSourcePlant9 = "".obs;
  var selectedCmdLeafSymptomLocationPlant9 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant9 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant9 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant9 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant9 = 0.obs;

  final TextEditingController tnawl1Plant9Controller = TextEditingController();
  final TextEditingController tnawl2Plant9Controller = TextEditingController();
  final TextEditingController tnawl3Plant9Controller = TextEditingController();
  final TextEditingController tnawl4Plant9Controller = TextEditingController();
  final TextEditingController tnawl5Plant9Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant9 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant9 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant9Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant9Controller =
      TextEditingController();
  final TextEditingController sbnPlant9Controller = TextEditingController();
  final TextEditingController msiPlant9Controller = TextEditingController();

  var mosaicCMDSymptomsPlant9Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant9Checked = false.obs;
  var veinClearingCMDSymptomsPlant9Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant9Checked = false.obs;
  var filiformsCMDSymptomsPlant9Checked = false.obs;
  var diebackCMDSymptomsPlant9Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant9Cultivar(String cultivar) {
    selectedPlant9Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant9(String choice) {
    whiteflyCountChoicePlant9.value = choice;
  }

  void selectCMDSymptomSeverityPlant9(int choice) {
    selectedCmdSymptomSeverityPlant9.value = choice;
  }

  void selectCMDInfectionSourcePlant9(String choice) {
    selectedCmdInfectionSourcePlant9.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant9(String choice) {
    selectedCmdLeafSymptomLocationPlant9.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant9(int choice) {
    selectedCBSDLeafSymptomSeverityPlant9.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant9(String choice) {
    selectCBSDLeafSymptomLocationPlant9.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant9(int choice) {
    selectedCBSDStemSymptomSeverityPlant9.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant9(int choice) {
    selectedCBSDRootSymptomSeverityPlant9.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant9Checkbox() {
    mosaicCMDSymptomsPlant9Checked.value =
        !mosaicCMDSymptomsPlant9Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant9Checkbox() {
    leafDiscortionCMDSymptomsPlant9Checked.value =
        !leafDiscortionCMDSymptomsPlant9Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant9Checkbox() {
    veinClearingCMDSymptomsPlant9Checked.value =
        !veinClearingCMDSymptomsPlant9Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant9Checkbox() {
    chloroticBlotchCMDSymptomsPlant9Checked.value =
        !chloroticBlotchCMDSymptomsPlant9Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant9Checkbox() {
    filiformsCMDSymptomsPlant9Checked.value =
        !filiformsCMDSymptomsPlant9Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant9Checkbox() {
    diebackCMDSymptomsPlant9Checked.value =
        !diebackCMDSymptomsPlant9Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant9Checkboxes() {
    mosaicCMDSymptomsPlant9Checked.value = false;
    leafDiscortionCMDSymptomsPlant9Checked.value = false;
    veinClearingCMDSymptomsPlant9Checked.value = false;
    chloroticBlotchCMDSymptomsPlant9Checked.value = false;
    filiformsCMDSymptomsPlant9Checked.value = false;
    diebackCMDSymptomsPlant9Checked.value = false;
  }
}

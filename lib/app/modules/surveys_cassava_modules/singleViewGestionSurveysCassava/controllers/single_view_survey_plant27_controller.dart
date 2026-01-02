import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant27SurveyController extends GetxController {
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
  var selectedPlant27Cultivar = "".obs;
  var whiteflyCountChoicePlant27 = "".obs;
  var selectedCmdSymptomSeverityPlant27 = 0.obs;
  var selectedCmdInfectionSourcePlant27 = "".obs;
  var selectedCmdLeafSymptomLocationPlant27 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant27 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant27 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant27 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant27 = 0.obs;

  final TextEditingController tnawl1Plant27Controller = TextEditingController();
  final TextEditingController tnawl2Plant27Controller = TextEditingController();
  final TextEditingController tnawl3Plant27Controller = TextEditingController();
  final TextEditingController tnawl4Plant27Controller = TextEditingController();
  final TextEditingController tnawl5Plant27Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant27 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant27 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant27Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant27Controller =
      TextEditingController();
  final TextEditingController sbnPlant27Controller = TextEditingController();
  final TextEditingController msiPlant27Controller = TextEditingController();

  var mosaicCMDSymptomsPlant27Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant27Checked = false.obs;
  var veinClearingCMDSymptomsPlant27Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant27Checked = false.obs;
  var filiformsCMDSymptomsPlant27Checked = false.obs;
  var diebackCMDSymptomsPlant27Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant27Cultivar(String cultivar) {
    selectedPlant27Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant27(String choice) {
    whiteflyCountChoicePlant27.value = choice;
  }

  void selectCMDSymptomSeverityPlant27(int choice) {
    selectedCmdSymptomSeverityPlant27.value = choice;
  }

  void selectCMDInfectionSourcePlant27(String choice) {
    selectedCmdInfectionSourcePlant27.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant27(String choice) {
    selectedCmdLeafSymptomLocationPlant27.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant27(int choice) {
    selectedCBSDLeafSymptomSeverityPlant27.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant27(String choice) {
    selectCBSDLeafSymptomLocationPlant27.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant27(int choice) {
    selectedCBSDStemSymptomSeverityPlant27.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant27(int choice) {
    selectedCBSDRootSymptomSeverityPlant27.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant27Checkbox() {
    mosaicCMDSymptomsPlant27Checked.value =
        !mosaicCMDSymptomsPlant27Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant27Checkbox() {
    leafDiscortionCMDSymptomsPlant27Checked.value =
        !leafDiscortionCMDSymptomsPlant27Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant27Checkbox() {
    veinClearingCMDSymptomsPlant27Checked.value =
        !veinClearingCMDSymptomsPlant27Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant27Checkbox() {
    chloroticBlotchCMDSymptomsPlant27Checked.value =
        !chloroticBlotchCMDSymptomsPlant27Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant27Checkbox() {
    filiformsCMDSymptomsPlant27Checked.value =
        !filiformsCMDSymptomsPlant27Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant27Checkbox() {
    diebackCMDSymptomsPlant27Checked.value =
        !diebackCMDSymptomsPlant27Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant27Checkboxes() {
    mosaicCMDSymptomsPlant27Checked.value = false;
    leafDiscortionCMDSymptomsPlant27Checked.value = false;
    veinClearingCMDSymptomsPlant27Checked.value = false;
    chloroticBlotchCMDSymptomsPlant27Checked.value = false;
    filiformsCMDSymptomsPlant27Checked.value = false;
    diebackCMDSymptomsPlant27Checked.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant13SurveyController extends GetxController {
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
  var selectedPlant13Cultivar = "".obs;
  var whiteflyCountChoicePlant13 = "".obs;
  var selectedCmdSymptomSeverityPlant13 = 0.obs;
  var selectedCmdInfectionSourcePlant13 = "".obs;
  var selectedCmdLeafSymptomLocationPlant13 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant13 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant13 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant13 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant13 = 0.obs;

  final TextEditingController tnawl1Plant13Controller = TextEditingController();
  final TextEditingController tnawl2Plant13Controller = TextEditingController();
  final TextEditingController tnawl3Plant13Controller = TextEditingController();
  final TextEditingController tnawl4Plant13Controller = TextEditingController();
  final TextEditingController tnawl5Plant13Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant13 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant13 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant13Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant13Controller =
      TextEditingController();
  final TextEditingController sbnPlant13Controller = TextEditingController();
  final TextEditingController msiPlant13Controller = TextEditingController();

  var mosaicCMDSymptomsPlant13Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant13Checked = false.obs;
  var veinClearingCMDSymptomsPlant13Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant13Checked = false.obs;
  var filiformsCMDSymptomsPlant13Checked = false.obs;
  var diebackCMDSymptomsPlant13Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant13Cultivar(String cultivar) {
    selectedPlant13Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant13(String choice) {
    whiteflyCountChoicePlant13.value = choice;
  }

  void selectCMDSymptomSeverityPlant13(int choice) {
    selectedCmdSymptomSeverityPlant13.value = choice;
  }

  void selectCMDInfectionSourcePlant13(String choice) {
    selectedCmdInfectionSourcePlant13.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant13(String choice) {
    selectedCmdLeafSymptomLocationPlant13.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant13(int choice) {
    selectedCBSDLeafSymptomSeverityPlant13.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant13(String choice) {
    selectCBSDLeafSymptomLocationPlant13.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant13(int choice) {
    selectedCBSDStemSymptomSeverityPlant13.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant13(int choice) {
    selectedCBSDRootSymptomSeverityPlant13.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant13Checkbox() {
    mosaicCMDSymptomsPlant13Checked.value =
        !mosaicCMDSymptomsPlant13Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant13Checkbox() {
    leafDiscortionCMDSymptomsPlant13Checked.value =
        !leafDiscortionCMDSymptomsPlant13Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant13Checkbox() {
    veinClearingCMDSymptomsPlant13Checked.value =
        !veinClearingCMDSymptomsPlant13Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant13Checkbox() {
    chloroticBlotchCMDSymptomsPlant13Checked.value =
        !chloroticBlotchCMDSymptomsPlant13Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant13Checkbox() {
    filiformsCMDSymptomsPlant13Checked.value =
        !filiformsCMDSymptomsPlant13Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant13Checkbox() {
    diebackCMDSymptomsPlant13Checked.value =
        !diebackCMDSymptomsPlant13Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant13Checkboxes() {
    mosaicCMDSymptomsPlant13Checked.value = false;
    leafDiscortionCMDSymptomsPlant13Checked.value = false;
    veinClearingCMDSymptomsPlant13Checked.value = false;
    chloroticBlotchCMDSymptomsPlant13Checked.value = false;
    filiformsCMDSymptomsPlant13Checked.value = false;
    diebackCMDSymptomsPlant13Checked.value = false;
  }
}

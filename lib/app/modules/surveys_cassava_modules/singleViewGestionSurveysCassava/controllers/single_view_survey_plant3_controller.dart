import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant3SurveyController extends GetxController {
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
  var selectedPlant3Cultivar = "".obs;
  var whiteflyCountChoicePlant3 = "".obs;
  var selectedCmdSymptomSeverityPlant3 = 0.obs;
  var selectedCmdInfectionSourcePlant3 = "".obs;
  var selectedCmdLeafSymptomLocationPlant3 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant3 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant3 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant3 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant3 = 0.obs;

  final TextEditingController tnawl1Plant3Controller = TextEditingController();
  final TextEditingController tnawl2Plant3Controller = TextEditingController();
  final TextEditingController tnawl3Plant3Controller = TextEditingController();
  final TextEditingController tnawl4Plant3Controller = TextEditingController();
  final TextEditingController tnawl5Plant3Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant3 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant3 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant3Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant3Controller =
      TextEditingController();
  final TextEditingController sbnPlant3Controller = TextEditingController();
  final TextEditingController msiPlant3Controller = TextEditingController();

  var mosaicCMDSymptomsPlant3Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant3Checked = false.obs;
  var veinClearingCMDSymptomsPlant3Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant3Checked = false.obs;
  var filiformsCMDSymptomsPlant3Checked = false.obs;
  var diebackCMDSymptomsPlant3Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant3Cultivar(String cultivar) {
    selectedPlant3Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant3(String choice) {
    whiteflyCountChoicePlant3.value = choice;
  }

  void selectCMDSymptomSeverityPlant3(int choice) {
    selectedCmdSymptomSeverityPlant3.value = choice;
  }

  void selectCMDInfectionSourcePlant3(String choice) {
    selectedCmdInfectionSourcePlant3.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant3(String choice) {
    selectedCmdLeafSymptomLocationPlant3.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant3(int choice) {
    selectedCBSDLeafSymptomSeverityPlant3.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant3(String choice) {
    selectCBSDLeafSymptomLocationPlant3.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant3(int choice) {
    selectedCBSDStemSymptomSeverityPlant3.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant3(int choice) {
    selectedCBSDRootSymptomSeverityPlant3.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant3Checkbox() {
    mosaicCMDSymptomsPlant3Checked.value =
        !mosaicCMDSymptomsPlant3Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant3Checkbox() {
    leafDiscortionCMDSymptomsPlant3Checked.value =
        !leafDiscortionCMDSymptomsPlant3Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant3Checkbox() {
    veinClearingCMDSymptomsPlant3Checked.value =
        !veinClearingCMDSymptomsPlant3Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant3Checkbox() {
    chloroticBlotchCMDSymptomsPlant3Checked.value =
        !chloroticBlotchCMDSymptomsPlant3Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant3Checkbox() {
    filiformsCMDSymptomsPlant3Checked.value =
        !filiformsCMDSymptomsPlant3Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant3Checkbox() {
    diebackCMDSymptomsPlant3Checked.value =
        !diebackCMDSymptomsPlant3Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant3Checkboxes() {
    mosaicCMDSymptomsPlant3Checked.value = false;
    leafDiscortionCMDSymptomsPlant3Checked.value = false;
    veinClearingCMDSymptomsPlant3Checked.value = false;
    chloroticBlotchCMDSymptomsPlant3Checked.value = false;
    filiformsCMDSymptomsPlant3Checked.value = false;
    diebackCMDSymptomsPlant3Checked.value = false;
  }
}

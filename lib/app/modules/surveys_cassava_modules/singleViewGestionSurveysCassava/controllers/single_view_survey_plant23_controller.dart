import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant23SurveyController extends GetxController {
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
  var selectedPlant23Cultivar = "".obs;
  var whiteflyCountChoicePlant23 = "".obs;
  var selectedCmdSymptomSeverityPlant23 = 0.obs;
  var selectedCmdInfectionSourcePlant23 = "".obs;
  var selectedCmdLeafSymptomLocationPlant23 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant23 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant23 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant23 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant23 = 0.obs;

  final TextEditingController tnawl1Plant23Controller = TextEditingController();
  final TextEditingController tnawl2Plant23Controller = TextEditingController();
  final TextEditingController tnawl3Plant23Controller = TextEditingController();
  final TextEditingController tnawl4Plant23Controller = TextEditingController();
  final TextEditingController tnawl5Plant23Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant23 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant23 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant23Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant23Controller =
      TextEditingController();
  final TextEditingController sbnPlant23Controller = TextEditingController();
  final TextEditingController msiPlant23Controller = TextEditingController();

  var mosaicCMDSymptomsPlant23Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant23Checked = false.obs;
  var veinClearingCMDSymptomsPlant23Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant23Checked = false.obs;
  var filiformsCMDSymptomsPlant23Checked = false.obs;
  var diebackCMDSymptomsPlant23Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant23Cultivar(String cultivar) {
    selectedPlant23Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant23(String choice) {
    whiteflyCountChoicePlant23.value = choice;
  }

  void selectCMDSymptomSeverityPlant23(int choice) {
    selectedCmdSymptomSeverityPlant23.value = choice;
  }

  void selectCMDInfectionSourcePlant23(String choice) {
    selectedCmdInfectionSourcePlant23.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant23(String choice) {
    selectedCmdLeafSymptomLocationPlant23.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant23(int choice) {
    selectedCBSDLeafSymptomSeverityPlant23.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant23(String choice) {
    selectCBSDLeafSymptomLocationPlant23.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant23(int choice) {
    selectedCBSDStemSymptomSeverityPlant23.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant23(int choice) {
    selectedCBSDRootSymptomSeverityPlant23.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant23Checkbox() {
    mosaicCMDSymptomsPlant23Checked.value =
        !mosaicCMDSymptomsPlant23Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant23Checkbox() {
    leafDiscortionCMDSymptomsPlant23Checked.value =
        !leafDiscortionCMDSymptomsPlant23Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant23Checkbox() {
    veinClearingCMDSymptomsPlant23Checked.value =
        !veinClearingCMDSymptomsPlant23Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant23Checkbox() {
    chloroticBlotchCMDSymptomsPlant23Checked.value =
        !chloroticBlotchCMDSymptomsPlant23Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant23Checkbox() {
    filiformsCMDSymptomsPlant23Checked.value =
        !filiformsCMDSymptomsPlant23Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant23Checkbox() {
    diebackCMDSymptomsPlant23Checked.value =
        !diebackCMDSymptomsPlant23Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant23Checkboxes() {
    mosaicCMDSymptomsPlant23Checked.value = false;
    leafDiscortionCMDSymptomsPlant23Checked.value = false;
    veinClearingCMDSymptomsPlant23Checked.value = false;
    chloroticBlotchCMDSymptomsPlant23Checked.value = false;
    filiformsCMDSymptomsPlant23Checked.value = false;
    diebackCMDSymptomsPlant23Checked.value = false;
  }
}

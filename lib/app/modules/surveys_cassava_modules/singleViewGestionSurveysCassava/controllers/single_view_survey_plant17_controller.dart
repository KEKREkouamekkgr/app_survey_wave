import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant17SurveyController extends GetxController {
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
  var selectedPlant17Cultivar = "".obs;
  var whiteflyCountChoicePlant17 = "".obs;
  var selectedCmdSymptomSeverityPlant17 = 0.obs;
  var selectedCmdInfectionSourcePlant17 = "".obs;
  var selectedCmdLeafSymptomLocationPlant17 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant17 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant17 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant17 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant17 = 0.obs;

  final TextEditingController tnawl1Plant17Controller = TextEditingController();
  final TextEditingController tnawl2Plant17Controller = TextEditingController();
  final TextEditingController tnawl3Plant17Controller = TextEditingController();
  final TextEditingController tnawl4Plant17Controller = TextEditingController();
  final TextEditingController tnawl5Plant17Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant17 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant17 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant17Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant17Controller =
      TextEditingController();
  final TextEditingController sbnPlant17Controller = TextEditingController();
  final TextEditingController msiPlant17Controller = TextEditingController();

  var mosaicCMDSymptomsPlant17Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant17Checked = false.obs;
  var veinClearingCMDSymptomsPlant17Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant17Checked = false.obs;
  var filiformsCMDSymptomsPlant17Checked = false.obs;
  var diebackCMDSymptomsPlant17Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant17Cultivar(String cultivar) {
    selectedPlant17Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant17(String choice) {
    whiteflyCountChoicePlant17.value = choice;
  }

  void selectCMDSymptomSeverityPlant17(int choice) {
    selectedCmdSymptomSeverityPlant17.value = choice;
  }

  void selectCMDInfectionSourcePlant17(String choice) {
    selectedCmdInfectionSourcePlant17.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant17(String choice) {
    selectedCmdLeafSymptomLocationPlant17.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant17(int choice) {
    selectedCBSDLeafSymptomSeverityPlant17.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant17(String choice) {
    selectCBSDLeafSymptomLocationPlant17.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant17(int choice) {
    selectedCBSDStemSymptomSeverityPlant17.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant17(int choice) {
    selectedCBSDRootSymptomSeverityPlant17.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant17Checkbox() {
    mosaicCMDSymptomsPlant17Checked.value =
        !mosaicCMDSymptomsPlant17Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant17Checkbox() {
    leafDiscortionCMDSymptomsPlant17Checked.value =
        !leafDiscortionCMDSymptomsPlant17Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant17Checkbox() {
    veinClearingCMDSymptomsPlant17Checked.value =
        !veinClearingCMDSymptomsPlant17Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant17Checkbox() {
    chloroticBlotchCMDSymptomsPlant17Checked.value =
        !chloroticBlotchCMDSymptomsPlant17Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant17Checkbox() {
    filiformsCMDSymptomsPlant17Checked.value =
        !filiformsCMDSymptomsPlant17Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant17Checkbox() {
    diebackCMDSymptomsPlant17Checked.value =
        !diebackCMDSymptomsPlant17Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant17Checkboxes() {
    mosaicCMDSymptomsPlant17Checked.value = false;
    leafDiscortionCMDSymptomsPlant17Checked.value = false;
    veinClearingCMDSymptomsPlant17Checked.value = false;
    chloroticBlotchCMDSymptomsPlant17Checked.value = false;
    filiformsCMDSymptomsPlant17Checked.value = false;
    diebackCMDSymptomsPlant17Checked.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant30SurveyController extends GetxController {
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
  var selectedPlant30Cultivar = "".obs;
  var whiteflyCountChoicePlant30 = "".obs;
  var selectedCmdSymptomSeverityPlant30 = 0.obs;
  var selectedCmdInfectionSourcePlant30 = "".obs;
  var selectedCmdLeafSymptomLocationPlant30 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant30 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant30 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant30 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant30 = 0.obs;

  final TextEditingController tnawl1Plant30Controller = TextEditingController();
  final TextEditingController tnawl2Plant30Controller = TextEditingController();
  final TextEditingController tnawl3Plant30Controller = TextEditingController();
  final TextEditingController tnawl4Plant30Controller = TextEditingController();
  final TextEditingController tnawl5Plant30Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant30 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant30 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant30Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant30Controller =
      TextEditingController();
  final TextEditingController sbnPlant30Controller = TextEditingController();
  final TextEditingController msiPlant30Controller = TextEditingController();

  var mosaicCMDSymptomsPlant30Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant30Checked = false.obs;
  var veinClearingCMDSymptomsPlant30Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant30Checked = false.obs;
  var filiformsCMDSymptomsPlant30Checked = false.obs;
  var diebackCMDSymptomsPlant30Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant30Cultivar(String cultivar) {
    selectedPlant30Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant30(String choice) {
    whiteflyCountChoicePlant30.value = choice;
  }

  void selectCMDSymptomSeverityPlant30(int choice) {
    selectedCmdSymptomSeverityPlant30.value = choice;
  }

  void selectCMDInfectionSourcePlant30(String choice) {
    selectedCmdInfectionSourcePlant30.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant30(String choice) {
    selectedCmdLeafSymptomLocationPlant30.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant30(int choice) {
    selectedCBSDLeafSymptomSeverityPlant30.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant30(String choice) {
    selectCBSDLeafSymptomLocationPlant30.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant30(int choice) {
    selectedCBSDStemSymptomSeverityPlant30.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant30(int choice) {
    selectedCBSDRootSymptomSeverityPlant30.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant30Checkbox() {
    mosaicCMDSymptomsPlant30Checked.value =
        !mosaicCMDSymptomsPlant30Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant30Checkbox() {
    leafDiscortionCMDSymptomsPlant30Checked.value =
        !leafDiscortionCMDSymptomsPlant30Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant30Checkbox() {
    veinClearingCMDSymptomsPlant30Checked.value =
        !veinClearingCMDSymptomsPlant30Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant30Checkbox() {
    chloroticBlotchCMDSymptomsPlant30Checked.value =
        !chloroticBlotchCMDSymptomsPlant30Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant30Checkbox() {
    filiformsCMDSymptomsPlant30Checked.value =
        !filiformsCMDSymptomsPlant30Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant30Checkbox() {
    diebackCMDSymptomsPlant30Checked.value =
        !diebackCMDSymptomsPlant30Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant30Checkboxes() {
    mosaicCMDSymptomsPlant30Checked.value = false;
    leafDiscortionCMDSymptomsPlant30Checked.value = false;
    veinClearingCMDSymptomsPlant30Checked.value = false;
    chloroticBlotchCMDSymptomsPlant30Checked.value = false;
    filiformsCMDSymptomsPlant30Checked.value = false;
    diebackCMDSymptomsPlant30Checked.value = false;
  }
}

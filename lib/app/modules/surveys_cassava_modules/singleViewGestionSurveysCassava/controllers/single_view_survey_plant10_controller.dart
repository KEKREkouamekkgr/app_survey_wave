import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant10SurveyController extends GetxController {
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
  var selectedPlant10Cultivar = "".obs;
  var whiteflyCountChoicePlant10 = "".obs;
  var selectedCmdSymptomSeverityPlant10 = 0.obs;
  var selectedCmdInfectionSourcePlant10 = "".obs;
  var selectedCmdLeafSymptomLocationPlant10 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant10 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant10 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant10 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant10 = 0.obs;

  final TextEditingController tnawl1Plant10Controller = TextEditingController();
  final TextEditingController tnawl2Plant10Controller = TextEditingController();
  final TextEditingController tnawl3Plant10Controller = TextEditingController();
  final TextEditingController tnawl4Plant10Controller = TextEditingController();
  final TextEditingController tnawl5Plant10Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant10 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant10 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant10Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant10Controller =
      TextEditingController();
  final TextEditingController sbnPlant10Controller = TextEditingController();
  final TextEditingController msiPlant10Controller = TextEditingController();

  var mosaicCMDSymptomsPlant10Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant10Checked = false.obs;
  var veinClearingCMDSymptomsPlant10Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant10Checked = false.obs;
  var filiformsCMDSymptomsPlant10Checked = false.obs;
  var diebackCMDSymptomsPlant10Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant10Cultivar(String cultivar) {
    selectedPlant10Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant10(String choice) {
    whiteflyCountChoicePlant10.value = choice;
  }

  void selectCMDSymptomSeverityPlant10(int choice) {
    selectedCmdSymptomSeverityPlant10.value = choice;
  }

  void selectCMDInfectionSourcePlant10(String choice) {
    selectedCmdInfectionSourcePlant10.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant10(String choice) {
    selectedCmdLeafSymptomLocationPlant10.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant10(int choice) {
    selectedCBSDLeafSymptomSeverityPlant10.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant10(String choice) {
    selectCBSDLeafSymptomLocationPlant10.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant10(int choice) {
    selectedCBSDStemSymptomSeverityPlant10.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant10(int choice) {
    selectedCBSDRootSymptomSeverityPlant10.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant10Checkbox() {
    mosaicCMDSymptomsPlant10Checked.value =
        !mosaicCMDSymptomsPlant10Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant10Checkbox() {
    leafDiscortionCMDSymptomsPlant10Checked.value =
        !leafDiscortionCMDSymptomsPlant10Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant10Checkbox() {
    veinClearingCMDSymptomsPlant10Checked.value =
        !veinClearingCMDSymptomsPlant10Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant10Checkbox() {
    chloroticBlotchCMDSymptomsPlant10Checked.value =
        !chloroticBlotchCMDSymptomsPlant10Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant10Checkbox() {
    filiformsCMDSymptomsPlant10Checked.value =
        !filiformsCMDSymptomsPlant10Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant10Checkbox() {
    diebackCMDSymptomsPlant10Checked.value =
        !diebackCMDSymptomsPlant10Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant10Checkboxes() {
    mosaicCMDSymptomsPlant10Checked.value = false;
    leafDiscortionCMDSymptomsPlant10Checked.value = false;
    veinClearingCMDSymptomsPlant10Checked.value = false;
    chloroticBlotchCMDSymptomsPlant10Checked.value = false;
    filiformsCMDSymptomsPlant10Checked.value = false;
    diebackCMDSymptomsPlant10Checked.value = false;
  }
}

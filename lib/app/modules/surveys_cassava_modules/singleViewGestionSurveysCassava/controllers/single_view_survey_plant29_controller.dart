import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant29SurveyController extends GetxController {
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
  var selectedPlant29Cultivar = "".obs;
  var whiteflyCountChoicePlant29 = "".obs;
  var selectedCmdSymptomSeverityPlant29 = 0.obs;
  var selectedCmdInfectionSourcePlant29 = "".obs;
  var selectedCmdLeafSymptomLocationPlant29 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant29 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant29 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant29 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant29 = 0.obs;

  final TextEditingController tnawl1Plant29Controller = TextEditingController();
  final TextEditingController tnawl2Plant29Controller = TextEditingController();
  final TextEditingController tnawl3Plant29Controller = TextEditingController();
  final TextEditingController tnawl4Plant29Controller = TextEditingController();
  final TextEditingController tnawl5Plant29Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant29 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant29 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant29Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant29Controller =
      TextEditingController();
  final TextEditingController sbnPlant29Controller = TextEditingController();
  final TextEditingController msiPlant29Controller = TextEditingController();

  var mosaicCMDSymptomsPlant29Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant29Checked = false.obs;
  var veinClearingCMDSymptomsPlant29Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant29Checked = false.obs;
  var filiformsCMDSymptomsPlant29Checked = false.obs;
  var diebackCMDSymptomsPlant29Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant29Cultivar(String cultivar) {
    selectedPlant29Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant29(String choice) {
    whiteflyCountChoicePlant29.value = choice;
  }

  void selectCMDSymptomSeverityPlant29(int choice) {
    selectedCmdSymptomSeverityPlant29.value = choice;
  }

  void selectCMDInfectionSourcePlant29(String choice) {
    selectedCmdInfectionSourcePlant29.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant29(String choice) {
    selectedCmdLeafSymptomLocationPlant29.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant29(int choice) {
    selectedCBSDLeafSymptomSeverityPlant29.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant29(String choice) {
    selectCBSDLeafSymptomLocationPlant29.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant29(int choice) {
    selectedCBSDStemSymptomSeverityPlant29.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant29(int choice) {
    selectedCBSDRootSymptomSeverityPlant29.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant29Checkbox() {
    mosaicCMDSymptomsPlant29Checked.value =
        !mosaicCMDSymptomsPlant29Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant29Checkbox() {
    leafDiscortionCMDSymptomsPlant29Checked.value =
        !leafDiscortionCMDSymptomsPlant29Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant29Checkbox() {
    veinClearingCMDSymptomsPlant29Checked.value =
        !veinClearingCMDSymptomsPlant29Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant29Checkbox() {
    chloroticBlotchCMDSymptomsPlant29Checked.value =
        !chloroticBlotchCMDSymptomsPlant29Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant29Checkbox() {
    filiformsCMDSymptomsPlant29Checked.value =
        !filiformsCMDSymptomsPlant29Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant29Checkbox() {
    diebackCMDSymptomsPlant29Checked.value =
        !diebackCMDSymptomsPlant29Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant29Checkboxes() {
    mosaicCMDSymptomsPlant29Checked.value = false;
    leafDiscortionCMDSymptomsPlant29Checked.value = false;
    veinClearingCMDSymptomsPlant29Checked.value = false;
    chloroticBlotchCMDSymptomsPlant29Checked.value = false;
    filiformsCMDSymptomsPlant29Checked.value = false;
    diebackCMDSymptomsPlant29Checked.value = false;
  }
}

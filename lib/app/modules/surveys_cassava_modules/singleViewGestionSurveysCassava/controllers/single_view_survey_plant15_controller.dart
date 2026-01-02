import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant15SurveyController extends GetxController {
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
  var selectedPlant15Cultivar = "".obs;
  var whiteflyCountChoicePlant15 = "".obs;
  var selectedCmdSymptomSeverityPlant15 = 0.obs;
  var selectedCmdInfectionSourcePlant15 = "".obs;
  var selectedCmdLeafSymptomLocationPlant15 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant15 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant15 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant15 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant15 = 0.obs;

  final TextEditingController tnawl1Plant15Controller = TextEditingController();
  final TextEditingController tnawl2Plant15Controller = TextEditingController();
  final TextEditingController tnawl3Plant15Controller = TextEditingController();
  final TextEditingController tnawl4Plant15Controller = TextEditingController();
  final TextEditingController tnawl5Plant15Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant15 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant15 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant15Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant15Controller =
      TextEditingController();
  final TextEditingController sbnPlant15Controller = TextEditingController();
  final TextEditingController msiPlant15Controller = TextEditingController();

  var mosaicCMDSymptomsPlant15Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant15Checked = false.obs;
  var veinClearingCMDSymptomsPlant15Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant15Checked = false.obs;
  var filiformsCMDSymptomsPlant15Checked = false.obs;
  var diebackCMDSymptomsPlant15Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant15Cultivar(String cultivar) {
    selectedPlant15Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant15(String choice) {
    whiteflyCountChoicePlant15.value = choice;
  }

  void selectCMDSymptomSeverityPlant15(int choice) {
    selectedCmdSymptomSeverityPlant15.value = choice;
  }

  void selectCMDInfectionSourcePlant15(String choice) {
    selectedCmdInfectionSourcePlant15.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant15(String choice) {
    selectedCmdLeafSymptomLocationPlant15.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant15(int choice) {
    selectedCBSDLeafSymptomSeverityPlant15.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant15(String choice) {
    selectCBSDLeafSymptomLocationPlant15.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant15(int choice) {
    selectedCBSDStemSymptomSeverityPlant15.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant15(int choice) {
    selectedCBSDRootSymptomSeverityPlant15.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant15Checkbox() {
    mosaicCMDSymptomsPlant15Checked.value =
        !mosaicCMDSymptomsPlant15Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant15Checkbox() {
    leafDiscortionCMDSymptomsPlant15Checked.value =
        !leafDiscortionCMDSymptomsPlant15Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant15Checkbox() {
    veinClearingCMDSymptomsPlant15Checked.value =
        !veinClearingCMDSymptomsPlant15Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant15Checkbox() {
    chloroticBlotchCMDSymptomsPlant15Checked.value =
        !chloroticBlotchCMDSymptomsPlant15Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant15Checkbox() {
    filiformsCMDSymptomsPlant15Checked.value =
        !filiformsCMDSymptomsPlant15Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant15Checkbox() {
    diebackCMDSymptomsPlant15Checked.value =
        !diebackCMDSymptomsPlant15Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant15Checkboxes() {
    mosaicCMDSymptomsPlant15Checked.value = false;
    leafDiscortionCMDSymptomsPlant15Checked.value = false;
    veinClearingCMDSymptomsPlant15Checked.value = false;
    chloroticBlotchCMDSymptomsPlant15Checked.value = false;
    filiformsCMDSymptomsPlant15Checked.value = false;
    diebackCMDSymptomsPlant15Checked.value = false;
  }
}

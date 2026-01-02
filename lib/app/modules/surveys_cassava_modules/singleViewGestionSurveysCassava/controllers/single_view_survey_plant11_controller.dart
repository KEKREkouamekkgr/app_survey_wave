import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant11SurveyController extends GetxController {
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
  var selectedPlant11Cultivar = "".obs;
  var whiteflyCountChoicePlant11 = "".obs;
  var selectedCmdSymptomSeverityPlant11 = 0.obs;
  var selectedCmdInfectionSourcePlant11 = "".obs;
  var selectedCmdLeafSymptomLocationPlant11 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant11 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant11 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant11 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant11 = 0.obs;

  final TextEditingController tnawl1Plant11Controller = TextEditingController();
  final TextEditingController tnawl2Plant11Controller = TextEditingController();
  final TextEditingController tnawl3Plant11Controller = TextEditingController();
  final TextEditingController tnawl4Plant11Controller = TextEditingController();
  final TextEditingController tnawl5Plant11Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant11 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant11 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant11Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant11Controller =
      TextEditingController();
  final TextEditingController sbnPlant11Controller = TextEditingController();
  final TextEditingController msiPlant11Controller = TextEditingController();

  var mosaicCMDSymptomsPlant11Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant11Checked = false.obs;
  var veinClearingCMDSymptomsPlant11Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant11Checked = false.obs;
  var filiformsCMDSymptomsPlant11Checked = false.obs;
  var diebackCMDSymptomsPlant11Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant11Cultivar(String cultivar) {
    selectedPlant11Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant11(String choice) {
    whiteflyCountChoicePlant11.value = choice;
  }

  void selectCMDSymptomSeverityPlant11(int choice) {
    selectedCmdSymptomSeverityPlant11.value = choice;
  }

  void selectCMDInfectionSourcePlant11(String choice) {
    selectedCmdInfectionSourcePlant11.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant11(String choice) {
    selectedCmdLeafSymptomLocationPlant11.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant11(int choice) {
    selectedCBSDLeafSymptomSeverityPlant11.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant11(String choice) {
    selectCBSDLeafSymptomLocationPlant11.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant11(int choice) {
    selectedCBSDStemSymptomSeverityPlant11.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant11(int choice) {
    selectedCBSDRootSymptomSeverityPlant11.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant11Checkbox() {
    mosaicCMDSymptomsPlant11Checked.value =
        !mosaicCMDSymptomsPlant11Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant11Checkbox() {
    leafDiscortionCMDSymptomsPlant11Checked.value =
        !leafDiscortionCMDSymptomsPlant11Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant11Checkbox() {
    veinClearingCMDSymptomsPlant11Checked.value =
        !veinClearingCMDSymptomsPlant11Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant11Checkbox() {
    chloroticBlotchCMDSymptomsPlant11Checked.value =
        !chloroticBlotchCMDSymptomsPlant11Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant11Checkbox() {
    filiformsCMDSymptomsPlant11Checked.value =
        !filiformsCMDSymptomsPlant11Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant11Checkbox() {
    diebackCMDSymptomsPlant11Checked.value =
        !diebackCMDSymptomsPlant11Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant11Checkboxes() {
    mosaicCMDSymptomsPlant11Checked.value = false;
    leafDiscortionCMDSymptomsPlant11Checked.value = false;
    veinClearingCMDSymptomsPlant11Checked.value = false;
    chloroticBlotchCMDSymptomsPlant11Checked.value = false;
    filiformsCMDSymptomsPlant11Checked.value = false;
    diebackCMDSymptomsPlant11Checked.value = false;
  }
}

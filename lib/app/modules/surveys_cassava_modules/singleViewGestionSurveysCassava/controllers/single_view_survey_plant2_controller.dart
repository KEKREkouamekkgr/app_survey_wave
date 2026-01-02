import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant2SurveyController extends GetxController {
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
  var selectedPlant2Cultivar = "".obs;
  var whiteflyCountChoicePlant2 = "".obs;
  var selectedCmdSymptomSeverityPlant2 = 0.obs;
  var selectedCmdInfectionSourcePlant2 = "".obs;
  var selectedCmdLeafSymptomLocationPlant2 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant2 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant2 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant2 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant2 = 0.obs;

  final TextEditingController tnawl1Plant2Controller = TextEditingController();
  final TextEditingController tnawl2Plant2Controller = TextEditingController();
  final TextEditingController tnawl3Plant2Controller = TextEditingController();
  final TextEditingController tnawl4Plant2Controller = TextEditingController();
  final TextEditingController tnawl5Plant2Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant2 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant2 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant2Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant2Controller =
      TextEditingController();
  final TextEditingController sbnPlant2Controller = TextEditingController();
  final TextEditingController msiPlant2Controller = TextEditingController();

  var mosaicCMDSymptomsPlant2Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant2Checked = false.obs;
  var veinClearingCMDSymptomsPlant2Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant2Checked = false.obs;
  var filiformsCMDSymptomsPlant2Checked = false.obs;
  var diebackCMDSymptomsPlant2Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant2Cultivar(String cultivar) {
    selectedPlant2Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant2(String choice) {
    whiteflyCountChoicePlant2.value = choice;
  }

  void selectCMDSymptomSeverityPlant2(int choice) {
    selectedCmdSymptomSeverityPlant2.value = choice;
  }

  void selectCMDInfectionSourcePlant2(String choice) {
    selectedCmdInfectionSourcePlant2.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant2(String choice) {
    selectedCmdLeafSymptomLocationPlant2.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant2(int choice) {
    selectedCBSDLeafSymptomSeverityPlant2.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant2(String choice) {
    selectCBSDLeafSymptomLocationPlant2.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant2(int choice) {
    selectedCBSDStemSymptomSeverityPlant2.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant2(int choice) {
    selectedCBSDRootSymptomSeverityPlant2.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant2Checkbox() {
    mosaicCMDSymptomsPlant2Checked.value =
        !mosaicCMDSymptomsPlant2Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant2Checkbox() {
    leafDiscortionCMDSymptomsPlant2Checked.value =
        !leafDiscortionCMDSymptomsPlant2Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant2Checkbox() {
    veinClearingCMDSymptomsPlant2Checked.value =
        !veinClearingCMDSymptomsPlant2Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant2Checkbox() {
    chloroticBlotchCMDSymptomsPlant2Checked.value =
        !chloroticBlotchCMDSymptomsPlant2Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant2Checkbox() {
    filiformsCMDSymptomsPlant2Checked.value =
        !filiformsCMDSymptomsPlant2Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant2Checkbox() {
    diebackCMDSymptomsPlant2Checked.value =
        !diebackCMDSymptomsPlant2Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant2Checkboxes() {
    mosaicCMDSymptomsPlant2Checked.value = false;
    leafDiscortionCMDSymptomsPlant2Checked.value = false;
    veinClearingCMDSymptomsPlant2Checked.value = false;
    chloroticBlotchCMDSymptomsPlant2Checked.value = false;
    filiformsCMDSymptomsPlant2Checked.value = false;
    diebackCMDSymptomsPlant2Checked.value = false;
  }
}

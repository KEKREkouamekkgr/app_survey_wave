import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant8SurveyController extends GetxController {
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
  var selectedPlant8Cultivar = "".obs;
  var whiteflyCountChoicePlant8 = "".obs;
  var selectedCmdSymptomSeverityPlant8 = 0.obs;
  var selectedCmdInfectionSourcePlant8 = "".obs;
  var selectedCmdLeafSymptomLocationPlant8 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant8 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant8 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant8 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant8 = 0.obs;

  final TextEditingController tnawl1Plant8Controller = TextEditingController();
  final TextEditingController tnawl2Plant8Controller = TextEditingController();
  final TextEditingController tnawl3Plant8Controller = TextEditingController();
  final TextEditingController tnawl4Plant8Controller = TextEditingController();
  final TextEditingController tnawl5Plant8Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant8 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant8 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant8Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant8Controller =
      TextEditingController();
  final TextEditingController sbnPlant8Controller = TextEditingController();
  final TextEditingController msiPlant8Controller = TextEditingController();

  var mosaicCMDSymptomsPlant8Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant8Checked = false.obs;
  var veinClearingCMDSymptomsPlant8Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant8Checked = false.obs;
  var filiformsCMDSymptomsPlant8Checked = false.obs;
  var diebackCMDSymptomsPlant8Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant8Cultivar(String cultivar) {
    selectedPlant8Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant8(String choice) {
    whiteflyCountChoicePlant8.value = choice;
  }

  void selectCMDSymptomSeverityPlant8(int choice) {
    selectedCmdSymptomSeverityPlant8.value = choice;
  }

  void selectCMDInfectionSourcePlant8(String choice) {
    selectedCmdInfectionSourcePlant8.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant8(String choice) {
    selectedCmdLeafSymptomLocationPlant8.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant8(int choice) {
    selectedCBSDLeafSymptomSeverityPlant8.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant8(String choice) {
    selectCBSDLeafSymptomLocationPlant8.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant8(int choice) {
    selectedCBSDStemSymptomSeverityPlant8.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant8(int choice) {
    selectedCBSDRootSymptomSeverityPlant8.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant8Checkbox() {
    mosaicCMDSymptomsPlant8Checked.value =
        !mosaicCMDSymptomsPlant8Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant8Checkbox() {
    leafDiscortionCMDSymptomsPlant8Checked.value =
        !leafDiscortionCMDSymptomsPlant8Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant8Checkbox() {
    veinClearingCMDSymptomsPlant8Checked.value =
        !veinClearingCMDSymptomsPlant8Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant8Checkbox() {
    chloroticBlotchCMDSymptomsPlant8Checked.value =
        !chloroticBlotchCMDSymptomsPlant8Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant8Checkbox() {
    filiformsCMDSymptomsPlant8Checked.value =
        !filiformsCMDSymptomsPlant8Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant8Checkbox() {
    diebackCMDSymptomsPlant8Checked.value =
        !diebackCMDSymptomsPlant8Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant8Checkboxes() {
    mosaicCMDSymptomsPlant8Checked.value = false;
    leafDiscortionCMDSymptomsPlant8Checked.value = false;
    veinClearingCMDSymptomsPlant8Checked.value = false;
    chloroticBlotchCMDSymptomsPlant8Checked.value = false;
    filiformsCMDSymptomsPlant8Checked.value = false;
    diebackCMDSymptomsPlant8Checked.value = false;
  }
}

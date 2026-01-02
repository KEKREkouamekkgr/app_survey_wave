import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant7SurveyController extends GetxController {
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
  var selectedPlant7Cultivar = "".obs;
  var whiteflyCountChoicePlant7 = "".obs;
  var selectedCmdSymptomSeverityPlant7 = 0.obs;
  var selectedCmdInfectionSourcePlant7 = "".obs;
  var selectedCmdLeafSymptomLocationPlant7 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant7 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant7 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant7 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant7 = 0.obs;

  final TextEditingController tnawl1Plant7Controller = TextEditingController();
  final TextEditingController tnawl2Plant7Controller = TextEditingController();
  final TextEditingController tnawl3Plant7Controller = TextEditingController();
  final TextEditingController tnawl4Plant7Controller = TextEditingController();
  final TextEditingController tnawl5Plant7Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant7 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant7 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant7Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant7Controller =
      TextEditingController();
  final TextEditingController sbnPlant7Controller = TextEditingController();
  final TextEditingController msiPlant7Controller = TextEditingController();

  var mosaicCMDSymptomsPlant7Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant7Checked = false.obs;
  var veinClearingCMDSymptomsPlant7Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant7Checked = false.obs;
  var filiformsCMDSymptomsPlant7Checked = false.obs;
  var diebackCMDSymptomsPlant7Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant7Cultivar(String cultivar) {
    selectedPlant7Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant7(String choice) {
    whiteflyCountChoicePlant7.value = choice;
  }

  void selectCMDSymptomSeverityPlant7(int choice) {
    selectedCmdSymptomSeverityPlant7.value = choice;
  }

  void selectCMDInfectionSourcePlant7(String choice) {
    selectedCmdInfectionSourcePlant7.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant7(String choice) {
    selectedCmdLeafSymptomLocationPlant7.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant7(int choice) {
    selectedCBSDLeafSymptomSeverityPlant7.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant7(String choice) {
    selectCBSDLeafSymptomLocationPlant7.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant7(int choice) {
    selectedCBSDStemSymptomSeverityPlant7.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant7(int choice) {
    selectedCBSDRootSymptomSeverityPlant7.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant7Checkbox() {
    mosaicCMDSymptomsPlant7Checked.value =
        !mosaicCMDSymptomsPlant7Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant7Checkbox() {
    leafDiscortionCMDSymptomsPlant7Checked.value =
        !leafDiscortionCMDSymptomsPlant7Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant7Checkbox() {
    veinClearingCMDSymptomsPlant7Checked.value =
        !veinClearingCMDSymptomsPlant7Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant7Checkbox() {
    chloroticBlotchCMDSymptomsPlant7Checked.value =
        !chloroticBlotchCMDSymptomsPlant7Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant7Checkbox() {
    filiformsCMDSymptomsPlant7Checked.value =
        !filiformsCMDSymptomsPlant7Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant7Checkbox() {
    diebackCMDSymptomsPlant7Checked.value =
        !diebackCMDSymptomsPlant7Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant7Checkboxes() {
    mosaicCMDSymptomsPlant7Checked.value = false;
    leafDiscortionCMDSymptomsPlant7Checked.value = false;
    veinClearingCMDSymptomsPlant7Checked.value = false;
    chloroticBlotchCMDSymptomsPlant7Checked.value = false;
    filiformsCMDSymptomsPlant7Checked.value = false;
    diebackCMDSymptomsPlant7Checked.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant6SurveyController extends GetxController {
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
  var selectedPlant6Cultivar = "".obs;
  var whiteflyCountChoicePlant6 = "".obs;
  var selectedCmdSymptomSeverityPlant6 = 0.obs;
  var selectedCmdInfectionSourcePlant6 = "".obs;
  var selectedCmdLeafSymptomLocationPlant6 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant6 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant6 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant6 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant6 = 0.obs;

  final TextEditingController tnawl1Plant6Controller = TextEditingController();
  final TextEditingController tnawl2Plant6Controller = TextEditingController();
  final TextEditingController tnawl3Plant6Controller = TextEditingController();
  final TextEditingController tnawl4Plant6Controller = TextEditingController();
  final TextEditingController tnawl5Plant6Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant6 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant6 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant6Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant6Controller =
      TextEditingController();
  final TextEditingController sbnPlant6Controller = TextEditingController();
  final TextEditingController msiPlant6Controller = TextEditingController();

  var mosaicCMDSymptomsPlant6Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant6Checked = false.obs;
  var veinClearingCMDSymptomsPlant6Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant6Checked = false.obs;
  var filiformsCMDSymptomsPlant6Checked = false.obs;
  var diebackCMDSymptomsPlant6Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant6Cultivar(String cultivar) {
    selectedPlant6Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant6(String choice) {
    whiteflyCountChoicePlant6.value = choice;
  }

  void selectCMDSymptomSeverityPlant6(int choice) {
    selectedCmdSymptomSeverityPlant6.value = choice;
  }

  void selectCMDInfectionSourcePlant6(String choice) {
    selectedCmdInfectionSourcePlant6.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant6(String choice) {
    selectedCmdLeafSymptomLocationPlant6.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant6(int choice) {
    selectedCBSDLeafSymptomSeverityPlant6.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant6(String choice) {
    selectCBSDLeafSymptomLocationPlant6.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant6(int choice) {
    selectedCBSDStemSymptomSeverityPlant6.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant6(int choice) {
    selectedCBSDRootSymptomSeverityPlant6.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant6Checkbox() {
    mosaicCMDSymptomsPlant6Checked.value =
        !mosaicCMDSymptomsPlant6Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant6Checkbox() {
    leafDiscortionCMDSymptomsPlant6Checked.value =
        !leafDiscortionCMDSymptomsPlant6Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant6Checkbox() {
    veinClearingCMDSymptomsPlant6Checked.value =
        !veinClearingCMDSymptomsPlant6Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant6Checkbox() {
    chloroticBlotchCMDSymptomsPlant6Checked.value =
        !chloroticBlotchCMDSymptomsPlant6Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant6Checkbox() {
    filiformsCMDSymptomsPlant6Checked.value =
        !filiformsCMDSymptomsPlant6Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant6Checkbox() {
    diebackCMDSymptomsPlant6Checked.value =
        !diebackCMDSymptomsPlant6Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant6Checkboxes() {
    mosaicCMDSymptomsPlant6Checked.value = false;
    leafDiscortionCMDSymptomsPlant6Checked.value = false;
    veinClearingCMDSymptomsPlant6Checked.value = false;
    chloroticBlotchCMDSymptomsPlant6Checked.value = false;
    filiformsCMDSymptomsPlant6Checked.value = false;
    diebackCMDSymptomsPlant6Checked.value = false;
  }
}

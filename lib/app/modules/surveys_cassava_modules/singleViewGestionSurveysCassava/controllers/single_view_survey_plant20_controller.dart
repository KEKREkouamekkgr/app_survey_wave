import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant20SurveyController extends GetxController {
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
  var selectedPlant20Cultivar = "".obs;
  var whiteflyCountChoicePlant20 = "".obs;
  var selectedCmdSymptomSeverityPlant20 = 0.obs;
  var selectedCmdInfectionSourcePlant20 = "".obs;
  var selectedCmdLeafSymptomLocationPlant20 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant20 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant20 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant20 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant20 = 0.obs;

  final TextEditingController tnawl1Plant20Controller = TextEditingController();
  final TextEditingController tnawl2Plant20Controller = TextEditingController();
  final TextEditingController tnawl3Plant20Controller = TextEditingController();
  final TextEditingController tnawl4Plant20Controller = TextEditingController();
  final TextEditingController tnawl5Plant20Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant20 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant20 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant20Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant20Controller =
      TextEditingController();
  final TextEditingController sbnPlant20Controller = TextEditingController();
  final TextEditingController msiPlant20Controller = TextEditingController();

  var mosaicCMDSymptomsPlant20Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant20Checked = false.obs;
  var veinClearingCMDSymptomsPlant20Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant20Checked = false.obs;
  var filiformsCMDSymptomsPlant20Checked = false.obs;
  var diebackCMDSymptomsPlant20Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant20Cultivar(String cultivar) {
    selectedPlant20Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant20(String choice) {
    whiteflyCountChoicePlant20.value = choice;
  }

  void selectCMDSymptomSeverityPlant20(int choice) {
    selectedCmdSymptomSeverityPlant20.value = choice;
  }

  void selectCMDInfectionSourcePlant20(String choice) {
    selectedCmdInfectionSourcePlant20.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant20(String choice) {
    selectedCmdLeafSymptomLocationPlant20.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant20(int choice) {
    selectedCBSDLeafSymptomSeverityPlant20.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant20(String choice) {
    selectCBSDLeafSymptomLocationPlant20.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant20(int choice) {
    selectedCBSDStemSymptomSeverityPlant20.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant20(int choice) {
    selectedCBSDRootSymptomSeverityPlant20.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant20Checkbox() {
    mosaicCMDSymptomsPlant20Checked.value =
        !mosaicCMDSymptomsPlant20Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant20Checkbox() {
    leafDiscortionCMDSymptomsPlant20Checked.value =
        !leafDiscortionCMDSymptomsPlant20Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant20Checkbox() {
    veinClearingCMDSymptomsPlant20Checked.value =
        !veinClearingCMDSymptomsPlant20Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant20Checkbox() {
    chloroticBlotchCMDSymptomsPlant20Checked.value =
        !chloroticBlotchCMDSymptomsPlant20Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant20Checkbox() {
    filiformsCMDSymptomsPlant20Checked.value =
        !filiformsCMDSymptomsPlant20Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant20Checkbox() {
    diebackCMDSymptomsPlant20Checked.value =
        !diebackCMDSymptomsPlant20Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant20Checkboxes() {
    mosaicCMDSymptomsPlant20Checked.value = false;
    leafDiscortionCMDSymptomsPlant20Checked.value = false;
    veinClearingCMDSymptomsPlant20Checked.value = false;
    chloroticBlotchCMDSymptomsPlant20Checked.value = false;
    filiformsCMDSymptomsPlant20Checked.value = false;
    diebackCMDSymptomsPlant20Checked.value = false;
  }
}

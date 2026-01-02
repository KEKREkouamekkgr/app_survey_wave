import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant12SurveyController extends GetxController {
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
  var selectedPlant12Cultivar = "".obs;
  var whiteflyCountChoicePlant12 = "".obs;
  var selectedCmdSymptomSeverityPlant12 = 0.obs;
  var selectedCmdInfectionSourcePlant12 = "".obs;
  var selectedCmdLeafSymptomLocationPlant12 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant12 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant12 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant12 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant12 = 0.obs;

  final TextEditingController tnawl1Plant12Controller = TextEditingController();
  final TextEditingController tnawl2Plant12Controller = TextEditingController();
  final TextEditingController tnawl3Plant12Controller = TextEditingController();
  final TextEditingController tnawl4Plant12Controller = TextEditingController();
  final TextEditingController tnawl5Plant12Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant12 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant12 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant12Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant12Controller =
      TextEditingController();
  final TextEditingController sbnPlant12Controller = TextEditingController();
  final TextEditingController msiPlant12Controller = TextEditingController();

  var mosaicCMDSymptomsPlant12Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant12Checked = false.obs;
  var veinClearingCMDSymptomsPlant12Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant12Checked = false.obs;
  var filiformsCMDSymptomsPlant12Checked = false.obs;
  var diebackCMDSymptomsPlant12Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant12Cultivar(String cultivar) {
    selectedPlant12Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant12(String choice) {
    whiteflyCountChoicePlant12.value = choice;
  }

  void selectCMDSymptomSeverityPlant12(int choice) {
    selectedCmdSymptomSeverityPlant12.value = choice;
  }

  void selectCMDInfectionSourcePlant12(String choice) {
    selectedCmdInfectionSourcePlant12.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant12(String choice) {
    selectedCmdLeafSymptomLocationPlant12.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant12(int choice) {
    selectedCBSDLeafSymptomSeverityPlant12.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant12(String choice) {
    selectCBSDLeafSymptomLocationPlant12.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant12(int choice) {
    selectedCBSDStemSymptomSeverityPlant12.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant12(int choice) {
    selectedCBSDRootSymptomSeverityPlant12.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant12Checkbox() {
    mosaicCMDSymptomsPlant12Checked.value =
        !mosaicCMDSymptomsPlant12Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant12Checkbox() {
    leafDiscortionCMDSymptomsPlant12Checked.value =
        !leafDiscortionCMDSymptomsPlant12Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant12Checkbox() {
    veinClearingCMDSymptomsPlant12Checked.value =
        !veinClearingCMDSymptomsPlant12Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant12Checkbox() {
    chloroticBlotchCMDSymptomsPlant12Checked.value =
        !chloroticBlotchCMDSymptomsPlant12Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant12Checkbox() {
    filiformsCMDSymptomsPlant12Checked.value =
        !filiformsCMDSymptomsPlant12Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant12Checkbox() {
    diebackCMDSymptomsPlant12Checked.value =
        !diebackCMDSymptomsPlant12Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant12Checkboxes() {
    mosaicCMDSymptomsPlant12Checked.value = false;
    leafDiscortionCMDSymptomsPlant12Checked.value = false;
    veinClearingCMDSymptomsPlant12Checked.value = false;
    chloroticBlotchCMDSymptomsPlant12Checked.value = false;
    filiformsCMDSymptomsPlant12Checked.value = false;
    diebackCMDSymptomsPlant12Checked.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant25SurveyController extends GetxController {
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
  var selectedPlant25Cultivar = "".obs;
  var whiteflyCountChoicePlant25 = "".obs;
  var selectedCmdSymptomSeverityPlant25 = 0.obs;
  var selectedCmdInfectionSourcePlant25 = "".obs;
  var selectedCmdLeafSymptomLocationPlant25 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant25 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant25 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant25 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant25 = 0.obs;

  final TextEditingController tnawl1Plant25Controller = TextEditingController();
  final TextEditingController tnawl2Plant25Controller = TextEditingController();
  final TextEditingController tnawl3Plant25Controller = TextEditingController();
  final TextEditingController tnawl4Plant25Controller = TextEditingController();
  final TextEditingController tnawl5Plant25Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant25 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant25 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant25Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant25Controller =
      TextEditingController();
  final TextEditingController sbnPlant25Controller = TextEditingController();
  final TextEditingController msiPlant25Controller = TextEditingController();

  var mosaicCMDSymptomsPlant25Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant25Checked = false.obs;
  var veinClearingCMDSymptomsPlant25Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant25Checked = false.obs;
  var filiformsCMDSymptomsPlant25Checked = false.obs;
  var diebackCMDSymptomsPlant25Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant25Cultivar(String cultivar) {
    selectedPlant25Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant25(String choice) {
    whiteflyCountChoicePlant25.value = choice;
  }

  void selectCMDSymptomSeverityPlant25(int choice) {
    selectedCmdSymptomSeverityPlant25.value = choice;
  }

  void selectCMDInfectionSourcePlant25(String choice) {
    selectedCmdInfectionSourcePlant25.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant25(String choice) {
    selectedCmdLeafSymptomLocationPlant25.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant25(int choice) {
    selectedCBSDLeafSymptomSeverityPlant25.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant25(String choice) {
    selectCBSDLeafSymptomLocationPlant25.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant25(int choice) {
    selectedCBSDStemSymptomSeverityPlant25.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant25(int choice) {
    selectedCBSDRootSymptomSeverityPlant25.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant25Checkbox() {
    mosaicCMDSymptomsPlant25Checked.value =
        !mosaicCMDSymptomsPlant25Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant25Checkbox() {
    leafDiscortionCMDSymptomsPlant25Checked.value =
        !leafDiscortionCMDSymptomsPlant25Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant25Checkbox() {
    veinClearingCMDSymptomsPlant25Checked.value =
        !veinClearingCMDSymptomsPlant25Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant25Checkbox() {
    chloroticBlotchCMDSymptomsPlant25Checked.value =
        !chloroticBlotchCMDSymptomsPlant25Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant25Checkbox() {
    filiformsCMDSymptomsPlant25Checked.value =
        !filiformsCMDSymptomsPlant25Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant25Checkbox() {
    diebackCMDSymptomsPlant25Checked.value =
        !diebackCMDSymptomsPlant25Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant25Checkboxes() {
    mosaicCMDSymptomsPlant25Checked.value = false;
    leafDiscortionCMDSymptomsPlant25Checked.value = false;
    veinClearingCMDSymptomsPlant25Checked.value = false;
    chloroticBlotchCMDSymptomsPlant25Checked.value = false;
    filiformsCMDSymptomsPlant25Checked.value = false;
    diebackCMDSymptomsPlant25Checked.value = false;
  }
}

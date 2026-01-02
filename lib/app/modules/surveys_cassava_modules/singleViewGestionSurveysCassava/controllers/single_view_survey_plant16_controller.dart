import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant16SurveyController extends GetxController {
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
  var selectedPlant16Cultivar = "".obs;
  var whiteflyCountChoicePlant16 = "".obs;
  var selectedCmdSymptomSeverityPlant16 = 0.obs;
  var selectedCmdInfectionSourcePlant16 = "".obs;
  var selectedCmdLeafSymptomLocationPlant16 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant16 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant16 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant16 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant16 = 0.obs;

  final TextEditingController tnawl1Plant16Controller = TextEditingController();
  final TextEditingController tnawl2Plant16Controller = TextEditingController();
  final TextEditingController tnawl3Plant16Controller = TextEditingController();
  final TextEditingController tnawl4Plant16Controller = TextEditingController();
  final TextEditingController tnawl5Plant16Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant16 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant16 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant16Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant16Controller =
      TextEditingController();
  final TextEditingController sbnPlant16Controller = TextEditingController();
  final TextEditingController msiPlant16Controller = TextEditingController();

  var mosaicCMDSymptomsPlant16Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant16Checked = false.obs;
  var veinClearingCMDSymptomsPlant16Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant16Checked = false.obs;
  var filiformsCMDSymptomsPlant16Checked = false.obs;
  var diebackCMDSymptomsPlant16Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant16Cultivar(String cultivar) {
    selectedPlant16Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant16(String choice) {
    whiteflyCountChoicePlant16.value = choice;
  }

  void selectCMDSymptomSeverityPlant16(int choice) {
    selectedCmdSymptomSeverityPlant16.value = choice;
  }

  void selectCMDInfectionSourcePlant16(String choice) {
    selectedCmdInfectionSourcePlant16.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant16(String choice) {
    selectedCmdLeafSymptomLocationPlant16.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant16(int choice) {
    selectedCBSDLeafSymptomSeverityPlant16.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant16(String choice) {
    selectCBSDLeafSymptomLocationPlant16.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant16(int choice) {
    selectedCBSDStemSymptomSeverityPlant16.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant16(int choice) {
    selectedCBSDRootSymptomSeverityPlant16.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant16Checkbox() {
    mosaicCMDSymptomsPlant16Checked.value =
        !mosaicCMDSymptomsPlant16Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant16Checkbox() {
    leafDiscortionCMDSymptomsPlant16Checked.value =
        !leafDiscortionCMDSymptomsPlant16Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant16Checkbox() {
    veinClearingCMDSymptomsPlant16Checked.value =
        !veinClearingCMDSymptomsPlant16Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant16Checkbox() {
    chloroticBlotchCMDSymptomsPlant16Checked.value =
        !chloroticBlotchCMDSymptomsPlant16Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant16Checkbox() {
    filiformsCMDSymptomsPlant16Checked.value =
        !filiformsCMDSymptomsPlant16Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant16Checkbox() {
    diebackCMDSymptomsPlant16Checked.value =
        !diebackCMDSymptomsPlant16Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant16Checkboxes() {
    mosaicCMDSymptomsPlant16Checked.value = false;
    leafDiscortionCMDSymptomsPlant16Checked.value = false;
    veinClearingCMDSymptomsPlant16Checked.value = false;
    chloroticBlotchCMDSymptomsPlant16Checked.value = false;
    filiformsCMDSymptomsPlant16Checked.value = false;
    diebackCMDSymptomsPlant16Checked.value = false;
  }
}

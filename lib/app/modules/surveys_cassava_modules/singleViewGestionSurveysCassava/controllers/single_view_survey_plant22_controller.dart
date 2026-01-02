import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant22SurveyController extends GetxController {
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
  var selectedPlant22Cultivar = "".obs;
  var whiteflyCountChoicePlant22 = "".obs;
  var selectedCmdSymptomSeverityPlant22 = 0.obs;
  var selectedCmdInfectionSourcePlant22 = "".obs;
  var selectedCmdLeafSymptomLocationPlant22 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant22 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant22 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant22 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant22 = 0.obs;

  final TextEditingController tnawl1Plant22Controller = TextEditingController();
  final TextEditingController tnawl2Plant22Controller = TextEditingController();
  final TextEditingController tnawl3Plant22Controller = TextEditingController();
  final TextEditingController tnawl4Plant22Controller = TextEditingController();
  final TextEditingController tnawl5Plant22Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant22 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant22 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant22Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant22Controller =
      TextEditingController();
  final TextEditingController sbnPlant22Controller = TextEditingController();
  final TextEditingController msiPlant22Controller = TextEditingController();

  var mosaicCMDSymptomsPlant22Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant22Checked = false.obs;
  var veinClearingCMDSymptomsPlant22Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant22Checked = false.obs;
  var filiformsCMDSymptomsPlant22Checked = false.obs;
  var diebackCMDSymptomsPlant22Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant22Cultivar(String cultivar) {
    selectedPlant22Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant22(String choice) {
    whiteflyCountChoicePlant22.value = choice;
  }

  void selectCMDSymptomSeverityPlant22(int choice) {
    selectedCmdSymptomSeverityPlant22.value = choice;
  }

  void selectCMDInfectionSourcePlant22(String choice) {
    selectedCmdInfectionSourcePlant22.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant22(String choice) {
    selectedCmdLeafSymptomLocationPlant22.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant22(int choice) {
    selectedCBSDLeafSymptomSeverityPlant22.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant22(String choice) {
    selectCBSDLeafSymptomLocationPlant22.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant22(int choice) {
    selectedCBSDStemSymptomSeverityPlant22.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant22(int choice) {
    selectedCBSDRootSymptomSeverityPlant22.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant22Checkbox() {
    mosaicCMDSymptomsPlant22Checked.value =
        !mosaicCMDSymptomsPlant22Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant22Checkbox() {
    leafDiscortionCMDSymptomsPlant22Checked.value =
        !leafDiscortionCMDSymptomsPlant22Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant22Checkbox() {
    veinClearingCMDSymptomsPlant22Checked.value =
        !veinClearingCMDSymptomsPlant22Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant22Checkbox() {
    chloroticBlotchCMDSymptomsPlant22Checked.value =
        !chloroticBlotchCMDSymptomsPlant22Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant22Checkbox() {
    filiformsCMDSymptomsPlant22Checked.value =
        !filiformsCMDSymptomsPlant22Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant22Checkbox() {
    diebackCMDSymptomsPlant22Checked.value =
        !diebackCMDSymptomsPlant22Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant22Checkboxes() {
    mosaicCMDSymptomsPlant22Checked.value = false;
    leafDiscortionCMDSymptomsPlant22Checked.value = false;
    veinClearingCMDSymptomsPlant22Checked.value = false;
    chloroticBlotchCMDSymptomsPlant22Checked.value = false;
    filiformsCMDSymptomsPlant22Checked.value = false;
    diebackCMDSymptomsPlant22Checked.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant19SurveyController extends GetxController {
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
  var selectedPlant19Cultivar = "".obs;
  var whiteflyCountChoicePlant19 = "".obs;
  var selectedCmdSymptomSeverityPlant19 = 0.obs;
  var selectedCmdInfectionSourcePlant19 = "".obs;
  var selectedCmdLeafSymptomLocationPlant19 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant19 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant19 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant19 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant19 = 0.obs;

  final TextEditingController tnawl1Plant19Controller = TextEditingController();
  final TextEditingController tnawl2Plant19Controller = TextEditingController();
  final TextEditingController tnawl3Plant19Controller = TextEditingController();
  final TextEditingController tnawl4Plant19Controller = TextEditingController();
  final TextEditingController tnawl5Plant19Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant19 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant19 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant19Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant19Controller =
      TextEditingController();
  final TextEditingController sbnPlant19Controller = TextEditingController();
  final TextEditingController msiPlant19Controller = TextEditingController();

  var mosaicCMDSymptomsPlant19Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant19Checked = false.obs;
  var veinClearingCMDSymptomsPlant19Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant19Checked = false.obs;
  var filiformsCMDSymptomsPlant19Checked = false.obs;
  var diebackCMDSymptomsPlant19Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant19Cultivar(String cultivar) {
    selectedPlant19Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant19(String choice) {
    whiteflyCountChoicePlant19.value = choice;
  }

  void selectCMDSymptomSeverityPlant19(int choice) {
    selectedCmdSymptomSeverityPlant19.value = choice;
  }

  void selectCMDInfectionSourcePlant19(String choice) {
    selectedCmdInfectionSourcePlant19.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant19(String choice) {
    selectedCmdLeafSymptomLocationPlant19.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant19(int choice) {
    selectedCBSDLeafSymptomSeverityPlant19.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant19(String choice) {
    selectCBSDLeafSymptomLocationPlant19.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant19(int choice) {
    selectedCBSDStemSymptomSeverityPlant19.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant19(int choice) {
    selectedCBSDRootSymptomSeverityPlant19.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant19Checkbox() {
    mosaicCMDSymptomsPlant19Checked.value =
        !mosaicCMDSymptomsPlant19Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant19Checkbox() {
    leafDiscortionCMDSymptomsPlant19Checked.value =
        !leafDiscortionCMDSymptomsPlant19Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant19Checkbox() {
    veinClearingCMDSymptomsPlant19Checked.value =
        !veinClearingCMDSymptomsPlant19Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant19Checkbox() {
    chloroticBlotchCMDSymptomsPlant19Checked.value =
        !chloroticBlotchCMDSymptomsPlant19Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant19Checkbox() {
    filiformsCMDSymptomsPlant19Checked.value =
        !filiformsCMDSymptomsPlant19Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant19Checkbox() {
    diebackCMDSymptomsPlant19Checked.value =
        !diebackCMDSymptomsPlant19Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant19Checkboxes() {
    mosaicCMDSymptomsPlant19Checked.value = false;
    leafDiscortionCMDSymptomsPlant19Checked.value = false;
    veinClearingCMDSymptomsPlant19Checked.value = false;
    chloroticBlotchCMDSymptomsPlant19Checked.value = false;
    filiformsCMDSymptomsPlant19Checked.value = false;
    diebackCMDSymptomsPlant19Checked.value = false;
  }
}

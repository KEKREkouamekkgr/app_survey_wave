import 'package:flutter/material.dart';
import 'package:get/get.dart';
class SingleViewPlant1SurveyController extends GetxController {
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
  var selectedPlant1Cultivar = "".obs;
  var whiteflyCountChoicePlant1 = "".obs;
  var selectedCmdSymptomSeverityPlant1 = 0.obs;
  var selectedCmdInfectionSourcePlant1 = "".obs;
  var selectedCmdLeafSymptomLocationPlant1 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant1 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant1 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant1 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant1 = 0.obs;

  final TextEditingController tnawl1Plant1Controller = TextEditingController();
  final TextEditingController tnawl2Plant1Controller = TextEditingController();
  final TextEditingController tnawl3Plant1Controller = TextEditingController();
  final TextEditingController tnawl4Plant1Controller = TextEditingController();
  final TextEditingController tnawl5Plant1Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant1 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant1 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant1Controller = TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant1Controller =
      TextEditingController();
  final TextEditingController sbnPlant1Controller = TextEditingController();
  final TextEditingController msiPlant1Controller = TextEditingController();

  var mosaicCMDSymptomsPlant1Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant1Checked = false.obs;
  var veinClearingCMDSymptomsPlant1Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant1Checked = false.obs;
  var filiformsCMDSymptomsPlant1Checked = false.obs;
  var diebackCMDSymptomsPlant1Checked = false.obs;


  // Méthode pour changer le choix
  void selectPlant1Cultivar(String cultivar) {
    selectedPlant1Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant1(String choice) {
    whiteflyCountChoicePlant1.value = choice;
  }

  void selectCMDSymptomSeverityPlant1(int choice) {
    selectedCmdSymptomSeverityPlant1.value = choice;
  }

  void selectCMDInfectionSourcePlant1(String choice) {
    selectedCmdInfectionSourcePlant1.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant1(String choice) {
    selectedCmdLeafSymptomLocationPlant1.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant1(int choice) {
    selectedCBSDLeafSymptomSeverityPlant1.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant1(String choice) {
    selectCBSDLeafSymptomLocationPlant1.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant1(int choice) {
    selectedCBSDStemSymptomSeverityPlant1.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant1(int choice) {
    selectedCBSDRootSymptomSeverityPlant1.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant1Checkbox() {
    mosaicCMDSymptomsPlant1Checked.value =
        !mosaicCMDSymptomsPlant1Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant1Checkbox() {
    leafDiscortionCMDSymptomsPlant1Checked.value =
        !leafDiscortionCMDSymptomsPlant1Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant1Checkbox() {
    veinClearingCMDSymptomsPlant1Checked.value =
        !veinClearingCMDSymptomsPlant1Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant1Checkbox() {
    chloroticBlotchCMDSymptomsPlant1Checked.value =
        !chloroticBlotchCMDSymptomsPlant1Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant1Checkbox() {
    filiformsCMDSymptomsPlant1Checked.value =
        !filiformsCMDSymptomsPlant1Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant1Checkbox() {
    diebackCMDSymptomsPlant1Checked.value =
        !diebackCMDSymptomsPlant1Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant1Checkboxes() {
    mosaicCMDSymptomsPlant1Checked.value = false;
    leafDiscortionCMDSymptomsPlant1Checked.value = false;
    veinClearingCMDSymptomsPlant1Checked.value = false;
    chloroticBlotchCMDSymptomsPlant1Checked.value = false;
    filiformsCMDSymptomsPlant1Checked.value = false;
    diebackCMDSymptomsPlant1Checked.value = false;
  }
}








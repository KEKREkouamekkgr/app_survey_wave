import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant4SurveyController extends GetxController {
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
  var selectedPlant4Cultivar = "".obs;
  var whiteflyCountChoicePlant4 = "".obs;
  var selectedCmdSymptomSeverityPlant4 = 0.obs;
  var selectedCmdInfectionSourcePlant4 = "".obs;
  var selectedCmdLeafSymptomLocationPlant4 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant4 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant4 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant4 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant4 = 0.obs;

  final TextEditingController tnawl1Plant4Controller = TextEditingController();
  final TextEditingController tnawl2Plant4Controller = TextEditingController();
  final TextEditingController tnawl3Plant4Controller = TextEditingController();
  final TextEditingController tnawl4Plant4Controller = TextEditingController();
  final TextEditingController tnawl5Plant4Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant4 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant4 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant4Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant4Controller =
      TextEditingController();
  final TextEditingController sbnPlant4Controller = TextEditingController();
  final TextEditingController msiPlant4Controller = TextEditingController();

  var mosaicCMDSymptomsPlant4Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant4Checked = false.obs;
  var veinClearingCMDSymptomsPlant4Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant4Checked = false.obs;
  var filiformsCMDSymptomsPlant4Checked = false.obs;
  var diebackCMDSymptomsPlant4Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant4Cultivar(String cultivar) {
    selectedPlant4Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant4(String choice) {
    whiteflyCountChoicePlant4.value = choice;
  }

  void selectCMDSymptomSeverityPlant4(int choice) {
    selectedCmdSymptomSeverityPlant4.value = choice;
  }

  void selectCMDInfectionSourcePlant4(String choice) {
    selectedCmdInfectionSourcePlant4.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant4(String choice) {
    selectedCmdLeafSymptomLocationPlant4.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant4(int choice) {
    selectedCBSDLeafSymptomSeverityPlant4.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant4(String choice) {
    selectCBSDLeafSymptomLocationPlant4.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant4(int choice) {
    selectedCBSDStemSymptomSeverityPlant4.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant4(int choice) {
    selectedCBSDRootSymptomSeverityPlant4.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant4Checkbox() {
    mosaicCMDSymptomsPlant4Checked.value =
        !mosaicCMDSymptomsPlant4Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant4Checkbox() {
    leafDiscortionCMDSymptomsPlant4Checked.value =
        !leafDiscortionCMDSymptomsPlant4Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant4Checkbox() {
    veinClearingCMDSymptomsPlant4Checked.value =
        !veinClearingCMDSymptomsPlant4Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant4Checkbox() {
    chloroticBlotchCMDSymptomsPlant4Checked.value =
        !chloroticBlotchCMDSymptomsPlant4Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant4Checkbox() {
    filiformsCMDSymptomsPlant4Checked.value =
        !filiformsCMDSymptomsPlant4Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant4Checkbox() {
    diebackCMDSymptomsPlant4Checked.value =
        !diebackCMDSymptomsPlant4Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant4Checkboxes() {
    mosaicCMDSymptomsPlant4Checked.value = false;
    leafDiscortionCMDSymptomsPlant4Checked.value = false;
    veinClearingCMDSymptomsPlant4Checked.value = false;
    chloroticBlotchCMDSymptomsPlant4Checked.value = false;
    filiformsCMDSymptomsPlant4Checked.value = false;
    diebackCMDSymptomsPlant4Checked.value = false;
  }
}

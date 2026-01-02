import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant18SurveyController extends GetxController {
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
  var selectedPlant18Cultivar = "".obs;
  var whiteflyCountChoicePlant18 = "".obs;
  var selectedCmdSymptomSeverityPlant18 = 0.obs;
  var selectedCmdInfectionSourcePlant18 = "".obs;
  var selectedCmdLeafSymptomLocationPlant18 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant18 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant18 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant18 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant18 = 0.obs;

  final TextEditingController tnawl1Plant18Controller = TextEditingController();
  final TextEditingController tnawl2Plant18Controller = TextEditingController();
  final TextEditingController tnawl3Plant18Controller = TextEditingController();
  final TextEditingController tnawl4Plant18Controller = TextEditingController();
  final TextEditingController tnawl5Plant18Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant18 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant18 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant18Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant18Controller =
      TextEditingController();
  final TextEditingController sbnPlant18Controller = TextEditingController();
  final TextEditingController msiPlant18Controller = TextEditingController();

  var mosaicCMDSymptomsPlant18Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant18Checked = false.obs;
  var veinClearingCMDSymptomsPlant18Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant18Checked = false.obs;
  var filiformsCMDSymptomsPlant18Checked = false.obs;
  var diebackCMDSymptomsPlant18Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant18Cultivar(String cultivar) {
    selectedPlant18Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant18(String choice) {
    whiteflyCountChoicePlant18.value = choice;
  }

  void selectCMDSymptomSeverityPlant18(int choice) {
    selectedCmdSymptomSeverityPlant18.value = choice;
  }

  void selectCMDInfectionSourcePlant18(String choice) {
    selectedCmdInfectionSourcePlant18.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant18(String choice) {
    selectedCmdLeafSymptomLocationPlant18.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant18(int choice) {
    selectedCBSDLeafSymptomSeverityPlant18.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant18(String choice) {
    selectCBSDLeafSymptomLocationPlant18.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant18(int choice) {
    selectedCBSDStemSymptomSeverityPlant18.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant18(int choice) {
    selectedCBSDRootSymptomSeverityPlant18.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant18Checkbox() {
    mosaicCMDSymptomsPlant18Checked.value =
        !mosaicCMDSymptomsPlant18Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant18Checkbox() {
    leafDiscortionCMDSymptomsPlant18Checked.value =
        !leafDiscortionCMDSymptomsPlant18Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant18Checkbox() {
    veinClearingCMDSymptomsPlant18Checked.value =
        !veinClearingCMDSymptomsPlant18Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant18Checkbox() {
    chloroticBlotchCMDSymptomsPlant18Checked.value =
        !chloroticBlotchCMDSymptomsPlant18Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant18Checkbox() {
    filiformsCMDSymptomsPlant18Checked.value =
        !filiformsCMDSymptomsPlant18Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant18Checkbox() {
    diebackCMDSymptomsPlant18Checked.value =
        !diebackCMDSymptomsPlant18Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant18Checkboxes() {
    mosaicCMDSymptomsPlant18Checked.value = false;
    leafDiscortionCMDSymptomsPlant18Checked.value = false;
    veinClearingCMDSymptomsPlant18Checked.value = false;
    chloroticBlotchCMDSymptomsPlant18Checked.value = false;
    filiformsCMDSymptomsPlant18Checked.value = false;
    diebackCMDSymptomsPlant18Checked.value = false;
  }
}

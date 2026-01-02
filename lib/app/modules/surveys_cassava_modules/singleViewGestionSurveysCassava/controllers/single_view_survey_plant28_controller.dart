import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant28SurveyController extends GetxController {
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
  var selectedPlant28Cultivar = "".obs;
  var whiteflyCountChoicePlant28 = "".obs;
  var selectedCmdSymptomSeverityPlant28 = 0.obs;
  var selectedCmdInfectionSourcePlant28 = "".obs;
  var selectedCmdLeafSymptomLocationPlant28 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant28 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant28 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant28 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant28 = 0.obs;

  final TextEditingController tnawl1Plant28Controller = TextEditingController();
  final TextEditingController tnawl2Plant28Controller = TextEditingController();
  final TextEditingController tnawl3Plant28Controller = TextEditingController();
  final TextEditingController tnawl4Plant28Controller = TextEditingController();
  final TextEditingController tnawl5Plant28Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant28 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant28 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant28Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant28Controller =
      TextEditingController();
  final TextEditingController sbnPlant28Controller = TextEditingController();
  final TextEditingController msiPlant28Controller = TextEditingController();

  var mosaicCMDSymptomsPlant28Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant28Checked = false.obs;
  var veinClearingCMDSymptomsPlant28Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant28Checked = false.obs;
  var filiformsCMDSymptomsPlant28Checked = false.obs;
  var diebackCMDSymptomsPlant28Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant28Cultivar(String cultivar) {
    selectedPlant28Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant28(String choice) {
    whiteflyCountChoicePlant28.value = choice;
  }

  void selectCMDSymptomSeverityPlant28(int choice) {
    selectedCmdSymptomSeverityPlant28.value = choice;
  }

  void selectCMDInfectionSourcePlant28(String choice) {
    selectedCmdInfectionSourcePlant28.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant28(String choice) {
    selectedCmdLeafSymptomLocationPlant28.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant28(int choice) {
    selectedCBSDLeafSymptomSeverityPlant28.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant28(String choice) {
    selectCBSDLeafSymptomLocationPlant28.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant28(int choice) {
    selectedCBSDStemSymptomSeverityPlant28.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant28(int choice) {
    selectedCBSDRootSymptomSeverityPlant28.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant28Checkbox() {
    mosaicCMDSymptomsPlant28Checked.value =
        !mosaicCMDSymptomsPlant28Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant28Checkbox() {
    leafDiscortionCMDSymptomsPlant28Checked.value =
        !leafDiscortionCMDSymptomsPlant28Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant28Checkbox() {
    veinClearingCMDSymptomsPlant28Checked.value =
        !veinClearingCMDSymptomsPlant28Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant28Checkbox() {
    chloroticBlotchCMDSymptomsPlant28Checked.value =
        !chloroticBlotchCMDSymptomsPlant28Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant28Checkbox() {
    filiformsCMDSymptomsPlant28Checked.value =
        !filiformsCMDSymptomsPlant28Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant28Checkbox() {
    diebackCMDSymptomsPlant28Checked.value =
        !diebackCMDSymptomsPlant28Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant28Checkboxes() {
    mosaicCMDSymptomsPlant28Checked.value = false;
    leafDiscortionCMDSymptomsPlant28Checked.value = false;
    veinClearingCMDSymptomsPlant28Checked.value = false;
    chloroticBlotchCMDSymptomsPlant28Checked.value = false;
    filiformsCMDSymptomsPlant28Checked.value = false;
    diebackCMDSymptomsPlant28Checked.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant24SurveyController extends GetxController {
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
  var selectedPlant24Cultivar = "".obs;
  var whiteflyCountChoicePlant24 = "".obs;
  var selectedCmdSymptomSeverityPlant24 = 0.obs;
  var selectedCmdInfectionSourcePlant24 = "".obs;
  var selectedCmdLeafSymptomLocationPlant24 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant24 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant24 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant24 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant24 = 0.obs;

  final TextEditingController tnawl1Plant24Controller = TextEditingController();
  final TextEditingController tnawl2Plant24Controller = TextEditingController();
  final TextEditingController tnawl3Plant24Controller = TextEditingController();
  final TextEditingController tnawl4Plant24Controller = TextEditingController();
  final TextEditingController tnawl5Plant24Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant24 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant24 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant24Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant24Controller =
      TextEditingController();
  final TextEditingController sbnPlant24Controller = TextEditingController();
  final TextEditingController msiPlant24Controller = TextEditingController();

  var mosaicCMDSymptomsPlant24Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant24Checked = false.obs;
  var veinClearingCMDSymptomsPlant24Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant24Checked = false.obs;
  var filiformsCMDSymptomsPlant24Checked = false.obs;
  var diebackCMDSymptomsPlant24Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant24Cultivar(String cultivar) {
    selectedPlant24Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant24(String choice) {
    whiteflyCountChoicePlant24.value = choice;
  }

  void selectCMDSymptomSeverityPlant24(int choice) {
    selectedCmdSymptomSeverityPlant24.value = choice;
  }

  void selectCMDInfectionSourcePlant24(String choice) {
    selectedCmdInfectionSourcePlant24.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant24(String choice) {
    selectedCmdLeafSymptomLocationPlant24.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant24(int choice) {
    selectedCBSDLeafSymptomSeverityPlant24.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant24(String choice) {
    selectCBSDLeafSymptomLocationPlant24.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant24(int choice) {
    selectedCBSDStemSymptomSeverityPlant24.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant24(int choice) {
    selectedCBSDRootSymptomSeverityPlant24.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant24Checkbox() {
    mosaicCMDSymptomsPlant24Checked.value =
        !mosaicCMDSymptomsPlant24Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant24Checkbox() {
    leafDiscortionCMDSymptomsPlant24Checked.value =
        !leafDiscortionCMDSymptomsPlant24Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant24Checkbox() {
    veinClearingCMDSymptomsPlant24Checked.value =
        !veinClearingCMDSymptomsPlant24Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant24Checkbox() {
    chloroticBlotchCMDSymptomsPlant24Checked.value =
        !chloroticBlotchCMDSymptomsPlant24Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant24Checkbox() {
    filiformsCMDSymptomsPlant24Checked.value =
        !filiformsCMDSymptomsPlant24Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant24Checkbox() {
    diebackCMDSymptomsPlant24Checked.value =
        !diebackCMDSymptomsPlant24Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant24Checkboxes() {
    mosaicCMDSymptomsPlant24Checked.value = false;
    leafDiscortionCMDSymptomsPlant24Checked.value = false;
    veinClearingCMDSymptomsPlant24Checked.value = false;
    chloroticBlotchCMDSymptomsPlant24Checked.value = false;
    filiformsCMDSymptomsPlant24Checked.value = false;
    diebackCMDSymptomsPlant24Checked.value = false;
  }
}

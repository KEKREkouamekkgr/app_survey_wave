import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant14SurveyController extends GetxController {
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
  var selectedPlant14Cultivar = "".obs;
  var whiteflyCountChoicePlant14 = "".obs;
  var selectedCmdSymptomSeverityPlant14 = 0.obs;
  var selectedCmdInfectionSourcePlant14 = "".obs;
  var selectedCmdLeafSymptomLocationPlant14 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant14 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant14 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant14 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant14 = 0.obs;

  final TextEditingController tnawl1Plant14Controller = TextEditingController();
  final TextEditingController tnawl2Plant14Controller = TextEditingController();
  final TextEditingController tnawl3Plant14Controller = TextEditingController();
  final TextEditingController tnawl4Plant14Controller = TextEditingController();
  final TextEditingController tnawl5Plant14Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant14 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant14 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant14Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant14Controller =
      TextEditingController();
  final TextEditingController sbnPlant14Controller = TextEditingController();
  final TextEditingController msiPlant14Controller = TextEditingController();

  var mosaicCMDSymptomsPlant14Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant14Checked = false.obs;
  var veinClearingCMDSymptomsPlant14Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant14Checked = false.obs;
  var filiformsCMDSymptomsPlant14Checked = false.obs;
  var diebackCMDSymptomsPlant14Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant14Cultivar(String cultivar) {
    selectedPlant14Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant14(String choice) {
    whiteflyCountChoicePlant14.value = choice;
  }

  void selectCMDSymptomSeverityPlant14(int choice) {
    selectedCmdSymptomSeverityPlant14.value = choice;
  }

  void selectCMDInfectionSourcePlant14(String choice) {
    selectedCmdInfectionSourcePlant14.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant14(String choice) {
    selectedCmdLeafSymptomLocationPlant14.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant14(int choice) {
    selectedCBSDLeafSymptomSeverityPlant14.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant14(String choice) {
    selectCBSDLeafSymptomLocationPlant14.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant14(int choice) {
    selectedCBSDStemSymptomSeverityPlant14.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant14(int choice) {
    selectedCBSDRootSymptomSeverityPlant14.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant14Checkbox() {
    mosaicCMDSymptomsPlant14Checked.value =
        !mosaicCMDSymptomsPlant14Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant14Checkbox() {
    leafDiscortionCMDSymptomsPlant14Checked.value =
        !leafDiscortionCMDSymptomsPlant14Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant14Checkbox() {
    veinClearingCMDSymptomsPlant14Checked.value =
        !veinClearingCMDSymptomsPlant14Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant14Checkbox() {
    chloroticBlotchCMDSymptomsPlant14Checked.value =
        !chloroticBlotchCMDSymptomsPlant14Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant14Checkbox() {
    filiformsCMDSymptomsPlant14Checked.value =
        !filiformsCMDSymptomsPlant14Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant14Checkbox() {
    diebackCMDSymptomsPlant14Checked.value =
        !diebackCMDSymptomsPlant14Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant14Checkboxes() {
    mosaicCMDSymptomsPlant14Checked.value = false;
    leafDiscortionCMDSymptomsPlant14Checked.value = false;
    veinClearingCMDSymptomsPlant14Checked.value = false;
    chloroticBlotchCMDSymptomsPlant14Checked.value = false;
    filiformsCMDSymptomsPlant14Checked.value = false;
    diebackCMDSymptomsPlant14Checked.value = false;
  }
}

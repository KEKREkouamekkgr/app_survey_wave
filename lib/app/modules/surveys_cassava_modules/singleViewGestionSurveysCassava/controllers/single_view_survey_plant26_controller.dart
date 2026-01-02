import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant26SurveyController extends GetxController {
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
  var selectedPlant26Cultivar = "".obs;
  var whiteflyCountChoicePlant26 = "".obs;
  var selectedCmdSymptomSeverityPlant26 = 0.obs;
  var selectedCmdInfectionSourcePlant26 = "".obs;
  var selectedCmdLeafSymptomLocationPlant26 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant26 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant26 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant26 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant26 = 0.obs;

  final TextEditingController tnawl1Plant26Controller = TextEditingController();
  final TextEditingController tnawl2Plant26Controller = TextEditingController();
  final TextEditingController tnawl3Plant26Controller = TextEditingController();
  final TextEditingController tnawl4Plant26Controller = TextEditingController();
  final TextEditingController tnawl5Plant26Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant26 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant26 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant26Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant26Controller =
      TextEditingController();
  final TextEditingController sbnPlant26Controller = TextEditingController();
  final TextEditingController msiPlant26Controller = TextEditingController();

  var mosaicCMDSymptomsPlant26Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant26Checked = false.obs;
  var veinClearingCMDSymptomsPlant26Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant26Checked = false.obs;
  var filiformsCMDSymptomsPlant26Checked = false.obs;
  var diebackCMDSymptomsPlant26Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant26Cultivar(String cultivar) {
    selectedPlant26Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant26(String choice) {
    whiteflyCountChoicePlant26.value = choice;
  }

  void selectCMDSymptomSeverityPlant26(int choice) {
    selectedCmdSymptomSeverityPlant26.value = choice;
  }

  void selectCMDInfectionSourcePlant26(String choice) {
    selectedCmdInfectionSourcePlant26.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant26(String choice) {
    selectedCmdLeafSymptomLocationPlant26.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant26(int choice) {
    selectedCBSDLeafSymptomSeverityPlant26.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant26(String choice) {
    selectCBSDLeafSymptomLocationPlant26.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant26(int choice) {
    selectedCBSDStemSymptomSeverityPlant26.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant26(int choice) {
    selectedCBSDRootSymptomSeverityPlant26.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant26Checkbox() {
    mosaicCMDSymptomsPlant26Checked.value =
        !mosaicCMDSymptomsPlant26Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant26Checkbox() {
    leafDiscortionCMDSymptomsPlant26Checked.value =
        !leafDiscortionCMDSymptomsPlant26Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant26Checkbox() {
    veinClearingCMDSymptomsPlant26Checked.value =
        !veinClearingCMDSymptomsPlant26Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant26Checkbox() {
    chloroticBlotchCMDSymptomsPlant26Checked.value =
        !chloroticBlotchCMDSymptomsPlant26Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant26Checkbox() {
    filiformsCMDSymptomsPlant26Checked.value =
        !filiformsCMDSymptomsPlant26Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant26Checkbox() {
    diebackCMDSymptomsPlant26Checked.value =
        !diebackCMDSymptomsPlant26Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant26Checkboxes() {
    mosaicCMDSymptomsPlant26Checked.value = false;
    leafDiscortionCMDSymptomsPlant26Checked.value = false;
    veinClearingCMDSymptomsPlant26Checked.value = false;
    chloroticBlotchCMDSymptomsPlant26Checked.value = false;
    filiformsCMDSymptomsPlant26Checked.value = false;
    diebackCMDSymptomsPlant26Checked.value = false;
  }
}

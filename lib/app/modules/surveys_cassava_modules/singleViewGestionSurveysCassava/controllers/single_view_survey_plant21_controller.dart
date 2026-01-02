import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant21SurveyController extends GetxController {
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
  var selectedPlant21Cultivar = "".obs;
  var whiteflyCountChoicePlant21 = "".obs;
  var selectedCmdSymptomSeverityPlant21 = 0.obs;
  var selectedCmdInfectionSourcePlant21 = "".obs;
  var selectedCmdLeafSymptomLocationPlant21 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant21 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant21 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant21 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant21 = 0.obs;

  final TextEditingController tnawl1Plant21Controller = TextEditingController();
  final TextEditingController tnawl2Plant21Controller = TextEditingController();
  final TextEditingController tnawl3Plant21Controller = TextEditingController();
  final TextEditingController tnawl4Plant21Controller = TextEditingController();
  final TextEditingController tnawl5Plant21Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant21 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant21 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant21Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant21Controller =
      TextEditingController();
  final TextEditingController sbnPlant21Controller = TextEditingController();
  final TextEditingController msiPlant21Controller = TextEditingController();

  var mosaicCMDSymptomsPlant21Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant21Checked = false.obs;
  var veinClearingCMDSymptomsPlant21Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant21Checked = false.obs;
  var filiformsCMDSymptomsPlant21Checked = false.obs;
  var diebackCMDSymptomsPlant21Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant21Cultivar(String cultivar) {
    selectedPlant21Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant21(String choice) {
    whiteflyCountChoicePlant21.value = choice;
  }

  void selectCMDSymptomSeverityPlant21(int choice) {
    selectedCmdSymptomSeverityPlant21.value = choice;
  }

  void selectCMDInfectionSourcePlant21(String choice) {
    selectedCmdInfectionSourcePlant21.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant21(String choice) {
    selectedCmdLeafSymptomLocationPlant21.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant21(int choice) {
    selectedCBSDLeafSymptomSeverityPlant21.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant21(String choice) {
    selectCBSDLeafSymptomLocationPlant21.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant21(int choice) {
    selectedCBSDStemSymptomSeverityPlant21.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant21(int choice) {
    selectedCBSDRootSymptomSeverityPlant21.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant21Checkbox() {
    mosaicCMDSymptomsPlant21Checked.value =
        !mosaicCMDSymptomsPlant21Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant21Checkbox() {
    leafDiscortionCMDSymptomsPlant21Checked.value =
        !leafDiscortionCMDSymptomsPlant21Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant21Checkbox() {
    veinClearingCMDSymptomsPlant21Checked.value =
        !veinClearingCMDSymptomsPlant21Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant21Checkbox() {
    chloroticBlotchCMDSymptomsPlant21Checked.value =
        !chloroticBlotchCMDSymptomsPlant21Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant21Checkbox() {
    filiformsCMDSymptomsPlant21Checked.value =
        !filiformsCMDSymptomsPlant21Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant21Checkbox() {
    diebackCMDSymptomsPlant21Checked.value =
        !diebackCMDSymptomsPlant21Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant21Checkboxes() {
    mosaicCMDSymptomsPlant21Checked.value = false;
    leafDiscortionCMDSymptomsPlant21Checked.value = false;
    veinClearingCMDSymptomsPlant21Checked.value = false;
    chloroticBlotchCMDSymptomsPlant21Checked.value = false;
    filiformsCMDSymptomsPlant21Checked.value = false;
    diebackCMDSymptomsPlant21Checked.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SingleViewPlant5SurveyController extends GetxController {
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
  var selectedPlant5Cultivar = "".obs;
  var whiteflyCountChoicePlant5 = "".obs;
  var selectedCmdSymptomSeverityPlant5 = 0.obs;
  var selectedCmdInfectionSourcePlant5 = "".obs;
  var selectedCmdLeafSymptomLocationPlant5 = "".obs;
  var selectedCBSDLeafSymptomSeverityPlant5 = 0.obs;
  var selectCBSDLeafSymptomLocationPlant5 = "".obs;
  var selectedCBSDStemSymptomSeverityPlant5 = 0.obs;
  var selectedCBSDRootSymptomSeverityPlant5 = 0.obs;

  final TextEditingController tnawl1Plant5Controller = TextEditingController();
  final TextEditingController tnawl2Plant5Controller = TextEditingController();
  final TextEditingController tnawl3Plant5Controller = TextEditingController();
  final TextEditingController tnawl4Plant5Controller = TextEditingController();
  final TextEditingController tnawl5Plant5Controller = TextEditingController();

  final TextEditingController cmdSystemicityNISControllerPlant5 =
      TextEditingController();
  final TextEditingController cmdSystemicityTNSControllerPlant5 =
      TextEditingController();
  final TextEditingController cmdAdditionalNotesPlant5Controller =
      TextEditingController();
  final TextEditingController cbsdAdditionalNotesPlant5Controller =
      TextEditingController();
  final TextEditingController sbnPlant5Controller = TextEditingController();
  final TextEditingController msiPlant5Controller = TextEditingController();

  var mosaicCMDSymptomsPlant5Checked = false.obs;
  var leafDiscortionCMDSymptomsPlant5Checked = false.obs;
  var veinClearingCMDSymptomsPlant5Checked = false.obs;
  var chloroticBlotchCMDSymptomsPlant5Checked = false.obs;
  var filiformsCMDSymptomsPlant5Checked = false.obs;
  var diebackCMDSymptomsPlant5Checked = false.obs;

  // Méthode pour changer le choix
  void selectPlant5Cultivar(String cultivar) {
    selectedPlant5Cultivar.value = cultivar;
  }

  // Méthode pour sélectionner une option
  void selectWhiteflyCountChoicePlant5(String choice) {
    whiteflyCountChoicePlant5.value = choice;
  }

  void selectCMDSymptomSeverityPlant5(int choice) {
    selectedCmdSymptomSeverityPlant5.value = choice;
  }

  void selectCMDInfectionSourcePlant5(String choice) {
    selectedCmdInfectionSourcePlant5.value = choice;
  }

  void selectCMDLeafSymptomLocationPlant5(String choice) {
    selectedCmdLeafSymptomLocationPlant5.value = choice;
  }

  void selectCBSDLeafSymptomSeverityPlant5(int choice) {
    selectedCBSDLeafSymptomSeverityPlant5.value = choice;
  }

  void selectedCBSDLeafSymptomLocationPlant5(String choice) {
    selectCBSDLeafSymptomLocationPlant5.value = choice;
  }

  void selectCBSDStemSymptomSeverityPlant5(int choice) {
    selectedCBSDStemSymptomSeverityPlant5.value = choice;
  }

  void selectCBSDRootSymptomSeverityPlant5(int choice) {
    selectedCBSDRootSymptomSeverityPlant5.value = choice;
  }

  // Variable observable pour suivre l'état de la checkbox
  void toggleMosaicCMDSymptomsPlant5Checkbox() {
    mosaicCMDSymptomsPlant5Checked.value =
        !mosaicCMDSymptomsPlant5Checked.value;
  }

  void toggleLeafDiscortionCMDSymptomsPlant5Checkbox() {
    leafDiscortionCMDSymptomsPlant5Checked.value =
        !leafDiscortionCMDSymptomsPlant5Checked.value;
  }

  void toggleVeinClearingCMDSymptomsPlant5Checkbox() {
    veinClearingCMDSymptomsPlant5Checked.value =
        !veinClearingCMDSymptomsPlant5Checked.value;
  }

  void toggleChloroticBlotchCMDSymptomsPlant5Checkbox() {
    chloroticBlotchCMDSymptomsPlant5Checked.value =
        !chloroticBlotchCMDSymptomsPlant5Checked.value;
  }

  void toggleFiliformsCMDSymptomsPlant5Checkbox() {
    filiformsCMDSymptomsPlant5Checked.value =
        !filiformsCMDSymptomsPlant5Checked.value;
  }

  void toggleDiebackCMDSymptomsPlant5Checkbox() {
    diebackCMDSymptomsPlant5Checked.value =
        !diebackCMDSymptomsPlant5Checked.value;
  }

  void resetCmdSymptomsDescriptionPlant5Checkboxes() {
    mosaicCMDSymptomsPlant5Checked.value = false;
    leafDiscortionCMDSymptomsPlant5Checked.value = false;
    veinClearingCMDSymptomsPlant5Checked.value = false;
    chloroticBlotchCMDSymptomsPlant5Checked.value = false;
    filiformsCMDSymptomsPlant5Checked.value = false;
    diebackCMDSymptomsPlant5Checked.value = false;
  }
}

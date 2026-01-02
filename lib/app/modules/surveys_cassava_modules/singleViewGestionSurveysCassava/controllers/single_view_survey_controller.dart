import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'package:wave_center/app/data/databases/db_local_cassava.dart';
import 'package:wave_center/app/data/models/cassava/survey_cassava_model.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_general_information_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant10_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant11_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant12_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant13_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant14_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant15_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant16_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant17_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant18_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant19_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant1_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant20_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant21_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant22_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant23_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant24_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant25_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant26_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant27_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant28_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant29_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant2_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant30_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant3_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant4_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant5_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant6_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant7_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant8_controller.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_plant9_controller.dart';
import 'package:wave_center/app/routes/app_pages.dart';

class SingleViewGestionSurveyController extends GetxController {
  @override
  void onInit() {
    super.onInit();

    // Vérifie si Get.arguments n'est pas null et contient 'edit_survey_id'
    if (Get.arguments != null && Get.arguments!['edit_survey_id'] != null) {
      currentSurveyId = Get.arguments!['edit_survey_id'] is int
          ? Get.arguments!['edit_survey_id']
          : int.tryParse(Get.arguments!['edit_survey_id'].toString());
    } else {
      currentSurveyId = null; // Aucun ID fourni
    }

    print("✅ Survey ID récupéré : $currentSurveyId");
    fetchedSurveys();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  //TODO: Implement SurveyController

  final SingleViewGeneralInformationController
      singleGeneralInformationController = Get.put(
    SingleViewGeneralInformationController(),
  );
  final SingleViewPlant1SurveyController singleViewPlant1Controller = Get.put(
    SingleViewPlant1SurveyController(),
  );
  final SingleViewPlant2SurveyController singleViewPlant2Controller = Get.put(
    SingleViewPlant2SurveyController(),
  );
  final SingleViewPlant3SurveyController singleViewPlant3Controller = Get.put(
    SingleViewPlant3SurveyController(),
  );
  final SingleViewPlant4SurveyController singleViewPlant4Controller = Get.put(
    SingleViewPlant4SurveyController(),
  );
  final SingleViewPlant5SurveyController singleViewPlant5Controller = Get.put(
    SingleViewPlant5SurveyController(),
  );
  final SingleViewPlant6SurveyController singleViewPlant6Controller = Get.put(
    SingleViewPlant6SurveyController(),
  );
  final SingleViewPlant7SurveyController singleViewPlant7Controller = Get.put(
    SingleViewPlant7SurveyController(),
  );
  final SingleViewPlant8SurveyController singleViewPlant8Controller = Get.put(
    SingleViewPlant8SurveyController(),
  );
  final SingleViewPlant9SurveyController singleViewPlant9Controller = Get.put(
    SingleViewPlant9SurveyController(),
  );
  final SingleViewPlant10SurveyController singleViewPlant10Controller = Get.put(
    SingleViewPlant10SurveyController(),
  );
  final SingleViewPlant11SurveyController singleViewPlant11Controller = Get.put(
    SingleViewPlant11SurveyController(),
  );
  final SingleViewPlant12SurveyController singleViewPlant12Controller = Get.put(
    SingleViewPlant12SurveyController(),
  );
  final SingleViewPlant13SurveyController singleViewPlant13Controller = Get.put(
    SingleViewPlant13SurveyController(),
  );
  final SingleViewPlant14SurveyController singleViewPlant14Controller = Get.put(
    SingleViewPlant14SurveyController(),
  );
  final SingleViewPlant15SurveyController singleViewPlant15Controller = Get.put(
    SingleViewPlant15SurveyController(),
  );
  final SingleViewPlant16SurveyController singleViewPlant16Controller = Get.put(
    SingleViewPlant16SurveyController(),
  );
  final SingleViewPlant17SurveyController singleViewPlant17Controller = Get.put(
    SingleViewPlant17SurveyController(),
  );
  final SingleViewPlant18SurveyController singleViewPlant18Controller = Get.put(
    SingleViewPlant18SurveyController(),
  );
  final SingleViewPlant19SurveyController singleViewPlant19Controller = Get.put(
    SingleViewPlant19SurveyController(),
  );
  final SingleViewPlant20SurveyController singleViewPlant20Controller = Get.put(
    SingleViewPlant20SurveyController(),
  );
  final SingleViewPlant21SurveyController singleViewPlant21Controller = Get.put(
    SingleViewPlant21SurveyController(),
  );
  final SingleViewPlant22SurveyController singleViewPlant22Controller = Get.put(
    SingleViewPlant22SurveyController(),
  );
  final SingleViewPlant23SurveyController singleViewPlant23Controller = Get.put(
    SingleViewPlant23SurveyController(),
  );
  final SingleViewPlant24SurveyController singleViewPlant24Controller = Get.put(
    SingleViewPlant24SurveyController(),
  );
  final SingleViewPlant25SurveyController singleViewPlant25Controller = Get.put(
    SingleViewPlant25SurveyController(),
  );
  final SingleViewPlant26SurveyController singleViewPlant26Controller = Get.put(
    SingleViewPlant26SurveyController(),
  );
  final SingleViewPlant27SurveyController singleViewPlant27Controller = Get.put(
    SingleViewPlant27SurveyController(),
  );
  final SingleViewPlant28SurveyController singleViewPlant28Controller = Get.put(
    SingleViewPlant28SurveyController(),
  );
  final SingleViewPlant29SurveyController singleViewPlant29Controller = Get.put(
    SingleViewPlant29SurveyController(),
  );
  final SingleViewPlant30SurveyController singleViewPlant30Controller = Get.put(
    SingleViewPlant30SurveyController(),
  );

  var surveys = <SurveyModel>[].obs;
  late var singleSurvey;
  final DatabaseLocal dbLocal = DatabaseLocal();
  int? currentSurveyId;
  Future<void> fetchedSurveys() async {
    try {
      final fetchedSurveys = await dbLocal.getSurveys();
      surveys.assignAll(fetchedSurveys);
    } catch (e) {
      Get.snackbar('Erreur', 'Impossible de récupérer les données');
    }
  }

  Future<void> updateSurvey(SurveyModel survey) async {
    if (survey.id == null) {
      print("❌ Erreur : Impossible de mettre à jour un survey sans ID !");
      return;
    }

    int result = await dbLocal.updateSurvey(survey);

    if (result > 0) {
      await fetchedSurveys(); // Rafraîchir les données seulement si la mise à jour réussit
    } else {
      print("⚠️ Aucune ligne mise à jour !");
    }
  }

  Future<SurveyModel?> getSurveyById(int id) async {
    var survey = await dbLocal.getSurveyById(id);

    if (survey != null) {
      singleSurvey = survey; // Mettre à jour l'objet global
      singleGeneralInformationController.tmController.text =
          singleSurvey.tmController;
      singleGeneralInformationController.lfssController.text =
          singleSurvey.lfssController;
      singleGeneralInformationController.lfsfController.text =
          singleSurvey.lfsfController;
      singleGeneralInformationController.fnController.text =
          singleSurvey.fnController;

      singleGeneralInformationController.selectedDatePage1.value =
          DateFormat('dd/MM/yyyy').parse(singleSurvey.formattedDatePage1);

      singleGeneralInformationController.selectedTimePage1.value =
          TimeOfDay.fromDateTime(
              DateFormat('HH:mm').parse(singleSurvey.formattedTime));

      singleGeneralInformationController.scController.text =
          singleSurvey.scController;

      singleGeneralInformationController.spaGPSAutoController.value =
          singleSurvey.spaGPSAutoController;

      singleGeneralInformationController.latGPSAutoController.value =
          singleSurvey.latGPSAutoController;

      singleGeneralInformationController.longGPSAutoController.value =
          singleSurvey.longGPSAutoController;

      singleGeneralInformationController.altGPSAutoController.value =
          singleSurvey.altGPSAutoController;
      singleGeneralInformationController.accGPSAutoController.value =
          singleSurvey.accGPSAutoController;

      singleGeneralInformationController.selectedOptionNorthSouth.value =
          singleSurvey.selectedOptionNorthSouth;
      singleGeneralInformationController.dlaController.text =
          singleSurvey.dlaController;
      singleGeneralInformationController.selectedOptionEastWest.value =
          singleSurvey.selectedOptionEastWest;

      singleGeneralInformationController.dloController.text =
          singleSurvey.dloController;
      // Charger les valeurs enregistrées pour Pays, Région et District
      singleGeneralInformationController.selectedInstitution.value =
          singleSurvey.selectedInstitution;
      singleGeneralInformationController.selectedCountry.value =
          singleSurvey.selectedCountry;
      singleGeneralInformationController.selectedRegion.value =
          singleSurvey.selectedRegion;

      singleGeneralInformationController.selectedDistrict.value =
          singleSurvey.selectedDistrict;
      singleGeneralInformationController.falGPSController.text =
          singleSurvey.falGPSController;
      singleGeneralInformationController.locationVillageController.text =
          singleSurvey.locationVillageController;
      singleGeneralInformationController.dtslfsController.text =
          singleSurvey.dtslfsController;
      singleGeneralInformationController.ncfpslfsController.text =
          singleSurvey.ncfpslfsController;

      singleGeneralInformationController.cropAgeController.text =
          singleSurvey.cropAgeController;
      singleGeneralInformationController.dCulController.text =
          singleSurvey.dCulController;
      singleGeneralInformationController.sdCulController.text =
          singleSurvey.sdCulController;
      singleGeneralInformationController.thdCulController.text =
          singleSurvey.thdCulController;
      singleGeneralInformationController.novController.text =
          singleSurvey.novController;
      singleGeneralInformationController.afsController.text =
          singleSurvey.afsController;
      singleGeneralInformationController.selectedFieldAreaUnit.value =
          singleSurvey.selectedFieldAreaUnit;
      singleGeneralInformationController.selectedFieldPlantingType.value =
          singleSurvey.selectedFieldPlantingType;
      singleGeneralInformationController.ninterfieldController.text =
          singleSurvey.ninterfieldController;

      singleGeneralInformationController.selectedImageFarmPath.value =
          singleSurvey.imageFarmPath;
      print('✅ Image path loaded: ${singleSurvey.imageFarmPath}');
      //plant1
      singleViewPlant1Controller.selectedPlant1Cultivar.value =
          singleSurvey.selectedPlant1Cultivar;
      singleViewPlant1Controller.whiteflyCountChoicePlant1.value =
          singleSurvey.whiteflyCountChoicePlant1;
      singleViewPlant1Controller.tnawl1Plant1Controller.text =
          singleSurvey.tnawl1Plant1Controller;
      singleViewPlant1Controller.tnawl2Plant1Controller.text =
          singleSurvey.tnawl2Plant1Controller;
      singleViewPlant1Controller.tnawl3Plant1Controller.text =
          singleSurvey.tnawl3Plant1Controller;
      singleViewPlant1Controller.tnawl4Plant1Controller.text =
          singleSurvey.tnawl4Plant1Controller;
      singleViewPlant1Controller.tnawl5Plant1Controller.text =
          singleSurvey.tnawl5Plant1Controller;
      singleViewPlant1Controller.selectedCmdSymptomSeverityPlant1.value =
          singleSurvey.selectedCmdSymptomSeverityPlant1;
      singleViewPlant1Controller.selectedCmdInfectionSourcePlant1.value =
          singleSurvey.selectedCmdInfectionSourcePlant1;
      singleViewPlant1Controller.selectedCmdLeafSymptomLocationPlant1.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant1;
      singleViewPlant1Controller.selectedCBSDLeafSymptomSeverityPlant1.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant1;
      singleViewPlant1Controller.selectCBSDLeafSymptomLocationPlant1.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant1;
      singleViewPlant1Controller.selectedCBSDStemSymptomSeverityPlant1.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant1;
      singleViewPlant1Controller.selectedCBSDRootSymptomSeverityPlant1.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant1;
      singleViewPlant1Controller.cmdSystemicityNISControllerPlant1.text =
          singleSurvey.cmdSystemicityNISControllerPlant1;
      singleViewPlant1Controller.cmdSystemicityTNSControllerPlant1.text =
          singleSurvey.cmdSystemicityTNSControllerPlant1;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant1Controller.mosaicCMDSymptomsPlant1Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant1Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant1Checked
              : singleSurvey.mosaicCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant1Controller.leafDiscortionCMDSymptomsPlant1Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant1Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant1Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant1Controller.veinClearingCMDSymptomsPlant1Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant1Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant1Checked
              : singleSurvey.veinClearingCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant1Controller.chloroticBlotchCMDSymptomsPlant1Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant1Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant1Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant1Controller.filiformsCMDSymptomsPlant1Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant1Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant1Checked
              : singleSurvey.filiformsCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant1Controller.diebackCMDSymptomsPlant1Checked.value =
          singleSurvey.diebackCMDSymptomsPlant1Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant1Checked
              : singleSurvey.diebackCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant1Controller.cbsdAdditionalNotesPlant1Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant1Controller;
      singleViewPlant1Controller.sbnPlant1Controller.text =
          singleSurvey.sbnPlant1Controller;
      singleViewPlant1Controller.msiPlant1Controller.text =
          singleSurvey.msiPlant1Controller;
      singleViewPlant1Controller.cmdAdditionalNotesPlant1Controller.text =
          singleSurvey.cmdAdditionalNotesPlant1Controller;

      singleGeneralInformationController.selectedImagePlant1Path.value =
          singleSurvey.imagePath1;
      print('✅ Image path loaded: ${singleSurvey.imagePath1}');

      //plant2
      singleViewPlant2Controller.selectedPlant2Cultivar.value =
          singleSurvey.selectedPlant2Cultivar;
      singleViewPlant2Controller.whiteflyCountChoicePlant2.value =
          singleSurvey.whiteflyCountChoicePlant2;
      singleViewPlant2Controller.tnawl1Plant2Controller.text =
          singleSurvey.tnawl1Plant2Controller;
      singleViewPlant2Controller.tnawl2Plant2Controller.text =
          singleSurvey.tnawl2Plant2Controller;
      singleViewPlant2Controller.tnawl3Plant2Controller.text =
          singleSurvey.tnawl3Plant2Controller;
      singleViewPlant2Controller.tnawl4Plant2Controller.text =
          singleSurvey.tnawl4Plant2Controller;
      singleViewPlant2Controller.tnawl5Plant2Controller.text =
          singleSurvey.tnawl5Plant2Controller;
      singleViewPlant2Controller.selectedCmdSymptomSeverityPlant2.value =
          singleSurvey.selectedCmdSymptomSeverityPlant2;
      singleViewPlant2Controller.selectedCmdInfectionSourcePlant2.value =
          singleSurvey.selectedCmdInfectionSourcePlant2;
      singleViewPlant2Controller.selectedCmdLeafSymptomLocationPlant2.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant2;
      singleViewPlant2Controller.selectedCBSDLeafSymptomSeverityPlant2.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant2;
      singleViewPlant2Controller.selectCBSDLeafSymptomLocationPlant2.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant2;
      singleViewPlant2Controller.selectedCBSDStemSymptomSeverityPlant2.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant2;
      singleViewPlant2Controller.selectedCBSDRootSymptomSeverityPlant2.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant2;
      singleViewPlant2Controller.cmdSystemicityNISControllerPlant2.text =
          singleSurvey.cmdSystemicityNISControllerPlant2;
      singleViewPlant2Controller.cmdSystemicityTNSControllerPlant2.text =
          singleSurvey.cmdSystemicityTNSControllerPlant2;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant2Controller.mosaicCMDSymptomsPlant2Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant2Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant2Checked
              : singleSurvey.mosaicCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant2Controller.leafDiscortionCMDSymptomsPlant2Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant2Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant2Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant2Controller.veinClearingCMDSymptomsPlant2Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant2Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant2Checked
              : singleSurvey.veinClearingCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant2Controller.chloroticBlotchCMDSymptomsPlant2Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant2Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant2Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant2Controller.filiformsCMDSymptomsPlant2Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant2Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant2Checked
              : singleSurvey.filiformsCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant2Controller.diebackCMDSymptomsPlant2Checked.value =
          singleSurvey.diebackCMDSymptomsPlant2Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant2Checked
              : singleSurvey.diebackCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant2Controller.cbsdAdditionalNotesPlant2Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant2Controller;
      singleViewPlant2Controller.sbnPlant2Controller.text =
          singleSurvey.sbnPlant2Controller;
      singleViewPlant2Controller.msiPlant2Controller.text =
          singleSurvey.msiPlant2Controller;
      singleViewPlant2Controller.cmdAdditionalNotesPlant2Controller.text =
          singleSurvey.cmdAdditionalNotesPlant2Controller;
      singleGeneralInformationController.selectedImagePlant2Path.value =
          singleSurvey.imagePath2;
      print('✅ Image path loaded: ${singleSurvey.imagePath2}');
      //plant3
      singleViewPlant3Controller.selectedPlant3Cultivar.value =
          singleSurvey.selectedPlant3Cultivar;
      singleViewPlant3Controller.whiteflyCountChoicePlant3.value =
          singleSurvey.whiteflyCountChoicePlant3;
      singleViewPlant3Controller.tnawl1Plant3Controller.text =
          singleSurvey.tnawl1Plant3Controller;
      singleViewPlant3Controller.tnawl2Plant3Controller.text =
          singleSurvey.tnawl2Plant3Controller;
      singleViewPlant3Controller.tnawl3Plant3Controller.text =
          singleSurvey.tnawl3Plant3Controller;
      singleViewPlant3Controller.tnawl4Plant3Controller.text =
          singleSurvey.tnawl4Plant3Controller;
      singleViewPlant3Controller.tnawl5Plant3Controller.text =
          singleSurvey.tnawl5Plant3Controller;
      singleViewPlant3Controller.selectedCmdSymptomSeverityPlant3.value =
          singleSurvey.selectedCmdSymptomSeverityPlant3;
      singleViewPlant3Controller.selectedCmdInfectionSourcePlant3.value =
          singleSurvey.selectedCmdInfectionSourcePlant3;
      singleViewPlant3Controller.selectedCmdLeafSymptomLocationPlant3.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant3;
      singleViewPlant3Controller.selectedCBSDLeafSymptomSeverityPlant3.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant3;
      singleViewPlant3Controller.selectCBSDLeafSymptomLocationPlant3.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant3;
      singleViewPlant3Controller.selectedCBSDStemSymptomSeverityPlant3.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant3;
      singleViewPlant3Controller.selectedCBSDRootSymptomSeverityPlant3.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant3;
      singleViewPlant3Controller.cmdSystemicityNISControllerPlant3.text =
          singleSurvey.cmdSystemicityNISControllerPlant3;
      singleViewPlant3Controller.cmdSystemicityTNSControllerPlant3.text =
          singleSurvey.cmdSystemicityTNSControllerPlant3;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant3Controller.mosaicCMDSymptomsPlant3Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant3Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant3Checked
              : singleSurvey.mosaicCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant3Controller.leafDiscortionCMDSymptomsPlant3Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant3Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant3Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant3Controller.veinClearingCMDSymptomsPlant3Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant3Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant3Checked
              : singleSurvey.veinClearingCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant3Controller.chloroticBlotchCMDSymptomsPlant3Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant3Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant3Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant3Controller.filiformsCMDSymptomsPlant3Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant3Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant3Checked
              : singleSurvey.filiformsCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant3Controller.diebackCMDSymptomsPlant3Checked.value =
          singleSurvey.diebackCMDSymptomsPlant3Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant3Checked
              : singleSurvey.diebackCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant3Controller.cbsdAdditionalNotesPlant3Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant3Controller;
      singleViewPlant3Controller.sbnPlant3Controller.text =
          singleSurvey.sbnPlant3Controller;
      singleViewPlant3Controller.msiPlant3Controller.text =
          singleSurvey.msiPlant3Controller;
      singleViewPlant3Controller.cmdAdditionalNotesPlant3Controller.text =
          singleSurvey.cmdAdditionalNotesPlant3Controller;
      singleGeneralInformationController.selectedImagePlant3Path.value =
          singleSurvey.imagePath3;
      print('✅ Image path loaded: ${singleSurvey.imagePath3}');

      //plant4
      singleViewPlant4Controller.selectedPlant4Cultivar.value =
          singleSurvey.selectedPlant4Cultivar;
      singleViewPlant4Controller.whiteflyCountChoicePlant4.value =
          singleSurvey.whiteflyCountChoicePlant4;
      singleViewPlant4Controller.tnawl1Plant4Controller.text =
          singleSurvey.tnawl1Plant4Controller;
      singleViewPlant4Controller.tnawl2Plant4Controller.text =
          singleSurvey.tnawl2Plant4Controller;
      singleViewPlant4Controller.tnawl3Plant4Controller.text =
          singleSurvey.tnawl3Plant4Controller;
      singleViewPlant4Controller.tnawl4Plant4Controller.text =
          singleSurvey.tnawl4Plant4Controller;
      singleViewPlant4Controller.tnawl5Plant4Controller.text =
          singleSurvey.tnawl5Plant4Controller;
      singleViewPlant4Controller.selectedCmdSymptomSeverityPlant4.value =
          singleSurvey.selectedCmdSymptomSeverityPlant4;
      singleViewPlant4Controller.selectedCmdInfectionSourcePlant4.value =
          singleSurvey.selectedCmdInfectionSourcePlant4;
      singleViewPlant4Controller.selectedCmdLeafSymptomLocationPlant4.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant4;
      singleViewPlant4Controller.selectedCBSDLeafSymptomSeverityPlant4.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant4;
      singleViewPlant4Controller.selectCBSDLeafSymptomLocationPlant4.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant4;
      singleViewPlant4Controller.selectedCBSDStemSymptomSeverityPlant4.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant4;
      singleViewPlant4Controller.selectedCBSDRootSymptomSeverityPlant4.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant4;
      singleViewPlant4Controller.cmdSystemicityNISControllerPlant4.text =
          singleSurvey.cmdSystemicityNISControllerPlant4;
      singleViewPlant4Controller.cmdSystemicityTNSControllerPlant4.text =
          singleSurvey.cmdSystemicityTNSControllerPlant4;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant4Controller.mosaicCMDSymptomsPlant4Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant4Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant4Checked
              : singleSurvey.mosaicCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant4Controller.leafDiscortionCMDSymptomsPlant4Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant4Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant4Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant4Controller.veinClearingCMDSymptomsPlant4Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant4Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant4Checked
              : singleSurvey.veinClearingCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant4Controller.chloroticBlotchCMDSymptomsPlant4Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant4Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant4Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant4Controller.filiformsCMDSymptomsPlant4Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant4Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant4Checked
              : singleSurvey.filiformsCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant4Controller.diebackCMDSymptomsPlant4Checked.value =
          singleSurvey.diebackCMDSymptomsPlant4Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant4Checked
              : singleSurvey.diebackCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant4Controller.cbsdAdditionalNotesPlant4Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant4Controller;
      singleViewPlant4Controller.sbnPlant4Controller.text =
          singleSurvey.sbnPlant4Controller;
      singleViewPlant4Controller.msiPlant4Controller.text =
          singleSurvey.msiPlant4Controller;
      singleViewPlant4Controller.cmdAdditionalNotesPlant4Controller.text =
          singleSurvey.cmdAdditionalNotesPlant4Controller;
      singleGeneralInformationController.selectedImagePlant4Path.value =
          singleSurvey.imagePath4;
      print('✅ Image path loaded: ${singleSurvey.imagePath4}');

      //plant5
      singleViewPlant5Controller.selectedPlant5Cultivar.value =
          singleSurvey.selectedPlant5Cultivar;
      singleViewPlant5Controller.whiteflyCountChoicePlant5.value =
          singleSurvey.whiteflyCountChoicePlant5;
      singleViewPlant5Controller.tnawl1Plant5Controller.text =
          singleSurvey.tnawl1Plant5Controller;
      singleViewPlant5Controller.tnawl2Plant5Controller.text =
          singleSurvey.tnawl2Plant5Controller;
      singleViewPlant5Controller.tnawl3Plant5Controller.text =
          singleSurvey.tnawl3Plant5Controller;
      singleViewPlant5Controller.tnawl4Plant5Controller.text =
          singleSurvey.tnawl4Plant5Controller;
      singleViewPlant5Controller.tnawl5Plant5Controller.text =
          singleSurvey.tnawl5Plant5Controller;
      singleViewPlant5Controller.selectedCmdSymptomSeverityPlant5.value =
          singleSurvey.selectedCmdSymptomSeverityPlant5;
      singleViewPlant5Controller.selectedCmdInfectionSourcePlant5.value =
          singleSurvey.selectedCmdInfectionSourcePlant5;
      singleViewPlant5Controller.selectedCmdLeafSymptomLocationPlant5.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant5;
      singleViewPlant5Controller.selectedCBSDLeafSymptomSeverityPlant5.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant5;
      singleViewPlant5Controller.selectCBSDLeafSymptomLocationPlant5.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant5;
      singleViewPlant5Controller.selectedCBSDStemSymptomSeverityPlant5.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant5;
      singleViewPlant5Controller.selectedCBSDRootSymptomSeverityPlant5.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant5;
      singleViewPlant5Controller.cmdSystemicityNISControllerPlant5.text =
          singleSurvey.cmdSystemicityNISControllerPlant5;
      singleViewPlant5Controller.cmdSystemicityTNSControllerPlant5.text =
          singleSurvey.cmdSystemicityTNSControllerPlant5;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant5Controller.mosaicCMDSymptomsPlant5Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant5Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant5Checked
              : singleSurvey.mosaicCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant5Controller.leafDiscortionCMDSymptomsPlant5Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant5Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant5Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant5Controller.veinClearingCMDSymptomsPlant5Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant5Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant5Checked
              : singleSurvey.veinClearingCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant5Controller.chloroticBlotchCMDSymptomsPlant5Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant5Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant5Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant5Controller.filiformsCMDSymptomsPlant5Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant5Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant5Checked
              : singleSurvey.filiformsCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant5Controller.diebackCMDSymptomsPlant5Checked.value =
          singleSurvey.diebackCMDSymptomsPlant5Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant5Checked
              : singleSurvey.diebackCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant5Controller.cbsdAdditionalNotesPlant5Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant5Controller;
      singleViewPlant5Controller.sbnPlant5Controller.text =
          singleSurvey.sbnPlant5Controller;
      singleViewPlant5Controller.msiPlant5Controller.text =
          singleSurvey.msiPlant5Controller;
      singleViewPlant5Controller.cmdAdditionalNotesPlant5Controller.text =
          singleSurvey.cmdAdditionalNotesPlant5Controller;

      singleGeneralInformationController.selectedImagePlant5Path.value =
          singleSurvey.imagePath5;
      print('✅ Image path loaded: ${singleSurvey.imagePath5}');

      //plant6
      singleViewPlant6Controller.selectedPlant6Cultivar.value =
          singleSurvey.selectedPlant6Cultivar;
      singleViewPlant6Controller.whiteflyCountChoicePlant6.value =
          singleSurvey.whiteflyCountChoicePlant6;
      singleViewPlant6Controller.tnawl1Plant6Controller.text =
          singleSurvey.tnawl1Plant6Controller;
      singleViewPlant6Controller.tnawl2Plant6Controller.text =
          singleSurvey.tnawl2Plant6Controller;
      singleViewPlant6Controller.tnawl3Plant6Controller.text =
          singleSurvey.tnawl3Plant6Controller;
      singleViewPlant6Controller.tnawl4Plant6Controller.text =
          singleSurvey.tnawl4Plant6Controller;
      singleViewPlant6Controller.tnawl5Plant6Controller.text =
          singleSurvey.tnawl5Plant6Controller;
      singleViewPlant6Controller.selectedCmdSymptomSeverityPlant6.value =
          singleSurvey.selectedCmdSymptomSeverityPlant6;
      singleViewPlant6Controller.selectedCmdInfectionSourcePlant6.value =
          singleSurvey.selectedCmdInfectionSourcePlant6;
      singleViewPlant6Controller.selectedCmdLeafSymptomLocationPlant6.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant6;
      singleViewPlant6Controller.selectedCBSDLeafSymptomSeverityPlant6.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant6;
      singleViewPlant6Controller.selectCBSDLeafSymptomLocationPlant6.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant6;
      singleViewPlant6Controller.selectedCBSDStemSymptomSeverityPlant6.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant6;
      singleViewPlant6Controller.selectedCBSDRootSymptomSeverityPlant6.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant6;
      singleViewPlant6Controller.cmdSystemicityNISControllerPlant6.text =
          singleSurvey.cmdSystemicityNISControllerPlant6;
      singleViewPlant6Controller.cmdSystemicityTNSControllerPlant6.text =
          singleSurvey.cmdSystemicityTNSControllerPlant6;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant6Controller.mosaicCMDSymptomsPlant6Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant6Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant6Checked
              : singleSurvey.mosaicCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant6Controller.leafDiscortionCMDSymptomsPlant6Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant6Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant6Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant6Controller.veinClearingCMDSymptomsPlant6Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant6Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant6Checked
              : singleSurvey.veinClearingCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant6Controller.chloroticBlotchCMDSymptomsPlant6Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant6Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant6Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant6Controller.filiformsCMDSymptomsPlant6Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant6Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant6Checked
              : singleSurvey.filiformsCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant6Controller.diebackCMDSymptomsPlant6Checked.value =
          singleSurvey.diebackCMDSymptomsPlant6Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant6Checked
              : singleSurvey.diebackCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant6Controller.cbsdAdditionalNotesPlant6Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant6Controller;
      singleViewPlant6Controller.sbnPlant6Controller.text =
          singleSurvey.sbnPlant6Controller;
      singleViewPlant6Controller.msiPlant6Controller.text =
          singleSurvey.msiPlant6Controller;
      singleViewPlant6Controller.cmdAdditionalNotesPlant6Controller.text =
          singleSurvey.cmdAdditionalNotesPlant6Controller;
      singleGeneralInformationController.selectedImagePlant6Path.value =
          singleSurvey.imagePath6;
      print('✅ Image path loaded: ${singleSurvey.imagePath6}');

      //plant7
      singleViewPlant7Controller.selectedPlant7Cultivar.value =
          singleSurvey.selectedPlant7Cultivar;
      singleViewPlant7Controller.whiteflyCountChoicePlant7.value =
          singleSurvey.whiteflyCountChoicePlant7;
      singleViewPlant7Controller.tnawl1Plant7Controller.text =
          singleSurvey.tnawl1Plant7Controller;
      singleViewPlant7Controller.tnawl2Plant7Controller.text =
          singleSurvey.tnawl2Plant7Controller;
      singleViewPlant7Controller.tnawl3Plant7Controller.text =
          singleSurvey.tnawl3Plant7Controller;
      singleViewPlant7Controller.tnawl4Plant7Controller.text =
          singleSurvey.tnawl4Plant7Controller;
      singleViewPlant7Controller.tnawl5Plant7Controller.text =
          singleSurvey.tnawl5Plant7Controller;
      singleViewPlant7Controller.selectedCmdSymptomSeverityPlant7.value =
          singleSurvey.selectedCmdSymptomSeverityPlant7;
      singleViewPlant7Controller.selectedCmdInfectionSourcePlant7.value =
          singleSurvey.selectedCmdInfectionSourcePlant7;
      singleViewPlant7Controller.selectedCmdLeafSymptomLocationPlant7.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant7;
      singleViewPlant7Controller.selectedCBSDLeafSymptomSeverityPlant7.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant7;
      singleViewPlant7Controller.selectCBSDLeafSymptomLocationPlant7.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant7;
      singleViewPlant7Controller.selectedCBSDStemSymptomSeverityPlant7.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant7;
      singleViewPlant7Controller.selectedCBSDRootSymptomSeverityPlant7.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant7;
      singleViewPlant7Controller.cmdSystemicityNISControllerPlant7.text =
          singleSurvey.cmdSystemicityNISControllerPlant7;
      singleViewPlant7Controller.cmdSystemicityTNSControllerPlant7.text =
          singleSurvey.cmdSystemicityTNSControllerPlant7;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant7Controller.mosaicCMDSymptomsPlant7Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant7Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant7Checked
              : singleSurvey.mosaicCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant7Controller.leafDiscortionCMDSymptomsPlant7Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant7Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant7Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant7Controller.veinClearingCMDSymptomsPlant7Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant7Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant7Checked
              : singleSurvey.veinClearingCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant7Controller.chloroticBlotchCMDSymptomsPlant7Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant7Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant7Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant7Controller.filiformsCMDSymptomsPlant7Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant7Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant7Checked
              : singleSurvey.filiformsCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant7Controller.diebackCMDSymptomsPlant7Checked.value =
          singleSurvey.diebackCMDSymptomsPlant7Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant7Checked
              : singleSurvey.diebackCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant7Controller.cbsdAdditionalNotesPlant7Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant7Controller;
      singleViewPlant7Controller.sbnPlant7Controller.text =
          singleSurvey.sbnPlant7Controller;
      singleViewPlant7Controller.msiPlant7Controller.text =
          singleSurvey.msiPlant7Controller;
      singleViewPlant7Controller.cmdAdditionalNotesPlant7Controller.text =
          singleSurvey.cmdAdditionalNotesPlant7Controller;
      singleGeneralInformationController.selectedImagePlant7Path.value =
          singleSurvey.imagePath7;
      print('✅ Image path loaded: ${singleSurvey.imagePath7}');

      //plant8
      singleViewPlant8Controller.selectedPlant8Cultivar.value =
          singleSurvey.selectedPlant8Cultivar;
      singleViewPlant8Controller.whiteflyCountChoicePlant8.value =
          singleSurvey.whiteflyCountChoicePlant8;
      singleViewPlant8Controller.tnawl1Plant8Controller.text =
          singleSurvey.tnawl1Plant8Controller;
      singleViewPlant8Controller.tnawl2Plant8Controller.text =
          singleSurvey.tnawl2Plant8Controller;
      singleViewPlant8Controller.tnawl3Plant8Controller.text =
          singleSurvey.tnawl3Plant8Controller;
      singleViewPlant8Controller.tnawl4Plant8Controller.text =
          singleSurvey.tnawl4Plant8Controller;
      singleViewPlant8Controller.tnawl5Plant8Controller.text =
          singleSurvey.tnawl5Plant8Controller;
      singleViewPlant8Controller.selectedCmdSymptomSeverityPlant8.value =
          singleSurvey.selectedCmdSymptomSeverityPlant8;
      singleViewPlant8Controller.selectedCmdInfectionSourcePlant8.value =
          singleSurvey.selectedCmdInfectionSourcePlant8;
      singleViewPlant8Controller.selectedCmdLeafSymptomLocationPlant8.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant8;
      singleViewPlant8Controller.selectedCBSDLeafSymptomSeverityPlant8.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant8;
      singleViewPlant8Controller.selectCBSDLeafSymptomLocationPlant8.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant8;
      singleViewPlant8Controller.selectedCBSDStemSymptomSeverityPlant8.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant8;
      singleViewPlant8Controller.selectedCBSDRootSymptomSeverityPlant8.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant8;
      singleViewPlant8Controller.cmdSystemicityNISControllerPlant8.text =
          singleSurvey.cmdSystemicityNISControllerPlant8;
      singleViewPlant8Controller.cmdSystemicityTNSControllerPlant8.text =
          singleSurvey.cmdSystemicityTNSControllerPlant8;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant8Controller.mosaicCMDSymptomsPlant8Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant8Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant8Checked
              : singleSurvey.mosaicCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant8Controller.leafDiscortionCMDSymptomsPlant8Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant8Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant8Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant8Controller.veinClearingCMDSymptomsPlant8Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant8Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant8Checked
              : singleSurvey.veinClearingCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant8Controller.chloroticBlotchCMDSymptomsPlant8Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant8Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant8Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant8Controller.filiformsCMDSymptomsPlant8Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant8Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant8Checked
              : singleSurvey.filiformsCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant8Controller.diebackCMDSymptomsPlant8Checked.value =
          singleSurvey.diebackCMDSymptomsPlant8Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant8Checked
              : singleSurvey.diebackCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant8Controller.cbsdAdditionalNotesPlant8Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant8Controller;
      singleViewPlant8Controller.sbnPlant8Controller.text =
          singleSurvey.sbnPlant8Controller;
      singleViewPlant8Controller.msiPlant8Controller.text =
          singleSurvey.msiPlant8Controller;
      singleViewPlant8Controller.cmdAdditionalNotesPlant8Controller.text =
          singleSurvey.cmdAdditionalNotesPlant8Controller;

      singleGeneralInformationController.selectedImagePlant8Path.value =
          singleSurvey.imagePath8;
      print('✅ Image path loaded: ${singleSurvey.imagePath8}');

      //plant9
      singleViewPlant9Controller.selectedPlant9Cultivar.value =
          singleSurvey.selectedPlant9Cultivar;
      singleViewPlant9Controller.whiteflyCountChoicePlant9.value =
          singleSurvey.whiteflyCountChoicePlant9;
      singleViewPlant9Controller.tnawl1Plant9Controller.text =
          singleSurvey.tnawl1Plant9Controller;
      singleViewPlant9Controller.tnawl2Plant9Controller.text =
          singleSurvey.tnawl2Plant9Controller;
      singleViewPlant9Controller.tnawl3Plant9Controller.text =
          singleSurvey.tnawl3Plant9Controller;
      singleViewPlant9Controller.tnawl4Plant9Controller.text =
          singleSurvey.tnawl4Plant9Controller;
      singleViewPlant9Controller.tnawl5Plant9Controller.text =
          singleSurvey.tnawl5Plant9Controller;
      singleViewPlant9Controller.selectedCmdSymptomSeverityPlant9.value =
          singleSurvey.selectedCmdSymptomSeverityPlant9;
      singleViewPlant9Controller.selectedCmdInfectionSourcePlant9.value =
          singleSurvey.selectedCmdInfectionSourcePlant9;
      singleViewPlant9Controller.selectedCmdLeafSymptomLocationPlant9.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant9;
      singleViewPlant9Controller.selectedCBSDLeafSymptomSeverityPlant9.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant9;
      singleViewPlant9Controller.selectCBSDLeafSymptomLocationPlant9.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant9;
      singleViewPlant9Controller.selectedCBSDStemSymptomSeverityPlant9.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant9;
      singleViewPlant9Controller.selectedCBSDRootSymptomSeverityPlant9.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant9;
      singleViewPlant9Controller.cmdSystemicityNISControllerPlant9.text =
          singleSurvey.cmdSystemicityNISControllerPlant9;
      singleViewPlant9Controller.cmdSystemicityTNSControllerPlant9.text =
          singleSurvey.cmdSystemicityTNSControllerPlant9;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant9Controller.mosaicCMDSymptomsPlant9Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant9Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant9Checked
              : singleSurvey.mosaicCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant9Controller.leafDiscortionCMDSymptomsPlant9Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant9Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant9Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant9Controller.veinClearingCMDSymptomsPlant9Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant9Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant9Checked
              : singleSurvey.veinClearingCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant9Controller.chloroticBlotchCMDSymptomsPlant9Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant9Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant9Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant9Controller.filiformsCMDSymptomsPlant9Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant9Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant9Checked
              : singleSurvey.filiformsCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant9Controller.diebackCMDSymptomsPlant9Checked.value =
          singleSurvey.diebackCMDSymptomsPlant9Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant9Checked
              : singleSurvey.diebackCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant9Controller.cbsdAdditionalNotesPlant9Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant9Controller;
      singleViewPlant9Controller.sbnPlant9Controller.text =
          singleSurvey.sbnPlant9Controller;
      singleViewPlant9Controller.msiPlant9Controller.text =
          singleSurvey.msiPlant9Controller;
      singleViewPlant9Controller.cmdAdditionalNotesPlant9Controller.text =
          singleSurvey.cmdAdditionalNotesPlant9Controller;

      singleGeneralInformationController.selectedImagePlant9Path.value =
          singleSurvey.imagePath9;
      print('✅ Image path loaded: ${singleSurvey.imagePath9}');

      //plant10
      singleViewPlant10Controller.selectedPlant10Cultivar.value =
          singleSurvey.selectedPlant10Cultivar;
      singleViewPlant10Controller.whiteflyCountChoicePlant10.value =
          singleSurvey.whiteflyCountChoicePlant10;
      singleViewPlant10Controller.tnawl1Plant10Controller.text =
          singleSurvey.tnawl1Plant10Controller;
      singleViewPlant10Controller.tnawl2Plant10Controller.text =
          singleSurvey.tnawl2Plant10Controller;
      singleViewPlant10Controller.tnawl3Plant10Controller.text =
          singleSurvey.tnawl3Plant10Controller;
      singleViewPlant10Controller.tnawl4Plant10Controller.text =
          singleSurvey.tnawl4Plant10Controller;
      singleViewPlant10Controller.tnawl5Plant10Controller.text =
          singleSurvey.tnawl5Plant10Controller;
      singleViewPlant10Controller.selectedCmdSymptomSeverityPlant10.value =
          singleSurvey.selectedCmdSymptomSeverityPlant10;
      singleViewPlant10Controller.selectedCmdInfectionSourcePlant10.value =
          singleSurvey.selectedCmdInfectionSourcePlant10;
      singleViewPlant10Controller.selectedCmdLeafSymptomLocationPlant10.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant10;
      singleViewPlant10Controller.selectedCBSDLeafSymptomSeverityPlant10.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant10;
      singleViewPlant10Controller.selectCBSDLeafSymptomLocationPlant10.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant10;
      singleViewPlant10Controller.selectedCBSDStemSymptomSeverityPlant10.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant10;
      singleViewPlant10Controller.selectedCBSDRootSymptomSeverityPlant10.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant10;
      singleViewPlant10Controller.cmdSystemicityNISControllerPlant10.text =
          singleSurvey.cmdSystemicityNISControllerPlant10;
      singleViewPlant10Controller.cmdSystemicityTNSControllerPlant10.text =
          singleSurvey.cmdSystemicityTNSControllerPlant10;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant10Controller.mosaicCMDSymptomsPlant10Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant10Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant10Checked
              : singleSurvey.mosaicCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant10Controller
              .leafDiscortionCMDSymptomsPlant10Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant10Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant10Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant10Controller.veinClearingCMDSymptomsPlant10Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant10Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant10Checked
              : singleSurvey.veinClearingCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant10Controller
              .chloroticBlotchCMDSymptomsPlant10Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant10Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant10Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant10Controller.filiformsCMDSymptomsPlant10Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant10Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant10Checked
              : singleSurvey.filiformsCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant10Controller.diebackCMDSymptomsPlant10Checked.value =
          singleSurvey.diebackCMDSymptomsPlant10Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant10Checked
              : singleSurvey.diebackCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant10Controller.cbsdAdditionalNotesPlant10Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant10Controller;
      singleViewPlant10Controller.sbnPlant10Controller.text =
          singleSurvey.sbnPlant10Controller;
      singleViewPlant10Controller.msiPlant10Controller.text =
          singleSurvey.msiPlant10Controller;
      singleViewPlant10Controller.cmdAdditionalNotesPlant10Controller.text =
          singleSurvey.cmdAdditionalNotesPlant10Controller;

      singleGeneralInformationController.selectedImagePlant10Path.value =
          singleSurvey.imagePath10;
      print('✅ Image path loaded: ${singleSurvey.imagePath10}');

      //plant11
      singleViewPlant11Controller.selectedPlant11Cultivar.value =
          singleSurvey.selectedPlant11Cultivar;
      singleViewPlant11Controller.whiteflyCountChoicePlant11.value =
          singleSurvey.whiteflyCountChoicePlant11;
      singleViewPlant11Controller.tnawl1Plant11Controller.text =
          singleSurvey.tnawl1Plant11Controller;
      singleViewPlant11Controller.tnawl2Plant11Controller.text =
          singleSurvey.tnawl2Plant11Controller;
      singleViewPlant11Controller.tnawl3Plant11Controller.text =
          singleSurvey.tnawl3Plant11Controller;
      singleViewPlant11Controller.tnawl4Plant11Controller.text =
          singleSurvey.tnawl4Plant11Controller;
      singleViewPlant11Controller.tnawl5Plant11Controller.text =
          singleSurvey.tnawl5Plant11Controller;
      singleViewPlant11Controller.selectedCmdSymptomSeverityPlant11.value =
          singleSurvey.selectedCmdSymptomSeverityPlant11;
      singleViewPlant11Controller.selectedCmdInfectionSourcePlant11.value =
          singleSurvey.selectedCmdInfectionSourcePlant11;
      singleViewPlant11Controller.selectedCmdLeafSymptomLocationPlant11.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant11;
      singleViewPlant11Controller.selectedCBSDLeafSymptomSeverityPlant11.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant11;
      singleViewPlant11Controller.selectCBSDLeafSymptomLocationPlant11.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant11;
      singleViewPlant11Controller.selectedCBSDStemSymptomSeverityPlant11.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant11;
      singleViewPlant11Controller.selectedCBSDRootSymptomSeverityPlant11.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant11;
      singleViewPlant11Controller.cmdSystemicityNISControllerPlant11.text =
          singleSurvey.cmdSystemicityNISControllerPlant11;
      singleViewPlant11Controller.cmdSystemicityTNSControllerPlant11.text =
          singleSurvey.cmdSystemicityTNSControllerPlant11;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant11Controller.mosaicCMDSymptomsPlant11Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant11Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant11Checked
              : singleSurvey.mosaicCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant11Controller
              .leafDiscortionCMDSymptomsPlant11Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant11Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant11Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant11Controller.veinClearingCMDSymptomsPlant11Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant11Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant11Checked
              : singleSurvey.veinClearingCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant11Controller
              .chloroticBlotchCMDSymptomsPlant11Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant11Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant11Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant11Controller.filiformsCMDSymptomsPlant11Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant11Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant11Checked
              : singleSurvey.filiformsCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant11Controller.diebackCMDSymptomsPlant11Checked.value =
          singleSurvey.diebackCMDSymptomsPlant11Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant11Checked
              : singleSurvey.diebackCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant11Controller.cbsdAdditionalNotesPlant11Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant11Controller;
      singleViewPlant11Controller.sbnPlant11Controller.text =
          singleSurvey.sbnPlant11Controller;
      singleViewPlant11Controller.msiPlant11Controller.text =
          singleSurvey.msiPlant11Controller;
      singleViewPlant11Controller.cmdAdditionalNotesPlant11Controller.text =
          singleSurvey.cmdAdditionalNotesPlant11Controller;
      singleGeneralInformationController.selectedImagePlant11Path.value =
          singleSurvey.imagePath11;
      //      if (singleSurvey.imagePath11 != null && singleSurvey.imagePath11.isNotEmpty) {
      //       singleGeneralInformationController.selectedImagePlant11Path.value = singleSurvey.imagePath11;
      //       print("✅ Chemin mis à jour : ${singleSurvey.imagePath11}");
      // } else {
      //       singleGeneralInformationController.selectedImagePlant11Path.value = '';
      //        print("⚠️ imagePath11 est vide ou null.");
      // }

      //plant12
      singleViewPlant12Controller.selectedPlant12Cultivar.value =
          singleSurvey.selectedPlant12Cultivar;
      singleViewPlant12Controller.whiteflyCountChoicePlant12.value =
          singleSurvey.whiteflyCountChoicePlant12;
      singleViewPlant12Controller.tnawl1Plant12Controller.text =
          singleSurvey.tnawl1Plant12Controller;
      singleViewPlant12Controller.tnawl2Plant12Controller.text =
          singleSurvey.tnawl2Plant12Controller;
      singleViewPlant12Controller.tnawl3Plant12Controller.text =
          singleSurvey.tnawl3Plant12Controller;
      singleViewPlant12Controller.tnawl4Plant12Controller.text =
          singleSurvey.tnawl4Plant12Controller;
      singleViewPlant12Controller.tnawl5Plant12Controller.text =
          singleSurvey.tnawl5Plant12Controller;
      singleViewPlant12Controller.selectedCmdSymptomSeverityPlant12.value =
          singleSurvey.selectedCmdSymptomSeverityPlant12;
      singleViewPlant12Controller.selectedCmdInfectionSourcePlant12.value =
          singleSurvey.selectedCmdInfectionSourcePlant12;
      singleViewPlant12Controller.selectedCmdLeafSymptomLocationPlant12.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant12;
      singleViewPlant12Controller.selectedCBSDLeafSymptomSeverityPlant12.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant12;
      singleViewPlant12Controller.selectCBSDLeafSymptomLocationPlant12.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant12;
      singleViewPlant12Controller.selectedCBSDStemSymptomSeverityPlant12.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant12;
      singleViewPlant12Controller.selectedCBSDRootSymptomSeverityPlant12.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant12;
      singleViewPlant12Controller.cmdSystemicityNISControllerPlant12.text =
          singleSurvey.cmdSystemicityNISControllerPlant12;
      singleViewPlant12Controller.cmdSystemicityTNSControllerPlant12.text =
          singleSurvey.cmdSystemicityTNSControllerPlant12;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant12Controller.mosaicCMDSymptomsPlant12Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant12Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant12Checked
              : singleSurvey.mosaicCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant12Controller
              .leafDiscortionCMDSymptomsPlant12Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant12Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant12Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant12Controller.veinClearingCMDSymptomsPlant12Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant12Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant12Checked
              : singleSurvey.veinClearingCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant12Controller
              .chloroticBlotchCMDSymptomsPlant12Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant12Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant12Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant12Controller.filiformsCMDSymptomsPlant12Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant12Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant12Checked
              : singleSurvey.filiformsCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant12Controller.diebackCMDSymptomsPlant12Checked.value =
          singleSurvey.diebackCMDSymptomsPlant12Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant12Checked
              : singleSurvey.diebackCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant12Controller.cbsdAdditionalNotesPlant12Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant12Controller;
      singleViewPlant12Controller.sbnPlant12Controller.text =
          singleSurvey.sbnPlant12Controller;
      singleViewPlant12Controller.msiPlant12Controller.text =
          singleSurvey.msiPlant12Controller;
      singleViewPlant12Controller.cmdAdditionalNotesPlant12Controller.text =
          singleSurvey.cmdAdditionalNotesPlant12Controller;
      singleGeneralInformationController.selectedImagePlant12Path.value =
          singleSurvey.imagePath12;
      print('✅ Image path loaded: ${singleSurvey.imagePath12}');

      //plant13
      singleViewPlant13Controller.selectedPlant13Cultivar.value =
          singleSurvey.selectedPlant13Cultivar;
      singleViewPlant13Controller.whiteflyCountChoicePlant13.value =
          singleSurvey.whiteflyCountChoicePlant13;
      singleViewPlant13Controller.tnawl1Plant13Controller.text =
          singleSurvey.tnawl1Plant13Controller;
      singleViewPlant13Controller.tnawl2Plant13Controller.text =
          singleSurvey.tnawl2Plant13Controller;
      singleViewPlant13Controller.tnawl3Plant13Controller.text =
          singleSurvey.tnawl3Plant13Controller;
      singleViewPlant13Controller.tnawl4Plant13Controller.text =
          singleSurvey.tnawl4Plant13Controller;
      singleViewPlant13Controller.tnawl5Plant13Controller.text =
          singleSurvey.tnawl5Plant13Controller;
      singleViewPlant13Controller.selectedCmdSymptomSeverityPlant13.value =
          singleSurvey.selectedCmdSymptomSeverityPlant13;
      singleViewPlant13Controller.selectedCmdInfectionSourcePlant13.value =
          singleSurvey.selectedCmdInfectionSourcePlant13;
      singleViewPlant13Controller.selectedCmdLeafSymptomLocationPlant13.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant13;
      singleViewPlant13Controller.selectedCBSDLeafSymptomSeverityPlant13.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant13;
      singleViewPlant13Controller.selectCBSDLeafSymptomLocationPlant13.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant13;
      singleViewPlant13Controller.selectedCBSDStemSymptomSeverityPlant13.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant13;
      singleViewPlant13Controller.selectedCBSDRootSymptomSeverityPlant13.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant13;
      singleViewPlant13Controller.cmdSystemicityNISControllerPlant13.text =
          singleSurvey.cmdSystemicityNISControllerPlant13;
      singleViewPlant13Controller.cmdSystemicityTNSControllerPlant13.text =
          singleSurvey.cmdSystemicityTNSControllerPlant13;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant13Controller.mosaicCMDSymptomsPlant13Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant13Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant13Checked
              : singleSurvey.mosaicCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant13Controller
              .leafDiscortionCMDSymptomsPlant13Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant13Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant13Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant13Controller.veinClearingCMDSymptomsPlant13Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant13Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant13Checked
              : singleSurvey.veinClearingCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant13Controller
              .chloroticBlotchCMDSymptomsPlant13Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant13Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant13Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant13Controller.filiformsCMDSymptomsPlant13Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant13Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant13Checked
              : singleSurvey.filiformsCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant13Controller.diebackCMDSymptomsPlant13Checked.value =
          singleSurvey.diebackCMDSymptomsPlant13Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant13Checked
              : singleSurvey.diebackCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant13Controller.cbsdAdditionalNotesPlant13Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant13Controller;
      singleViewPlant13Controller.sbnPlant13Controller.text =
          singleSurvey.sbnPlant13Controller;
      singleViewPlant13Controller.msiPlant13Controller.text =
          singleSurvey.msiPlant13Controller;
      singleViewPlant13Controller.cmdAdditionalNotesPlant13Controller.text =
          singleSurvey.cmdAdditionalNotesPlant13Controller;
      singleGeneralInformationController.selectedImagePlant13Path.value =
          singleSurvey.imagePath13;
      print('✅ Image path loaded: ${singleSurvey.imagePath13}');

      //plant14
      singleViewPlant14Controller.selectedPlant14Cultivar.value =
          singleSurvey.selectedPlant14Cultivar;
      singleViewPlant14Controller.whiteflyCountChoicePlant14.value =
          singleSurvey.whiteflyCountChoicePlant14;
      singleViewPlant14Controller.tnawl1Plant14Controller.text =
          singleSurvey.tnawl1Plant14Controller;
      singleViewPlant14Controller.tnawl2Plant14Controller.text =
          singleSurvey.tnawl2Plant14Controller;
      singleViewPlant14Controller.tnawl3Plant14Controller.text =
          singleSurvey.tnawl3Plant14Controller;
      singleViewPlant14Controller.tnawl4Plant14Controller.text =
          singleSurvey.tnawl4Plant14Controller;
      singleViewPlant14Controller.tnawl5Plant14Controller.text =
          singleSurvey.tnawl5Plant14Controller;
      singleViewPlant14Controller.selectedCmdSymptomSeverityPlant14.value =
          singleSurvey.selectedCmdSymptomSeverityPlant14;
      singleViewPlant14Controller.selectedCmdInfectionSourcePlant14.value =
          singleSurvey.selectedCmdInfectionSourcePlant14;
      singleViewPlant14Controller.selectedCmdLeafSymptomLocationPlant14.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant14;
      singleViewPlant14Controller.selectedCBSDLeafSymptomSeverityPlant14.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant14;
      singleViewPlant14Controller.selectCBSDLeafSymptomLocationPlant14.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant14;
      singleViewPlant14Controller.selectedCBSDStemSymptomSeverityPlant14.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant14;
      singleViewPlant14Controller.selectedCBSDRootSymptomSeverityPlant14.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant14;
      singleViewPlant14Controller.cmdSystemicityNISControllerPlant14.text =
          singleSurvey.cmdSystemicityNISControllerPlant14;
      singleViewPlant14Controller.cmdSystemicityTNSControllerPlant14.text =
          singleSurvey.cmdSystemicityTNSControllerPlant14;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant14Controller.mosaicCMDSymptomsPlant14Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant14Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant14Checked
              : singleSurvey.mosaicCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant14Controller
              .leafDiscortionCMDSymptomsPlant14Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant14Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant14Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant14Controller.veinClearingCMDSymptomsPlant14Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant14Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant14Checked
              : singleSurvey.veinClearingCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant14Controller
              .chloroticBlotchCMDSymptomsPlant14Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant14Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant14Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant14Controller.filiformsCMDSymptomsPlant14Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant14Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant14Checked
              : singleSurvey.filiformsCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant14Controller.diebackCMDSymptomsPlant14Checked.value =
          singleSurvey.diebackCMDSymptomsPlant14Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant14Checked
              : singleSurvey.diebackCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant14Controller.cbsdAdditionalNotesPlant14Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant14Controller;
      singleViewPlant14Controller.sbnPlant14Controller.text =
          singleSurvey.sbnPlant14Controller;
      singleViewPlant14Controller.msiPlant14Controller.text =
          singleSurvey.msiPlant14Controller;
      singleViewPlant14Controller.cmdAdditionalNotesPlant14Controller.text =
          singleSurvey.cmdAdditionalNotesPlant14Controller;
      singleGeneralInformationController.selectedImagePlant14Path.value =
          singleSurvey.imagePath14;
      print('✅ Image path loaded: ${singleSurvey.imagePath14}');

      //plant15
      singleViewPlant15Controller.selectedPlant15Cultivar.value =
          singleSurvey.selectedPlant15Cultivar;
      singleViewPlant15Controller.whiteflyCountChoicePlant15.value =
          singleSurvey.whiteflyCountChoicePlant15;
      singleViewPlant15Controller.tnawl1Plant15Controller.text =
          singleSurvey.tnawl1Plant15Controller;
      singleViewPlant15Controller.tnawl2Plant15Controller.text =
          singleSurvey.tnawl2Plant15Controller;
      singleViewPlant15Controller.tnawl3Plant15Controller.text =
          singleSurvey.tnawl3Plant15Controller;
      singleViewPlant15Controller.tnawl4Plant15Controller.text =
          singleSurvey.tnawl4Plant15Controller;
      singleViewPlant15Controller.tnawl5Plant15Controller.text =
          singleSurvey.tnawl5Plant15Controller;
      singleViewPlant15Controller.selectedCmdSymptomSeverityPlant15.value =
          singleSurvey.selectedCmdSymptomSeverityPlant15;
      singleViewPlant15Controller.selectedCmdInfectionSourcePlant15.value =
          singleSurvey.selectedCmdInfectionSourcePlant15;
      singleViewPlant15Controller.selectedCmdLeafSymptomLocationPlant15.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant15;
      singleViewPlant15Controller.selectedCBSDLeafSymptomSeverityPlant15.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant15;
      singleViewPlant15Controller.selectCBSDLeafSymptomLocationPlant15.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant15;
      singleViewPlant15Controller.selectedCBSDStemSymptomSeverityPlant15.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant15;
      singleViewPlant15Controller.selectedCBSDRootSymptomSeverityPlant15.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant15;
      singleViewPlant15Controller.cmdSystemicityNISControllerPlant15.text =
          singleSurvey.cmdSystemicityNISControllerPlant15;
      singleViewPlant15Controller.cmdSystemicityTNSControllerPlant15.text =
          singleSurvey.cmdSystemicityTNSControllerPlant15;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant15Controller.mosaicCMDSymptomsPlant15Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant15Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant15Checked
              : singleSurvey.mosaicCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant15Controller
              .leafDiscortionCMDSymptomsPlant15Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant15Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant15Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant15Controller.veinClearingCMDSymptomsPlant15Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant15Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant15Checked
              : singleSurvey.veinClearingCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant15Controller
              .chloroticBlotchCMDSymptomsPlant15Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant15Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant15Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant15Controller.filiformsCMDSymptomsPlant15Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant15Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant15Checked
              : singleSurvey.filiformsCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant15Controller.diebackCMDSymptomsPlant15Checked.value =
          singleSurvey.diebackCMDSymptomsPlant15Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant15Checked
              : singleSurvey.diebackCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant15Controller.cbsdAdditionalNotesPlant15Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant15Controller;
      singleViewPlant15Controller.sbnPlant15Controller.text =
          singleSurvey.sbnPlant15Controller;
      singleViewPlant15Controller.msiPlant15Controller.text =
          singleSurvey.msiPlant15Controller;
      singleViewPlant15Controller.cmdAdditionalNotesPlant15Controller.text =
          singleSurvey.cmdAdditionalNotesPlant15Controller;
      singleGeneralInformationController.selectedImagePlant15Path.value =
          singleSurvey.imagePath15;
      print('✅ Image path loaded: ${singleSurvey.imagePath15}');

      //plant16
      singleViewPlant16Controller.selectedPlant16Cultivar.value =
          singleSurvey.selectedPlant16Cultivar;
      singleViewPlant16Controller.whiteflyCountChoicePlant16.value =
          singleSurvey.whiteflyCountChoicePlant16;
      singleViewPlant16Controller.tnawl1Plant16Controller.text =
          singleSurvey.tnawl1Plant16Controller;
      singleViewPlant16Controller.tnawl2Plant16Controller.text =
          singleSurvey.tnawl2Plant16Controller;
      singleViewPlant16Controller.tnawl3Plant16Controller.text =
          singleSurvey.tnawl3Plant16Controller;
      singleViewPlant16Controller.tnawl4Plant16Controller.text =
          singleSurvey.tnawl4Plant16Controller;
      singleViewPlant16Controller.tnawl5Plant16Controller.text =
          singleSurvey.tnawl5Plant16Controller;
      singleViewPlant16Controller.selectedCmdSymptomSeverityPlant16.value =
          singleSurvey.selectedCmdSymptomSeverityPlant16;
      singleViewPlant16Controller.selectedCmdInfectionSourcePlant16.value =
          singleSurvey.selectedCmdInfectionSourcePlant16;
      singleViewPlant16Controller.selectedCmdLeafSymptomLocationPlant16.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant16;
      singleViewPlant16Controller.selectedCBSDLeafSymptomSeverityPlant16.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant16;
      singleViewPlant16Controller.selectCBSDLeafSymptomLocationPlant16.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant16;
      singleViewPlant16Controller.selectedCBSDStemSymptomSeverityPlant16.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant16;
      singleViewPlant16Controller.selectedCBSDRootSymptomSeverityPlant16.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant16;
      singleViewPlant16Controller.cmdSystemicityNISControllerPlant16.text =
          singleSurvey.cmdSystemicityNISControllerPlant16;
      singleViewPlant16Controller.cmdSystemicityTNSControllerPlant16.text =
          singleSurvey.cmdSystemicityTNSControllerPlant16;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant16Controller.mosaicCMDSymptomsPlant16Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant16Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant16Checked
              : singleSurvey.mosaicCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant16Controller
              .leafDiscortionCMDSymptomsPlant16Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant16Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant16Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant16Controller.veinClearingCMDSymptomsPlant16Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant16Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant16Checked
              : singleSurvey.veinClearingCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant16Controller
              .chloroticBlotchCMDSymptomsPlant16Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant16Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant16Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant16Controller.filiformsCMDSymptomsPlant16Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant16Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant16Checked
              : singleSurvey.filiformsCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant16Controller.diebackCMDSymptomsPlant16Checked.value =
          singleSurvey.diebackCMDSymptomsPlant16Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant16Checked
              : singleSurvey.diebackCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant16Controller.cbsdAdditionalNotesPlant16Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant16Controller;
      singleViewPlant16Controller.sbnPlant16Controller.text =
          singleSurvey.sbnPlant16Controller;
      singleViewPlant16Controller.msiPlant16Controller.text =
          singleSurvey.msiPlant16Controller;
      singleViewPlant16Controller.cmdAdditionalNotesPlant16Controller.text =
          singleSurvey.cmdAdditionalNotesPlant16Controller;
      singleGeneralInformationController.selectedImagePlant16Path.value =
          singleSurvey.imagePath16;
      print('✅ Image path loaded: ${singleSurvey.imagePath16}');

      //plant17
      singleViewPlant17Controller.selectedPlant17Cultivar.value =
          singleSurvey.selectedPlant17Cultivar;
      singleViewPlant17Controller.whiteflyCountChoicePlant17.value =
          singleSurvey.whiteflyCountChoicePlant17;
      singleViewPlant17Controller.tnawl1Plant17Controller.text =
          singleSurvey.tnawl1Plant17Controller;
      singleViewPlant17Controller.tnawl2Plant17Controller.text =
          singleSurvey.tnawl2Plant17Controller;
      singleViewPlant17Controller.tnawl3Plant17Controller.text =
          singleSurvey.tnawl3Plant17Controller;
      singleViewPlant17Controller.tnawl4Plant17Controller.text =
          singleSurvey.tnawl4Plant17Controller;
      singleViewPlant17Controller.tnawl5Plant17Controller.text =
          singleSurvey.tnawl5Plant17Controller;
      singleViewPlant17Controller.selectedCmdSymptomSeverityPlant17.value =
          singleSurvey.selectedCmdSymptomSeverityPlant17;
      singleViewPlant17Controller.selectedCmdInfectionSourcePlant17.value =
          singleSurvey.selectedCmdInfectionSourcePlant17;
      singleViewPlant17Controller.selectedCmdLeafSymptomLocationPlant17.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant17;
      singleViewPlant17Controller.selectedCBSDLeafSymptomSeverityPlant17.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant17;
      singleViewPlant17Controller.selectCBSDLeafSymptomLocationPlant17.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant17;
      singleViewPlant17Controller.selectedCBSDStemSymptomSeverityPlant17.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant17;
      singleViewPlant17Controller.selectedCBSDRootSymptomSeverityPlant17.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant17;
      singleViewPlant17Controller.cmdSystemicityNISControllerPlant17.text =
          singleSurvey.cmdSystemicityNISControllerPlant17;
      singleViewPlant17Controller.cmdSystemicityTNSControllerPlant17.text =
          singleSurvey.cmdSystemicityTNSControllerPlant17;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant17Controller.mosaicCMDSymptomsPlant17Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant17Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant17Checked
              : singleSurvey.mosaicCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant17Controller
              .leafDiscortionCMDSymptomsPlant17Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant17Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant17Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant17Controller.veinClearingCMDSymptomsPlant17Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant17Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant17Checked
              : singleSurvey.veinClearingCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant17Controller
              .chloroticBlotchCMDSymptomsPlant17Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant17Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant17Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant17Controller.filiformsCMDSymptomsPlant17Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant17Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant17Checked
              : singleSurvey.filiformsCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant17Controller.diebackCMDSymptomsPlant17Checked.value =
          singleSurvey.diebackCMDSymptomsPlant17Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant17Checked
              : singleSurvey.diebackCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant17Controller.cbsdAdditionalNotesPlant17Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant17Controller;
      singleViewPlant17Controller.sbnPlant17Controller.text =
          singleSurvey.sbnPlant17Controller;
      singleViewPlant17Controller.msiPlant17Controller.text =
          singleSurvey.msiPlant17Controller;
      singleViewPlant17Controller.cmdAdditionalNotesPlant17Controller.text =
          singleSurvey.cmdAdditionalNotesPlant17Controller;
      singleGeneralInformationController.selectedImagePlant17Path.value =
          singleSurvey.imagePath17;
      print('✅ Image path loaded: ${singleSurvey.imagePath17}');

      //plant18
      singleViewPlant18Controller.selectedPlant18Cultivar.value =
          singleSurvey.selectedPlant18Cultivar;
      singleViewPlant18Controller.whiteflyCountChoicePlant18.value =
          singleSurvey.whiteflyCountChoicePlant18;
      singleViewPlant18Controller.tnawl1Plant18Controller.text =
          singleSurvey.tnawl1Plant18Controller;
      singleViewPlant18Controller.tnawl2Plant18Controller.text =
          singleSurvey.tnawl2Plant18Controller;
      singleViewPlant18Controller.tnawl3Plant18Controller.text =
          singleSurvey.tnawl3Plant18Controller;
      singleViewPlant18Controller.tnawl4Plant18Controller.text =
          singleSurvey.tnawl4Plant18Controller;
      singleViewPlant18Controller.tnawl5Plant18Controller.text =
          singleSurvey.tnawl5Plant18Controller;
      singleViewPlant18Controller.selectedCmdSymptomSeverityPlant18.value =
          singleSurvey.selectedCmdSymptomSeverityPlant18;
      singleViewPlant18Controller.selectedCmdInfectionSourcePlant18.value =
          singleSurvey.selectedCmdInfectionSourcePlant18;
      singleViewPlant18Controller.selectedCmdLeafSymptomLocationPlant18.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant18;
      singleViewPlant18Controller.selectedCBSDLeafSymptomSeverityPlant18.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant18 ?? '';
      singleViewPlant18Controller.selectCBSDLeafSymptomLocationPlant18.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant18 ?? '';
      singleViewPlant18Controller.selectedCBSDStemSymptomSeverityPlant18.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant18 ?? '';
      singleViewPlant18Controller.selectedCBSDRootSymptomSeverityPlant18.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant18 ?? '';
      singleViewPlant18Controller.cmdSystemicityNISControllerPlant18.text =
          singleSurvey.cmdSystemicityNISControllerPlant18 ?? '';
      singleViewPlant18Controller.cmdSystemicityTNSControllerPlant18.text =
          singleSurvey.cmdSystemicityTNSControllerPlant18 ?? '';

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant18Controller.mosaicCMDSymptomsPlant18Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant18Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant18Checked
              : singleSurvey.mosaicCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant18Controller
              .leafDiscortionCMDSymptomsPlant18Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant18Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant18Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant18Controller.veinClearingCMDSymptomsPlant18Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant18Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant18Checked
              : singleSurvey.veinClearingCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant18Controller
              .chloroticBlotchCMDSymptomsPlant18Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant18Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant18Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant18Controller.filiformsCMDSymptomsPlant18Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant18Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant18Checked
              : singleSurvey.filiformsCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant18Controller.diebackCMDSymptomsPlant18Checked.value =
          singleSurvey.diebackCMDSymptomsPlant18Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant18Checked
              : singleSurvey.diebackCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant18Controller.cbsdAdditionalNotesPlant18Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant18Controller ?? '';
      singleViewPlant18Controller.sbnPlant18Controller.text =
          singleSurvey.sbnPlant18Controller ?? '';
      singleViewPlant18Controller.msiPlant18Controller.text =
          singleSurvey.msiPlant18Controller ?? '';
      singleViewPlant18Controller.cmdAdditionalNotesPlant18Controller.text =
          singleSurvey.cmdAdditionalNotesPlant18Controller;
      singleGeneralInformationController.selectedImagePlant18Path.value =
          singleSurvey.imagePath18;
      print('✅ Image path loaded: ${singleSurvey.imagePath18}');

      //plant19
      singleViewPlant19Controller.selectedPlant19Cultivar.value =
          singleSurvey.selectedPlant19Cultivar;
      singleViewPlant19Controller.whiteflyCountChoicePlant19.value =
          singleSurvey.whiteflyCountChoicePlant19;
      singleViewPlant19Controller.tnawl1Plant19Controller.text =
          singleSurvey.tnawl1Plant19Controller;
      singleViewPlant19Controller.tnawl2Plant19Controller.text =
          singleSurvey.tnawl2Plant19Controller;
      singleViewPlant19Controller.tnawl3Plant19Controller.text =
          singleSurvey.tnawl3Plant19Controller;
      singleViewPlant19Controller.tnawl4Plant19Controller.text =
          singleSurvey.tnawl4Plant19Controller;
      singleViewPlant19Controller.tnawl5Plant19Controller.text =
          singleSurvey.tnawl5Plant19Controller;
      singleViewPlant19Controller.selectedCmdSymptomSeverityPlant19.value =
          singleSurvey.selectedCmdSymptomSeverityPlant19;
      singleViewPlant19Controller.selectedCmdInfectionSourcePlant19.value =
          singleSurvey.selectedCmdInfectionSourcePlant19;
      singleViewPlant19Controller.selectedCmdLeafSymptomLocationPlant19.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant19 ?? '';
      singleViewPlant19Controller.selectedCBSDLeafSymptomSeverityPlant19.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant19 ?? '';
      singleViewPlant19Controller.selectCBSDLeafSymptomLocationPlant19.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant19 ?? 0;
      singleViewPlant19Controller.selectedCBSDStemSymptomSeverityPlant19.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant19 ?? 0;
      singleViewPlant19Controller.selectedCBSDRootSymptomSeverityPlant19.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant19 ?? '';
      singleViewPlant19Controller.cmdSystemicityNISControllerPlant19.text =
          singleSurvey.cmdSystemicityNISControllerPlant19 ?? '';
      singleViewPlant19Controller.cmdSystemicityTNSControllerPlant19.text =
          singleSurvey.cmdSystemicityTNSControllerPlant19 ?? '';

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant19Controller.mosaicCMDSymptomsPlant19Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant19Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant19Checked
              : singleSurvey.mosaicCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant19Controller
              .leafDiscortionCMDSymptomsPlant19Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant19Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant19Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant19Controller.veinClearingCMDSymptomsPlant19Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant19Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant19Checked
              : singleSurvey.veinClearingCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant19Controller
              .chloroticBlotchCMDSymptomsPlant19Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant19Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant19Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant19Controller.filiformsCMDSymptomsPlant19Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant19Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant19Checked
              : singleSurvey.filiformsCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant19Controller.diebackCMDSymptomsPlant19Checked.value =
          singleSurvey.diebackCMDSymptomsPlant19Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant19Checked
              : singleSurvey.diebackCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant19Controller.cbsdAdditionalNotesPlant19Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant19Controller ?? '';
      singleViewPlant19Controller.sbnPlant19Controller.text =
          singleSurvey.sbnPlant19Controller ?? '';
      singleViewPlant19Controller.msiPlant19Controller.text =
          singleSurvey.msiPlant19Controller ?? '';
      singleViewPlant19Controller.cmdAdditionalNotesPlant19Controller.text =
          singleSurvey.cmdAdditionalNotesPlant19Controller;
      singleGeneralInformationController.selectedImagePlant19Path.value =
          singleSurvey.imagePath19;

      //plant20
      singleViewPlant20Controller.selectedPlant20Cultivar.value =
          singleSurvey.selectedPlant20Cultivar;
      singleViewPlant20Controller.whiteflyCountChoicePlant20.value =
          singleSurvey.whiteflyCountChoicePlant20;
      singleViewPlant20Controller.tnawl1Plant20Controller.text =
          singleSurvey.tnawl1Plant20Controller;
      singleViewPlant20Controller.tnawl2Plant20Controller.text =
          singleSurvey.tnawl2Plant20Controller;
      singleViewPlant20Controller.tnawl3Plant20Controller.text =
          singleSurvey.tnawl3Plant20Controller;
      singleViewPlant20Controller.tnawl4Plant20Controller.text =
          singleSurvey.tnawl4Plant20Controller;
      singleViewPlant20Controller.tnawl5Plant20Controller.text =
          singleSurvey.tnawl5Plant20Controller;
      singleViewPlant20Controller.selectedCmdSymptomSeverityPlant20.value =
          singleSurvey.selectedCmdSymptomSeverityPlant20;
      singleViewPlant20Controller.selectedCmdInfectionSourcePlant20.value =
          singleSurvey.selectedCmdInfectionSourcePlant20;
      singleViewPlant20Controller.selectedCmdLeafSymptomLocationPlant20.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant20;
      singleViewPlant20Controller.selectedCBSDLeafSymptomSeverityPlant20.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant20;
      singleViewPlant20Controller.selectCBSDLeafSymptomLocationPlant20.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant20;
      singleViewPlant20Controller.selectedCBSDStemSymptomSeverityPlant20.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant20;
      singleViewPlant20Controller.selectedCBSDRootSymptomSeverityPlant20.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant20;
      singleViewPlant20Controller.cmdSystemicityNISControllerPlant20.text =
          singleSurvey.cmdSystemicityNISControllerPlant20;
      singleViewPlant20Controller.cmdSystemicityTNSControllerPlant20.text =
          singleSurvey.cmdSystemicityTNSControllerPlant20;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant20Controller.mosaicCMDSymptomsPlant20Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant20Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant20Checked
              : singleSurvey.mosaicCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant20Controller
              .leafDiscortionCMDSymptomsPlant20Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant20Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant20Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant20Controller.veinClearingCMDSymptomsPlant20Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant20Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant20Checked
              : singleSurvey.veinClearingCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant20Controller
              .chloroticBlotchCMDSymptomsPlant20Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant20Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant20Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant20Controller.filiformsCMDSymptomsPlant20Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant20Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant20Checked
              : singleSurvey.filiformsCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant20Controller.diebackCMDSymptomsPlant20Checked.value =
          singleSurvey.diebackCMDSymptomsPlant20Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant20Checked
              : singleSurvey.diebackCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant20Controller.cbsdAdditionalNotesPlant20Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant20Controller;
      singleViewPlant20Controller.sbnPlant20Controller.text =
          singleSurvey.sbnPlant20Controller;
      singleViewPlant20Controller.msiPlant20Controller.text =
          singleSurvey.msiPlant20Controller;
      singleViewPlant20Controller.cmdAdditionalNotesPlant20Controller.text =
          singleSurvey.cmdAdditionalNotesPlant20Controller;
      singleGeneralInformationController.selectedImagePlant20Path.value =
          singleSurvey.imagePath20;
      print('✅ Image path loaded: ${singleSurvey.imagePath20}');

      //plant21
      singleViewPlant21Controller.selectedPlant21Cultivar.value =
          singleSurvey.selectedPlant21Cultivar;
      singleViewPlant21Controller.whiteflyCountChoicePlant21.value =
          singleSurvey.whiteflyCountChoicePlant21;
      singleViewPlant21Controller.tnawl1Plant21Controller.text =
          singleSurvey.tnawl1Plant21Controller;
      singleViewPlant21Controller.tnawl2Plant21Controller.text =
          singleSurvey.tnawl2Plant21Controller;
      singleViewPlant21Controller.tnawl3Plant21Controller.text =
          singleSurvey.tnawl3Plant21Controller;
      singleViewPlant21Controller.tnawl4Plant21Controller.text =
          singleSurvey.tnawl4Plant21Controller;
      singleViewPlant21Controller.tnawl5Plant21Controller.text =
          singleSurvey.tnawl5Plant21Controller;
      singleViewPlant21Controller.selectedCmdSymptomSeverityPlant21.value =
          singleSurvey.selectedCmdSymptomSeverityPlant21;
      singleViewPlant21Controller.selectedCmdInfectionSourcePlant21.value =
          singleSurvey.selectedCmdInfectionSourcePlant21;
      singleViewPlant21Controller.selectedCmdLeafSymptomLocationPlant21.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant21;
      singleViewPlant21Controller.selectedCBSDLeafSymptomSeverityPlant21.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant21;
      singleViewPlant21Controller.selectCBSDLeafSymptomLocationPlant21.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant21;
      singleViewPlant21Controller.selectedCBSDStemSymptomSeverityPlant21.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant21;
      singleViewPlant21Controller.selectedCBSDRootSymptomSeverityPlant21.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant21;
      singleViewPlant21Controller.cmdSystemicityNISControllerPlant21.text =
          singleSurvey.cmdSystemicityNISControllerPlant21;
      singleViewPlant21Controller.cmdSystemicityTNSControllerPlant21.text =
          singleSurvey.cmdSystemicityTNSControllerPlant21;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant21Controller.mosaicCMDSymptomsPlant21Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant21Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant21Checked
              : singleSurvey.mosaicCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant21Controller
              .leafDiscortionCMDSymptomsPlant21Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant21Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant21Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant21Controller.veinClearingCMDSymptomsPlant21Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant21Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant21Checked
              : singleSurvey.veinClearingCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant21Controller
              .chloroticBlotchCMDSymptomsPlant21Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant21Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant21Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant21Controller.filiformsCMDSymptomsPlant21Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant21Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant21Checked
              : singleSurvey.filiformsCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant21Controller.diebackCMDSymptomsPlant21Checked.value =
          singleSurvey.diebackCMDSymptomsPlant21Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant21Checked
              : singleSurvey.diebackCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant21Controller.cbsdAdditionalNotesPlant21Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant21Controller;
      singleViewPlant21Controller.sbnPlant21Controller.text =
          singleSurvey.sbnPlant21Controller;
      singleViewPlant21Controller.msiPlant21Controller.text =
          singleSurvey.msiPlant21Controller;
      singleViewPlant21Controller.cmdAdditionalNotesPlant21Controller.text =
          singleSurvey.cmdAdditionalNotesPlant21Controller;
      singleGeneralInformationController.selectedImagePlant21Path.value =
          singleSurvey.imagePath21;
      print('✅ Image path loaded: ${singleSurvey.imagePath21}');

      //plan22
      singleViewPlant22Controller.selectedPlant22Cultivar.value =
          singleSurvey.selectedPlant22Cultivar;
      singleViewPlant22Controller.whiteflyCountChoicePlant22.value =
          singleSurvey.whiteflyCountChoicePlant22;
      singleViewPlant22Controller.tnawl1Plant22Controller.text =
          singleSurvey.tnawl1Plant22Controller;
      singleViewPlant22Controller.tnawl2Plant22Controller.text =
          singleSurvey.tnawl2Plant22Controller;
      singleViewPlant22Controller.tnawl3Plant22Controller.text =
          singleSurvey.tnawl3Plant22Controller;
      singleViewPlant22Controller.tnawl4Plant22Controller.text =
          singleSurvey.tnawl4Plant22Controller;
      singleViewPlant22Controller.tnawl5Plant22Controller.text =
          singleSurvey.tnawl5Plant22Controller;
      singleViewPlant22Controller.selectedCmdSymptomSeverityPlant22.value =
          singleSurvey.selectedCmdSymptomSeverityPlant22;
      singleViewPlant22Controller.selectedCmdInfectionSourcePlant22.value =
          singleSurvey.selectedCmdInfectionSourcePlant22;
      singleViewPlant22Controller.selectedCmdLeafSymptomLocationPlant22.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant22;
      singleViewPlant22Controller.selectedCBSDLeafSymptomSeverityPlant22.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant22;
      singleViewPlant22Controller.selectCBSDLeafSymptomLocationPlant22.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant22;
      singleViewPlant22Controller.selectedCBSDStemSymptomSeverityPlant22.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant22;
      singleViewPlant22Controller.selectedCBSDRootSymptomSeverityPlant22.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant22;
      singleViewPlant22Controller.cmdSystemicityNISControllerPlant22.text =
          singleSurvey.cmdSystemicityNISControllerPlant22;
      singleViewPlant22Controller.cmdSystemicityTNSControllerPlant22.text =
          singleSurvey.cmdSystemicityTNSControllerPlant22;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant22Controller.mosaicCMDSymptomsPlant22Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant22Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant22Checked
              : singleSurvey.mosaicCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant22Controller
              .leafDiscortionCMDSymptomsPlant22Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant22Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant22Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant22Controller.veinClearingCMDSymptomsPlant22Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant22Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant22Checked
              : singleSurvey.veinClearingCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant22Controller
              .chloroticBlotchCMDSymptomsPlant22Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant22Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant22Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant22Controller.filiformsCMDSymptomsPlant22Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant22Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant22Checked
              : singleSurvey.filiformsCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant22Controller.diebackCMDSymptomsPlant22Checked.value =
          singleSurvey.diebackCMDSymptomsPlant22Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant22Checked
              : singleSurvey.diebackCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant22Controller.cbsdAdditionalNotesPlant22Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant22Controller;
      singleViewPlant22Controller.sbnPlant22Controller.text =
          singleSurvey.sbnPlant22Controller;
      singleViewPlant22Controller.msiPlant22Controller.text =
          singleSurvey.msiPlant22Controller;
      singleViewPlant22Controller.cmdAdditionalNotesPlant22Controller.text =
          singleSurvey.cmdAdditionalNotesPlant22Controller;
      singleGeneralInformationController.selectedImagePlant22Path.value =
          singleSurvey.imagePath22;
      print('✅ Image path loaded: ${singleSurvey.imagePath22}');

      //plant23
      singleViewPlant23Controller.selectedPlant23Cultivar.value =
          singleSurvey.selectedPlant23Cultivar;
      singleViewPlant23Controller.whiteflyCountChoicePlant23.value =
          singleSurvey.whiteflyCountChoicePlant23;
      singleViewPlant23Controller.tnawl1Plant23Controller.text =
          singleSurvey.tnawl1Plant23Controller;
      singleViewPlant23Controller.tnawl2Plant23Controller.text =
          singleSurvey.tnawl2Plant23Controller;
      singleViewPlant23Controller.tnawl3Plant23Controller.text =
          singleSurvey.tnawl3Plant23Controller;
      singleViewPlant23Controller.tnawl4Plant23Controller.text =
          singleSurvey.tnawl4Plant23Controller;
      singleViewPlant23Controller.tnawl5Plant23Controller.text =
          singleSurvey.tnawl5Plant23Controller;
      singleViewPlant23Controller.selectedCmdSymptomSeverityPlant23.value =
          singleSurvey.selectedCmdSymptomSeverityPlant23;
      singleViewPlant23Controller.selectedCmdInfectionSourcePlant23.value =
          singleSurvey.selectedCmdInfectionSourcePlant23;
      singleViewPlant23Controller.selectedCmdLeafSymptomLocationPlant23.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant23;
      singleViewPlant23Controller.selectedCBSDLeafSymptomSeverityPlant23.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant23 ?? 0;
      singleViewPlant23Controller.selectCBSDLeafSymptomLocationPlant23.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant23 ?? '';
      singleViewPlant23Controller.selectedCBSDStemSymptomSeverityPlant23.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant23 ?? 0;
      singleViewPlant23Controller.selectedCBSDRootSymptomSeverityPlant23.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant23 ?? 0;
      singleViewPlant23Controller.cmdSystemicityNISControllerPlant23.text =
          singleSurvey.cmdSystemicityNISControllerPlant23 ?? '';
      singleViewPlant23Controller.cmdSystemicityTNSControllerPlant23.text =
          singleSurvey.cmdSystemicityTNSControllerPlant23 ?? '';

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant23Controller.mosaicCMDSymptomsPlant23Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant23Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant23Checked
              : singleSurvey.mosaicCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant23Controller
              .leafDiscortionCMDSymptomsPlant23Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant23Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant23Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant23Controller.veinClearingCMDSymptomsPlant23Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant23Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant23Checked
              : singleSurvey.veinClearingCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant23Controller
              .chloroticBlotchCMDSymptomsPlant23Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant23Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant23Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant23Controller.filiformsCMDSymptomsPlant23Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant23Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant23Checked
              : singleSurvey.filiformsCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant23Controller.diebackCMDSymptomsPlant23Checked.value =
          singleSurvey.diebackCMDSymptomsPlant23Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant23Checked
              : singleSurvey.diebackCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant23Controller.cbsdAdditionalNotesPlant23Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant23Controller ?? '';
      singleViewPlant23Controller.sbnPlant23Controller.text =
          singleSurvey.sbnPlant23Controller ?? '';
      singleViewPlant23Controller.msiPlant23Controller.text =
          singleSurvey.msiPlant23Controller ?? '';
      singleViewPlant23Controller.cmdAdditionalNotesPlant23Controller.text =
          singleSurvey.cmdAdditionalNotesPlant23Controller;
      singleGeneralInformationController.selectedImagePlant23Path.value =
          singleSurvey.imagePath23;
      print('✅ Image path loaded: ${singleSurvey.imagePath23}');

      //plant24
      singleViewPlant24Controller.selectedPlant24Cultivar.value =
          singleSurvey.selectedPlant24Cultivar;
      singleViewPlant24Controller.whiteflyCountChoicePlant24.value =
          singleSurvey.whiteflyCountChoicePlant24;
      singleViewPlant24Controller.tnawl1Plant24Controller.text =
          singleSurvey.tnawl1Plant24Controller;
      singleViewPlant24Controller.tnawl2Plant24Controller.text =
          singleSurvey.tnawl2Plant24Controller;
      singleViewPlant24Controller.tnawl3Plant24Controller.text =
          singleSurvey.tnawl3Plant24Controller;
      singleViewPlant24Controller.tnawl4Plant24Controller.text =
          singleSurvey.tnawl4Plant24Controller;
      singleViewPlant24Controller.tnawl5Plant24Controller.text =
          singleSurvey.tnawl5Plant24Controller;
      singleViewPlant24Controller.selectedCmdSymptomSeverityPlant24.value =
          singleSurvey.selectedCmdSymptomSeverityPlant24;
      singleViewPlant24Controller.selectedCmdInfectionSourcePlant24.value =
          singleSurvey.selectedCmdInfectionSourcePlant24;
      singleViewPlant24Controller.selectedCmdLeafSymptomLocationPlant24.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant24 ?? '';
      singleViewPlant24Controller.selectedCBSDLeafSymptomSeverityPlant24.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant24 ?? '';
      singleViewPlant24Controller.selectCBSDLeafSymptomLocationPlant24.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant24;
      singleViewPlant24Controller.selectedCBSDStemSymptomSeverityPlant24.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant24 ?? 0;
      singleViewPlant24Controller.selectedCBSDRootSymptomSeverityPlant24.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant24 ?? 0;
      singleViewPlant24Controller.cmdSystemicityNISControllerPlant24.text =
          singleSurvey.cmdSystemicityNISControllerPlant24 ?? '';
      singleViewPlant24Controller.cmdSystemicityTNSControllerPlant24.text =
          singleSurvey.cmdSystemicityTNSControllerPlant24 ?? '';

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant24Controller.mosaicCMDSymptomsPlant24Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant24Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant24Checked
              : singleSurvey.mosaicCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant24Controller
              .leafDiscortionCMDSymptomsPlant24Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant24Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant24Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant24Controller.veinClearingCMDSymptomsPlant24Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant24Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant24Checked
              : singleSurvey.veinClearingCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant24Controller
              .chloroticBlotchCMDSymptomsPlant24Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant24Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant24Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant24Controller.filiformsCMDSymptomsPlant24Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant24Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant24Checked
              : singleSurvey.filiformsCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant24Controller.diebackCMDSymptomsPlant24Checked.value =
          singleSurvey.diebackCMDSymptomsPlant24Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant24Checked
              : singleSurvey.diebackCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant24Controller.cbsdAdditionalNotesPlant24Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant24Controller;
      singleViewPlant24Controller.sbnPlant24Controller.text =
          singleSurvey.sbnPlant24Controller;
      singleViewPlant24Controller.msiPlant24Controller.text =
          singleSurvey.msiPlant24Controller;
      singleViewPlant24Controller.cmdAdditionalNotesPlant24Controller.text =
          singleSurvey.cmdAdditionalNotesPlant24Controller;
      singleGeneralInformationController.selectedImagePlant24Path.value =
          singleSurvey.imagePath24;
      print('✅ Image path loaded: ${singleSurvey.imagePath24}');

      //plant25
      singleViewPlant25Controller.selectedPlant25Cultivar.value =
          singleSurvey.selectedPlant25Cultivar;
      singleViewPlant25Controller.whiteflyCountChoicePlant25.value =
          singleSurvey.whiteflyCountChoicePlant25;
      singleViewPlant25Controller.tnawl1Plant25Controller.text =
          singleSurvey.tnawl1Plant25Controller;
      singleViewPlant25Controller.tnawl2Plant25Controller.text =
          singleSurvey.tnawl2Plant25Controller;
      singleViewPlant25Controller.tnawl3Plant25Controller.text =
          singleSurvey.tnawl3Plant25Controller;
      singleViewPlant25Controller.tnawl4Plant25Controller.text =
          singleSurvey.tnawl4Plant25Controller;
      singleViewPlant25Controller.tnawl5Plant25Controller.text =
          singleSurvey.tnawl5Plant25Controller;
      singleViewPlant25Controller.selectedCmdSymptomSeverityPlant25.value =
          singleSurvey.selectedCmdSymptomSeverityPlant25;
      singleViewPlant25Controller.selectedCmdInfectionSourcePlant25.value =
          singleSurvey.selectedCmdInfectionSourcePlant25;
      singleViewPlant25Controller.selectedCmdLeafSymptomLocationPlant25.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant25;
      singleViewPlant25Controller.selectedCBSDLeafSymptomSeverityPlant25.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant25;
      singleViewPlant25Controller.selectCBSDLeafSymptomLocationPlant25.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant25;
      singleViewPlant25Controller.selectedCBSDStemSymptomSeverityPlant25.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant25;
      singleViewPlant25Controller.selectedCBSDRootSymptomSeverityPlant25.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant25;
      singleViewPlant25Controller.cmdSystemicityNISControllerPlant25.text =
          singleSurvey.cmdSystemicityNISControllerPlant25;
      singleViewPlant25Controller.cmdSystemicityTNSControllerPlant25.text =
          singleSurvey.cmdSystemicityTNSControllerPlant25;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant25Controller.mosaicCMDSymptomsPlant25Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant25Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant25Checked
              : singleSurvey.mosaicCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant25Controller
              .leafDiscortionCMDSymptomsPlant25Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant25Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant25Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant25Controller.veinClearingCMDSymptomsPlant25Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant25Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant25Checked
              : singleSurvey.veinClearingCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant25Controller
              .chloroticBlotchCMDSymptomsPlant25Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant25Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant25Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant25Controller.filiformsCMDSymptomsPlant25Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant25Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant25Checked
              : singleSurvey.filiformsCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant25Controller.diebackCMDSymptomsPlant25Checked.value =
          singleSurvey.diebackCMDSymptomsPlant25Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant25Checked
              : singleSurvey.diebackCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant25Controller.cbsdAdditionalNotesPlant25Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant25Controller;
      singleViewPlant25Controller.sbnPlant25Controller.text =
          singleSurvey.sbnPlant25Controller;
      singleViewPlant25Controller.msiPlant25Controller.text =
          singleSurvey.msiPlant25Controller;
      singleViewPlant25Controller.cmdAdditionalNotesPlant25Controller.text =
          singleSurvey.cmdAdditionalNotesPlant25Controller;
      singleGeneralInformationController.selectedImagePlant25Path.value =
          singleSurvey.imagePath25;
      print('✅ Image path loaded: ${singleSurvey.imagePath25}');

      //plant26
      singleViewPlant26Controller.selectedPlant26Cultivar.value =
          singleSurvey.selectedPlant26Cultivar;
      singleViewPlant26Controller.whiteflyCountChoicePlant26.value =
          singleSurvey.whiteflyCountChoicePlant26;
      singleViewPlant26Controller.tnawl1Plant26Controller.text =
          singleSurvey.tnawl1Plant26Controller;
      singleViewPlant26Controller.tnawl2Plant26Controller.text =
          singleSurvey.tnawl2Plant26Controller;
      singleViewPlant26Controller.tnawl3Plant26Controller.text =
          singleSurvey.tnawl3Plant26Controller;
      singleViewPlant26Controller.tnawl4Plant26Controller.text =
          singleSurvey.tnawl4Plant26Controller;
      singleViewPlant26Controller.tnawl5Plant26Controller.text =
          singleSurvey.tnawl5Plant26Controller;
      singleViewPlant26Controller.selectedCmdSymptomSeverityPlant26.value =
          singleSurvey.selectedCmdSymptomSeverityPlant26;
      singleViewPlant26Controller.selectedCmdInfectionSourcePlant26.value =
          singleSurvey.selectedCmdInfectionSourcePlant26;
      singleViewPlant26Controller.selectedCmdLeafSymptomLocationPlant26.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant26;
      singleViewPlant26Controller.selectedCBSDLeafSymptomSeverityPlant26.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant26;
      singleViewPlant26Controller.selectCBSDLeafSymptomLocationPlant26.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant26;
      singleViewPlant26Controller.selectedCBSDStemSymptomSeverityPlant26.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant26;
      singleViewPlant26Controller.selectedCBSDRootSymptomSeverityPlant26.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant26;
      singleViewPlant26Controller.cmdSystemicityNISControllerPlant26.text =
          singleSurvey.cmdSystemicityNISControllerPlant26;
      singleViewPlant26Controller.cmdSystemicityTNSControllerPlant26.text =
          singleSurvey.cmdSystemicityTNSControllerPlant26;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant26Controller.mosaicCMDSymptomsPlant26Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant26Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant26Checked
              : singleSurvey.mosaicCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant26Controller
              .leafDiscortionCMDSymptomsPlant26Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant26Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant26Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant26Controller.veinClearingCMDSymptomsPlant26Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant26Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant26Checked
              : singleSurvey.veinClearingCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant26Controller
              .chloroticBlotchCMDSymptomsPlant26Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant26Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant26Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant26Controller.filiformsCMDSymptomsPlant26Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant26Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant26Checked
              : singleSurvey.filiformsCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant26Controller.diebackCMDSymptomsPlant26Checked.value =
          singleSurvey.diebackCMDSymptomsPlant26Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant26Checked
              : singleSurvey.diebackCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant26Controller.cbsdAdditionalNotesPlant26Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant26Controller;
      singleViewPlant26Controller.sbnPlant26Controller.text =
          singleSurvey.sbnPlant26Controller;
      singleViewPlant26Controller.msiPlant26Controller.text =
          singleSurvey.msiPlant26Controller;
      singleViewPlant26Controller.cmdAdditionalNotesPlant26Controller.text =
          singleSurvey.cmdAdditionalNotesPlant26Controller;
      singleGeneralInformationController.selectedImagePlant26Path.value =
          singleSurvey.imagePath26;
      print('✅ Image path loaded: ${singleSurvey.imagePath26}');

      //plant27
      singleViewPlant27Controller.selectedPlant27Cultivar.value =
          singleSurvey.selectedPlant27Cultivar;
      singleViewPlant27Controller.whiteflyCountChoicePlant27.value =
          singleSurvey.whiteflyCountChoicePlant27;
      singleViewPlant27Controller.tnawl1Plant27Controller.text =
          singleSurvey.tnawl1Plant27Controller;
      singleViewPlant27Controller.tnawl2Plant27Controller.text =
          singleSurvey.tnawl2Plant27Controller;
      singleViewPlant27Controller.tnawl3Plant27Controller.text =
          singleSurvey.tnawl3Plant27Controller;
      singleViewPlant27Controller.tnawl4Plant27Controller.text =
          singleSurvey.tnawl4Plant27Controller;
      singleViewPlant27Controller.tnawl5Plant27Controller.text =
          singleSurvey.tnawl5Plant27Controller;
      singleViewPlant27Controller.selectedCmdSymptomSeverityPlant27.value =
          singleSurvey.selectedCmdSymptomSeverityPlant27;
      singleViewPlant27Controller.selectedCmdInfectionSourcePlant27.value =
          singleSurvey.selectedCmdInfectionSourcePlant27;
      singleViewPlant27Controller.selectedCmdLeafSymptomLocationPlant27.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant27;
      singleViewPlant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant27;
      singleViewPlant27Controller.selectCBSDLeafSymptomLocationPlant27.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant27;
      singleViewPlant27Controller.selectedCBSDStemSymptomSeverityPlant27.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant27;
      singleViewPlant27Controller.selectedCBSDRootSymptomSeverityPlant27.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant27;
      singleViewPlant27Controller.cmdSystemicityNISControllerPlant27.text =
          singleSurvey.cmdSystemicityNISControllerPlant27;
      singleViewPlant27Controller.cmdSystemicityTNSControllerPlant27.text =
          singleSurvey.cmdSystemicityTNSControllerPlant27;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant27Controller.mosaicCMDSymptomsPlant27Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant27Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant27Checked
              : singleSurvey.mosaicCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant27Controller
              .leafDiscortionCMDSymptomsPlant27Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant27Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant27Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant27Controller.veinClearingCMDSymptomsPlant27Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant27Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant27Checked
              : singleSurvey.veinClearingCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant27Controller
              .chloroticBlotchCMDSymptomsPlant27Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant27Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant27Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant27Controller.filiformsCMDSymptomsPlant27Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant27Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant27Checked
              : singleSurvey.filiformsCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant27Controller.diebackCMDSymptomsPlant27Checked.value =
          singleSurvey.diebackCMDSymptomsPlant27Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant27Checked
              : singleSurvey.diebackCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant27Controller.cbsdAdditionalNotesPlant27Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant27Controller;
      singleViewPlant27Controller.sbnPlant27Controller.text =
          singleSurvey.sbnPlant27Controller;
      singleViewPlant27Controller.msiPlant27Controller.text =
          singleSurvey.msiPlant27Controller;
      singleViewPlant27Controller.cmdAdditionalNotesPlant27Controller.text =
          singleSurvey.cmdAdditionalNotesPlant27Controller;
      singleGeneralInformationController.selectedImagePlant27Path.value =
          singleSurvey.imagePath27;
      print('✅ Image path loaded: ${singleSurvey.imagePath27}');

      //plant28
      singleViewPlant28Controller.selectedPlant28Cultivar.value =
          singleSurvey.selectedPlant28Cultivar;
      singleViewPlant28Controller.whiteflyCountChoicePlant28.value =
          singleSurvey.whiteflyCountChoicePlant28;
      singleViewPlant28Controller.tnawl1Plant28Controller.text =
          singleSurvey.tnawl1Plant28Controller;
      singleViewPlant28Controller.tnawl2Plant28Controller.text =
          singleSurvey.tnawl2Plant28Controller;
      singleViewPlant28Controller.tnawl3Plant28Controller.text =
          singleSurvey.tnawl3Plant28Controller;
      singleViewPlant28Controller.tnawl4Plant28Controller.text =
          singleSurvey.tnawl4Plant28Controller;
      singleViewPlant28Controller.tnawl5Plant28Controller.text =
          singleSurvey.tnawl5Plant28Controller;
      singleViewPlant28Controller.selectedCmdSymptomSeverityPlant28.value =
          singleSurvey.selectedCmdSymptomSeverityPlant28;
      singleViewPlant28Controller.selectedCmdInfectionSourcePlant28.value =
          singleSurvey.selectedCmdInfectionSourcePlant28;
      singleViewPlant28Controller.selectedCmdLeafSymptomLocationPlant28.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant28;
      singleViewPlant28Controller.selectedCBSDLeafSymptomSeverityPlant28.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant28;
      singleViewPlant28Controller.selectCBSDLeafSymptomLocationPlant28.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant28;
      singleViewPlant28Controller.selectedCBSDStemSymptomSeverityPlant28.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant28;
      singleViewPlant28Controller.selectedCBSDRootSymptomSeverityPlant28.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant28;
      singleViewPlant28Controller.cmdSystemicityNISControllerPlant28.text =
          singleSurvey.cmdSystemicityNISControllerPlant28;
      singleViewPlant28Controller.cmdSystemicityTNSControllerPlant28.text =
          singleSurvey.cmdSystemicityTNSControllerPlant28;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant28Controller.mosaicCMDSymptomsPlant28Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant28Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant28Checked
              : singleSurvey.mosaicCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant28Controller
              .leafDiscortionCMDSymptomsPlant28Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant28Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant28Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant28Controller.veinClearingCMDSymptomsPlant28Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant28Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant28Checked
              : singleSurvey.veinClearingCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant28Controller
              .chloroticBlotchCMDSymptomsPlant28Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant28Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant28Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant28Controller.filiformsCMDSymptomsPlant28Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant28Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant28Checked
              : singleSurvey.filiformsCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant28Controller.diebackCMDSymptomsPlant28Checked.value =
          singleSurvey.diebackCMDSymptomsPlant28Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant28Checked
              : singleSurvey.diebackCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant28Controller.cbsdAdditionalNotesPlant28Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant28Controller;
      singleViewPlant28Controller.sbnPlant28Controller.text =
          singleSurvey.sbnPlant28Controller;
      singleViewPlant28Controller.msiPlant28Controller.text =
          singleSurvey.msiPlant28Controller;
      singleViewPlant28Controller.cmdAdditionalNotesPlant28Controller.text =
          singleSurvey.cmdAdditionalNotesPlant28Controller;
      singleGeneralInformationController.selectedImagePlant28Path.value =
          singleSurvey.imagePath28;
      print('✅ Image path loaded: ${singleSurvey.imagePath28}');

      //plant29
      singleViewPlant29Controller.selectedPlant29Cultivar.value =
          singleSurvey.selectedPlant29Cultivar;
      singleViewPlant29Controller.whiteflyCountChoicePlant29.value =
          singleSurvey.whiteflyCountChoicePlant29;
      singleViewPlant29Controller.tnawl1Plant29Controller.text =
          singleSurvey.tnawl1Plant29Controller;
      singleViewPlant29Controller.tnawl2Plant29Controller.text =
          singleSurvey.tnawl2Plant29Controller;
      singleViewPlant29Controller.tnawl3Plant29Controller.text =
          singleSurvey.tnawl3Plant29Controller;
      singleViewPlant29Controller.tnawl4Plant29Controller.text =
          singleSurvey.tnawl4Plant29Controller;
      singleViewPlant29Controller.tnawl5Plant29Controller.text =
          singleSurvey.tnawl5Plant29Controller;
      singleViewPlant29Controller.selectedCmdSymptomSeverityPlant29.value =
          singleSurvey.selectedCmdSymptomSeverityPlant29;
      singleViewPlant29Controller.selectedCmdInfectionSourcePlant29.value =
          singleSurvey.selectedCmdInfectionSourcePlant29;
      singleViewPlant29Controller.selectedCmdLeafSymptomLocationPlant29.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant29;
      singleViewPlant29Controller.selectedCBSDLeafSymptomSeverityPlant29.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant29;
      singleViewPlant29Controller.selectCBSDLeafSymptomLocationPlant29.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant29;
      singleViewPlant29Controller.selectedCBSDStemSymptomSeverityPlant29.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant29;
      singleViewPlant29Controller.selectedCBSDRootSymptomSeverityPlant29.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant29;
      singleViewPlant29Controller.cmdSystemicityNISControllerPlant29.text =
          singleSurvey.cmdSystemicityNISControllerPlant29;
      singleViewPlant29Controller.cmdSystemicityTNSControllerPlant29.text =
          singleSurvey.cmdSystemicityTNSControllerPlant29;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant29Controller.mosaicCMDSymptomsPlant29Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant29Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant29Checked
              : singleSurvey.mosaicCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant29Controller
              .leafDiscortionCMDSymptomsPlant29Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant29Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant29Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant29Controller.veinClearingCMDSymptomsPlant29Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant29Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant29Checked
              : singleSurvey.veinClearingCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant29Controller
              .chloroticBlotchCMDSymptomsPlant29Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant29Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant29Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant29Controller.filiformsCMDSymptomsPlant29Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant29Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant29Checked
              : singleSurvey.filiformsCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant29Controller.diebackCMDSymptomsPlant29Checked.value =
          singleSurvey.diebackCMDSymptomsPlant29Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant29Checked
              : singleSurvey.diebackCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant29Controller.cbsdAdditionalNotesPlant29Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant29Controller;
      singleViewPlant29Controller.sbnPlant29Controller.text =
          singleSurvey.sbnPlant29Controller;
      singleViewPlant29Controller.msiPlant29Controller.text =
          singleSurvey.msiPlant29Controller;
      singleViewPlant29Controller.cmdAdditionalNotesPlant29Controller.text =
          singleSurvey.cmdAdditionalNotesPlant29Controller;

      //plant30
      singleViewPlant30Controller.selectedPlant30Cultivar.value =
          singleSurvey.selectedPlant30Cultivar;
      singleViewPlant30Controller.whiteflyCountChoicePlant30.value =
          singleSurvey.whiteflyCountChoicePlant30;
      singleViewPlant30Controller.tnawl1Plant30Controller.text =
          singleSurvey.tnawl1Plant30Controller;
      singleViewPlant30Controller.tnawl2Plant30Controller.text =
          singleSurvey.tnawl2Plant30Controller;
      singleViewPlant30Controller.tnawl3Plant30Controller.text =
          singleSurvey.tnawl3Plant30Controller;
      singleViewPlant30Controller.tnawl4Plant30Controller.text =
          singleSurvey.tnawl4Plant30Controller;
      singleViewPlant30Controller.tnawl5Plant30Controller.text =
          singleSurvey.tnawl5Plant30Controller;
      singleViewPlant30Controller.selectedCmdSymptomSeverityPlant30.value =
          singleSurvey.selectedCmdSymptomSeverityPlant30;
      singleViewPlant30Controller.selectedCmdInfectionSourcePlant30.value =
          singleSurvey.selectedCmdInfectionSourcePlant30;
      singleViewPlant30Controller.selectedCmdLeafSymptomLocationPlant30.value =
          singleSurvey.selectedCmdLeafSymptomLocationPlant30;
      singleViewPlant30Controller.selectedCBSDLeafSymptomSeverityPlant30.value =
          singleSurvey.selectedCBSDLeafSymptomSeverityPlant30;
      singleViewPlant30Controller.selectCBSDLeafSymptomLocationPlant30.value =
          singleSurvey.selectCBSDLeafSymptomLocationPlant30;
      singleViewPlant30Controller.selectedCBSDStemSymptomSeverityPlant30.value =
          singleSurvey.selectedCBSDStemSymptomSeverityPlant30;
      singleViewPlant30Controller.selectedCBSDRootSymptomSeverityPlant30.value =
          singleSurvey.selectedCBSDRootSymptomSeverityPlant30;
      singleViewPlant30Controller.cmdSystemicityNISControllerPlant30.text =
          singleSurvey.cmdSystemicityNISControllerPlant30;
      singleViewPlant30Controller.cmdSystemicityTNSControllerPlant30.text =
          singleSurvey.cmdSystemicityTNSControllerPlant30;

      // Vérification et conversion en booléen si nécessaire
      singleViewPlant30Controller.mosaicCMDSymptomsPlant30Checked.value =
          singleSurvey.mosaicCMDSymptomsPlant30Checked is bool
              ? singleSurvey.mosaicCMDSymptomsPlant30Checked
              : singleSurvey.mosaicCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant30Controller
              .leafDiscortionCMDSymptomsPlant30Checked.value =
          singleSurvey.leafDiscortionCMDSymptomsPlant30Checked is bool
              ? singleSurvey.leafDiscortionCMDSymptomsPlant30Checked
              : singleSurvey.leafDiscortionCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant30Controller.veinClearingCMDSymptomsPlant30Checked.value =
          singleSurvey.veinClearingCMDSymptomsPlant30Checked is bool
              ? singleSurvey.veinClearingCMDSymptomsPlant30Checked
              : singleSurvey.veinClearingCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant30Controller
              .chloroticBlotchCMDSymptomsPlant30Checked.value =
          singleSurvey.chloroticBlotchCMDSymptomsPlant30Checked is bool
              ? singleSurvey.chloroticBlotchCMDSymptomsPlant30Checked
              : singleSurvey.chloroticBlotchCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant30Controller.filiformsCMDSymptomsPlant30Checked.value =
          singleSurvey.filiformsCMDSymptomsPlant30Checked is bool
              ? singleSurvey.filiformsCMDSymptomsPlant30Checked
              : singleSurvey.filiformsCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      singleViewPlant30Controller.diebackCMDSymptomsPlant30Checked.value =
          singleSurvey.diebackCMDSymptomsPlant30Checked is bool
              ? singleSurvey.diebackCMDSymptomsPlant30Checked
              : singleSurvey.diebackCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      singleViewPlant30Controller.cbsdAdditionalNotesPlant30Controller.text =
          singleSurvey.cbsdAdditionalNotesPlant30Controller;
      singleViewPlant30Controller.sbnPlant30Controller.text =
          singleSurvey.sbnPlant30Controller;
      singleViewPlant30Controller.msiPlant30Controller.text =
          singleSurvey.msiPlant30Controller;
      singleViewPlant30Controller.cmdAdditionalNotesPlant30Controller.text =
          singleSurvey.cmdAdditionalNotesPlant30Controller;
      singleGeneralInformationController.selectedImagePlant30Path.value =
          singleSurvey.imagePath30;
      print('✅ Image path loaded: ${singleSurvey.imagePath30}');
    }

    return survey; // Retourne le SurveyModel récupéré
  }

// Mes fonctions
  final PageController pageController = PageController();
  var currentPage = 0.obs;
  var pageTotal = 30.obs;
  // var pageTotal = 1.obs;
  void nextPage() {
    if (currentPage.value < pageTotal.value) {
      pageController.nextPage(
        duration: Duration(milliseconds: 800),
        curve: Curves.ease,
      );
      currentPage.value++;
    }
  }

  void previousPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: Duration(milliseconds: 800),
        curve: Curves.ease,
      );
      currentPage.value--;
    }
  }

  void editSubmitForm() {
    // cmd + Shift + /

    // Très important
    // if (singleGeneralInformationController.lfssController.text.isEmpty ||
    //     singleGeneralInformationController.fnController.text.isEmpty) {
    //   Get.snackbar('Erreur', 'Veuillez remplir tous les champs obligatoires.');
    //   return;
    // }

    // Créer un objet SurveyModel avec les valeurs du formulaire
    SurveyModel newSurvey = SurveyModel(
        // InfoGeneral
        id: currentSurveyId,
        crop_id: singleGeneralInformationController.crop_id,
        disease_id: singleGeneralInformationController.disease_id,
        isSynced: false,
        tmController: singleGeneralInformationController.tmController.text,
        lfssController: singleGeneralInformationController.lfssController.text,
        lfsfController: singleGeneralInformationController.lfsfController.text,
        fnController: singleGeneralInformationController.fnController.text,
        formattedDatePage1:
            singleGeneralInformationController.formattedDatePage1,
        formattedTime: singleGeneralInformationController.formattedTime,
        scController: singleGeneralInformationController.scController.text,
        spaGPSAutoController:
            singleGeneralInformationController.spaGPSAutoController.value,
        latGPSAutoController:
            singleGeneralInformationController.latGPSAutoController.value,
        longGPSAutoController:
            singleGeneralInformationController.longGPSAutoController.value,
        altGPSAutoController:
            singleGeneralInformationController.altGPSAutoController.value,
        accGPSAutoController:
            singleGeneralInformationController.accGPSAutoController.value,
        selectedOptionNorthSouth:
            singleGeneralInformationController.selectedOptionNorthSouth.value,
        dlaController: singleGeneralInformationController.dlaController.text,
        selectedOptionEastWest:
            singleGeneralInformationController.selectedOptionEastWest.value,
        dloController: singleGeneralInformationController.dloController.text,
        selectedInstitution:
            singleGeneralInformationController.selectedInstitution.value,
        selectedCountry:
            singleGeneralInformationController.selectedCountry.value,
        selectedRegion: singleGeneralInformationController.selectedRegion.value,
        selectedDistrict:
            singleGeneralInformationController.selectedDistrict.value,
        locationVillageController:
            singleGeneralInformationController.locationVillageController.text,
        falGPSController:
            singleGeneralInformationController.falGPSController.text,
        dtslfsController:
            singleGeneralInformationController.dtslfsController.text,
        ncfpslfsController:
            singleGeneralInformationController.ncfpslfsController.text,
        cropAgeController:
            singleGeneralInformationController.cropAgeController.text,
        dCulController: singleGeneralInformationController.dCulController.text,
        sdCulController:
            singleGeneralInformationController.sdCulController.text,
        thdCulController:
            singleGeneralInformationController.thdCulController.text,
        novController: singleGeneralInformationController.novController.text,
        afsController: singleGeneralInformationController.afsController.text,
        selectedFieldAreaUnit:
            singleGeneralInformationController.selectedFieldAreaUnit.value,
        selectedFieldPlantingType:
            singleGeneralInformationController.selectedFieldPlantingType.value,
        ninterfieldController:
            singleGeneralInformationController.ninterfieldController.text,

        // Plant1
        selectedPlant1Cultivar: singleViewPlant1Controller.selectedPlant1Cultivar.value,
        whiteflyCountChoicePlant1: singleViewPlant1Controller.whiteflyCountChoicePlant1.value,
        tnawl1Plant1Controller: singleViewPlant1Controller.tnawl1Plant1Controller.text,
        tnawl2Plant1Controller: singleViewPlant1Controller.tnawl2Plant1Controller.text,
        tnawl3Plant1Controller: singleViewPlant1Controller.tnawl3Plant1Controller.text,
        tnawl4Plant1Controller: singleViewPlant1Controller.tnawl4Plant1Controller.text,
        tnawl5Plant1Controller: singleViewPlant1Controller.tnawl5Plant1Controller.text,
        selectedCmdSymptomSeverityPlant1: singleViewPlant1Controller.selectedCmdSymptomSeverityPlant1.value,
        selectedCmdInfectionSourcePlant1: singleViewPlant1Controller.selectedCmdInfectionSourcePlant1.value,
        selectedCmdLeafSymptomLocationPlant1: singleViewPlant1Controller.selectedCmdLeafSymptomLocationPlant1.value,
        cmdSystemicityNISControllerPlant1: singleViewPlant1Controller.cmdSystemicityNISControllerPlant1.text,
        cmdSystemicityTNSControllerPlant1: singleViewPlant1Controller.cmdSystemicityTNSControllerPlant1.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant1Checked: singleViewPlant1Controller.mosaicCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant1Checked: singleViewPlant1Controller.leafDiscortionCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant1Checked: singleViewPlant1Controller.veinClearingCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant1Checked: singleViewPlant1Controller.chloroticBlotchCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant1Checked: singleViewPlant1Controller.filiformsCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant1Checked: singleViewPlant1Controller.diebackCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant1Controller: singleViewPlant1Controller.cmdAdditionalNotesPlant1Controller.text,
        selectedCBSDLeafSymptomSeverityPlant1: singleViewPlant1Controller.selectedCBSDLeafSymptomSeverityPlant1.value,
        selectCBSDLeafSymptomLocationPlant1: singleViewPlant1Controller.selectCBSDLeafSymptomLocationPlant1.value,
        selectedCBSDStemSymptomSeverityPlant1: singleViewPlant1Controller.selectedCBSDStemSymptomSeverityPlant1.value,
        selectedCBSDRootSymptomSeverityPlant1: singleViewPlant1Controller.selectedCBSDRootSymptomSeverityPlant1.value,
        cbsdAdditionalNotesPlant1Controller: singleViewPlant1Controller.cbsdAdditionalNotesPlant1Controller.text,
        sbnPlant1Controller: singleViewPlant1Controller.sbnPlant1Controller.text,
        msiPlant1Controller: singleViewPlant1Controller.msiPlant1Controller.text,

        //Plant2
        selectedPlant2Cultivar: singleViewPlant2Controller.selectedPlant2Cultivar.value,
        whiteflyCountChoicePlant2: singleViewPlant2Controller.whiteflyCountChoicePlant2.value,
        tnawl1Plant2Controller: singleViewPlant2Controller.tnawl2Plant2Controller.text,
        tnawl2Plant2Controller: singleViewPlant2Controller.tnawl2Plant2Controller.text,
        tnawl3Plant2Controller: singleViewPlant2Controller.tnawl3Plant2Controller.text,
        tnawl4Plant2Controller: singleViewPlant2Controller.tnawl4Plant2Controller.text,
        tnawl5Plant2Controller: singleViewPlant2Controller.tnawl5Plant2Controller.text,
        selectedCmdSymptomSeverityPlant2: singleViewPlant2Controller.selectedCmdSymptomSeverityPlant2.value,
        selectedCmdInfectionSourcePlant2: singleViewPlant2Controller.selectedCmdInfectionSourcePlant2.value,
        selectedCmdLeafSymptomLocationPlant2: singleViewPlant2Controller.selectedCmdLeafSymptomLocationPlant2.value,
        cmdSystemicityNISControllerPlant2: singleViewPlant2Controller.cmdSystemicityNISControllerPlant2.text,
        cmdSystemicityTNSControllerPlant2: singleViewPlant2Controller.cmdSystemicityTNSControllerPlant2.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant2Checked: singleViewPlant2Controller.mosaicCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant2Checked: singleViewPlant2Controller.leafDiscortionCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant2Checked: singleViewPlant2Controller.veinClearingCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant2Checked: singleViewPlant2Controller.chloroticBlotchCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant2Checked: singleViewPlant2Controller.filiformsCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant2Checked: singleViewPlant2Controller.diebackCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant2Controller: singleViewPlant2Controller.cmdAdditionalNotesPlant2Controller.text,
        selectedCBSDLeafSymptomSeverityPlant2: singleViewPlant2Controller.selectedCBSDLeafSymptomSeverityPlant2.value,
        selectCBSDLeafSymptomLocationPlant2: singleViewPlant2Controller.selectCBSDLeafSymptomLocationPlant2.value,
        selectedCBSDStemSymptomSeverityPlant2: singleViewPlant2Controller.selectedCBSDStemSymptomSeverityPlant2.value,
        selectedCBSDRootSymptomSeverityPlant2: singleViewPlant2Controller.selectedCBSDRootSymptomSeverityPlant2.value,
        cbsdAdditionalNotesPlant2Controller: singleViewPlant2Controller.cbsdAdditionalNotesPlant2Controller.text,
        sbnPlant2Controller: singleViewPlant2Controller.sbnPlant2Controller.text,
        msiPlant2Controller: singleViewPlant2Controller.msiPlant2Controller.text,

        // Plant3
        selectedPlant3Cultivar: singleViewPlant3Controller.selectedPlant3Cultivar.value,
        whiteflyCountChoicePlant3: singleViewPlant3Controller.whiteflyCountChoicePlant3.value,
        tnawl3Plant3Controller: singleViewPlant3Controller.tnawl3Plant3Controller.text,
        tnawl2Plant3Controller: singleViewPlant3Controller.tnawl2Plant3Controller.text,
        tnawl1Plant3Controller: singleViewPlant3Controller.tnawl3Plant3Controller.text,
        tnawl4Plant3Controller: singleViewPlant3Controller.tnawl4Plant3Controller.text,
        tnawl5Plant3Controller: singleViewPlant3Controller.tnawl5Plant3Controller.text,
        selectedCmdSymptomSeverityPlant3: singleViewPlant3Controller.selectedCmdSymptomSeverityPlant3.value,
        selectedCmdInfectionSourcePlant3: singleViewPlant3Controller.selectedCmdInfectionSourcePlant3.value,
        selectedCmdLeafSymptomLocationPlant3: singleViewPlant3Controller.selectedCmdLeafSymptomLocationPlant3.value,
        cmdSystemicityNISControllerPlant3: singleViewPlant3Controller.cmdSystemicityNISControllerPlant3.text,
        cmdSystemicityTNSControllerPlant3: singleViewPlant3Controller.cmdSystemicityTNSControllerPlant3.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant3Checked: singleViewPlant3Controller.mosaicCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant3Checked: singleViewPlant3Controller.leafDiscortionCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant3Checked: singleViewPlant3Controller.veinClearingCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant3Checked: singleViewPlant3Controller.chloroticBlotchCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant3Checked: singleViewPlant3Controller.filiformsCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant3Checked: singleViewPlant3Controller.diebackCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant3Controller: singleViewPlant3Controller.cmdAdditionalNotesPlant3Controller.text,
        selectedCBSDLeafSymptomSeverityPlant3: singleViewPlant3Controller.selectedCBSDLeafSymptomSeverityPlant3.value,
        selectCBSDLeafSymptomLocationPlant3: singleViewPlant3Controller.selectCBSDLeafSymptomLocationPlant3.value,
        selectedCBSDStemSymptomSeverityPlant3: singleViewPlant3Controller.selectedCBSDStemSymptomSeverityPlant3.value,
        selectedCBSDRootSymptomSeverityPlant3: singleViewPlant3Controller.selectedCBSDRootSymptomSeverityPlant3.value,
        cbsdAdditionalNotesPlant3Controller: singleViewPlant3Controller.cbsdAdditionalNotesPlant3Controller.text,
        sbnPlant3Controller: singleViewPlant3Controller.sbnPlant3Controller.text,
        msiPlant3Controller: singleViewPlant3Controller.msiPlant3Controller.text,

        // Plant4
        selectedPlant4Cultivar: singleViewPlant4Controller.selectedPlant4Cultivar.value,
        whiteflyCountChoicePlant4: singleViewPlant4Controller.whiteflyCountChoicePlant4.value,
        tnawl1Plant4Controller: singleViewPlant4Controller.tnawl1Plant4Controller.text,
        tnawl2Plant4Controller: singleViewPlant4Controller.tnawl2Plant4Controller.text,
        tnawl3Plant4Controller: singleViewPlant4Controller.tnawl3Plant4Controller.text,
        tnawl4Plant4Controller: singleViewPlant4Controller.tnawl4Plant4Controller.text,
        tnawl5Plant4Controller: singleViewPlant4Controller.tnawl5Plant4Controller.text,
        selectedCmdSymptomSeverityPlant4: singleViewPlant4Controller.selectedCmdSymptomSeverityPlant4.value,
        selectedCmdInfectionSourcePlant4: singleViewPlant4Controller.selectedCmdInfectionSourcePlant4.value,
        selectedCmdLeafSymptomLocationPlant4: singleViewPlant4Controller.selectedCmdLeafSymptomLocationPlant4.value,
        cmdSystemicityNISControllerPlant4: singleViewPlant4Controller.cmdSystemicityNISControllerPlant4.text,
        cmdSystemicityTNSControllerPlant4: singleViewPlant4Controller.cmdSystemicityTNSControllerPlant4.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant4Checked: singleViewPlant4Controller.mosaicCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant4Checked: singleViewPlant4Controller.leafDiscortionCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant4Checked: singleViewPlant4Controller.veinClearingCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant4Checked: singleViewPlant4Controller.chloroticBlotchCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant4Checked: singleViewPlant4Controller.filiformsCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant4Checked: singleViewPlant4Controller.diebackCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant4Controller: singleViewPlant4Controller.cmdAdditionalNotesPlant4Controller.text,
        selectedCBSDLeafSymptomSeverityPlant4: singleViewPlant4Controller.selectedCBSDLeafSymptomSeverityPlant4.value,
        selectCBSDLeafSymptomLocationPlant4: singleViewPlant4Controller.selectCBSDLeafSymptomLocationPlant4.value,
        selectedCBSDStemSymptomSeverityPlant4: singleViewPlant4Controller.selectedCBSDStemSymptomSeverityPlant4.value,
        selectedCBSDRootSymptomSeverityPlant4: singleViewPlant4Controller.selectedCBSDRootSymptomSeverityPlant4.value,
        cbsdAdditionalNotesPlant4Controller: singleViewPlant4Controller.cbsdAdditionalNotesPlant4Controller.text,
        sbnPlant4Controller: singleViewPlant4Controller.sbnPlant4Controller.text,
        msiPlant4Controller: singleViewPlant4Controller.msiPlant4Controller.text,

        // Plant5
        selectedPlant5Cultivar: singleViewPlant5Controller.selectedPlant5Cultivar.value,
        whiteflyCountChoicePlant5: singleViewPlant5Controller.whiteflyCountChoicePlant5.value,
        tnawl1Plant5Controller: singleViewPlant5Controller.tnawl1Plant5Controller.text,
        tnawl2Plant5Controller: singleViewPlant5Controller.tnawl2Plant5Controller.text,
        tnawl3Plant5Controller: singleViewPlant5Controller.tnawl3Plant5Controller.text,
        tnawl4Plant5Controller: singleViewPlant5Controller.tnawl4Plant5Controller.text,
        tnawl5Plant5Controller: singleViewPlant5Controller.tnawl5Plant5Controller.text,
        selectedCmdSymptomSeverityPlant5: singleViewPlant5Controller.selectedCmdSymptomSeverityPlant5.value,
        selectedCmdInfectionSourcePlant5: singleViewPlant5Controller.selectedCmdInfectionSourcePlant5.value,
        selectedCmdLeafSymptomLocationPlant5: singleViewPlant5Controller.selectedCmdLeafSymptomLocationPlant5.value,
        cmdSystemicityNISControllerPlant5: singleViewPlant5Controller.cmdSystemicityNISControllerPlant5.text,
        cmdSystemicityTNSControllerPlant5: singleViewPlant5Controller.cmdSystemicityTNSControllerPlant5.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant5Checked: singleViewPlant5Controller.mosaicCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant5Checked: singleViewPlant5Controller.leafDiscortionCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant5Checked: singleViewPlant5Controller.veinClearingCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant5Checked: singleViewPlant5Controller.chloroticBlotchCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant5Checked: singleViewPlant5Controller.filiformsCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant5Checked: singleViewPlant5Controller.diebackCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant5Controller: singleViewPlant5Controller.cmdAdditionalNotesPlant5Controller.text,
        selectedCBSDLeafSymptomSeverityPlant5: singleViewPlant5Controller.selectedCBSDLeafSymptomSeverityPlant5.value,
        selectCBSDLeafSymptomLocationPlant5: singleViewPlant5Controller.selectCBSDLeafSymptomLocationPlant5.value,
        selectedCBSDStemSymptomSeverityPlant5: singleViewPlant5Controller.selectedCBSDStemSymptomSeverityPlant5.value,
        selectedCBSDRootSymptomSeverityPlant5: singleViewPlant5Controller.selectedCBSDRootSymptomSeverityPlant5.value,
        cbsdAdditionalNotesPlant5Controller: singleViewPlant5Controller.cbsdAdditionalNotesPlant5Controller.text,
        sbnPlant5Controller: singleViewPlant5Controller.sbnPlant5Controller.text,
        msiPlant5Controller: singleViewPlant5Controller.msiPlant5Controller.text,

        // Plant6
        selectedPlant6Cultivar: singleViewPlant6Controller.selectedPlant6Cultivar.value,
        whiteflyCountChoicePlant6: singleViewPlant6Controller.whiteflyCountChoicePlant6.value,
        tnawl1Plant6Controller: singleViewPlant6Controller.tnawl1Plant6Controller.text,
        tnawl2Plant6Controller: singleViewPlant6Controller.tnawl2Plant6Controller.text,
        tnawl3Plant6Controller: singleViewPlant6Controller.tnawl3Plant6Controller.text,
        tnawl4Plant6Controller: singleViewPlant6Controller.tnawl4Plant6Controller.text,
        tnawl5Plant6Controller: singleViewPlant6Controller.tnawl5Plant6Controller.text,
        selectedCmdSymptomSeverityPlant6: singleViewPlant6Controller.selectedCmdSymptomSeverityPlant6.value,
        selectedCmdInfectionSourcePlant6: singleViewPlant6Controller.selectedCmdInfectionSourcePlant6.value,
        selectedCmdLeafSymptomLocationPlant6: singleViewPlant6Controller.selectedCmdLeafSymptomLocationPlant6.value,
        cmdSystemicityNISControllerPlant6: singleViewPlant6Controller.cmdSystemicityNISControllerPlant6.text,
        cmdSystemicityTNSControllerPlant6: singleViewPlant6Controller.cmdSystemicityTNSControllerPlant6.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant6Checked: singleViewPlant6Controller.mosaicCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant6Checked: singleViewPlant6Controller.leafDiscortionCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant6Checked: singleViewPlant6Controller.veinClearingCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant6Checked: singleViewPlant6Controller.chloroticBlotchCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant6Checked: singleViewPlant6Controller.filiformsCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant6Checked: singleViewPlant6Controller.diebackCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant6Controller: singleViewPlant6Controller.cmdAdditionalNotesPlant6Controller.text,
        selectedCBSDLeafSymptomSeverityPlant6: singleViewPlant6Controller.selectedCBSDLeafSymptomSeverityPlant6.value,
        selectCBSDLeafSymptomLocationPlant6: singleViewPlant6Controller.selectCBSDLeafSymptomLocationPlant6.value,
        selectedCBSDStemSymptomSeverityPlant6: singleViewPlant6Controller.selectedCBSDStemSymptomSeverityPlant6.value,
        selectedCBSDRootSymptomSeverityPlant6: singleViewPlant6Controller.selectedCBSDRootSymptomSeverityPlant6.value,
        cbsdAdditionalNotesPlant6Controller: singleViewPlant6Controller.cbsdAdditionalNotesPlant6Controller.text,
        sbnPlant6Controller: singleViewPlant6Controller.sbnPlant6Controller.text,
        msiPlant6Controller: singleViewPlant6Controller.msiPlant6Controller.text,

        // Plant7
        selectedPlant7Cultivar: singleViewPlant7Controller.selectedPlant7Cultivar.value,
        whiteflyCountChoicePlant7: singleViewPlant7Controller.whiteflyCountChoicePlant7.value,
        tnawl1Plant7Controller: singleViewPlant7Controller.tnawl1Plant7Controller.text,
        tnawl2Plant7Controller: singleViewPlant7Controller.tnawl2Plant7Controller.text,
        tnawl3Plant7Controller: singleViewPlant7Controller.tnawl3Plant7Controller.text,
        tnawl4Plant7Controller: singleViewPlant7Controller.tnawl4Plant7Controller.text,
        tnawl5Plant7Controller: singleViewPlant7Controller.tnawl5Plant7Controller.text,
        selectedCmdSymptomSeverityPlant7: singleViewPlant7Controller.selectedCmdSymptomSeverityPlant7.value,
        selectedCmdInfectionSourcePlant7: singleViewPlant7Controller.selectedCmdInfectionSourcePlant7.value,
        selectedCmdLeafSymptomLocationPlant7: singleViewPlant7Controller.selectedCmdLeafSymptomLocationPlant7.value,
        cmdSystemicityNISControllerPlant7: singleViewPlant7Controller.cmdSystemicityNISControllerPlant7.text,
        cmdSystemicityTNSControllerPlant7: singleViewPlant7Controller.cmdSystemicityTNSControllerPlant7.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant7Checked: singleViewPlant7Controller.mosaicCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant7Checked: singleViewPlant7Controller.leafDiscortionCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant7Checked: singleViewPlant7Controller.veinClearingCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant7Checked: singleViewPlant7Controller.chloroticBlotchCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant7Checked: singleViewPlant7Controller.filiformsCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant7Checked: singleViewPlant7Controller.diebackCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant7Controller: singleViewPlant7Controller.cmdAdditionalNotesPlant7Controller.text,
        selectedCBSDLeafSymptomSeverityPlant7: singleViewPlant7Controller.selectedCBSDLeafSymptomSeverityPlant7.value,
        selectCBSDLeafSymptomLocationPlant7: singleViewPlant7Controller.selectCBSDLeafSymptomLocationPlant7.value,
        selectedCBSDStemSymptomSeverityPlant7: singleViewPlant7Controller.selectedCBSDStemSymptomSeverityPlant7.value,
        selectedCBSDRootSymptomSeverityPlant7: singleViewPlant7Controller.selectedCBSDRootSymptomSeverityPlant7.value,
        cbsdAdditionalNotesPlant7Controller: singleViewPlant7Controller.cbsdAdditionalNotesPlant7Controller.text,
        sbnPlant7Controller: singleViewPlant7Controller.sbnPlant7Controller.text,
        msiPlant7Controller: singleViewPlant7Controller.msiPlant7Controller.text,

        // Plant8
        selectedPlant8Cultivar: singleViewPlant8Controller.selectedPlant8Cultivar.value,
        whiteflyCountChoicePlant8: singleViewPlant8Controller.whiteflyCountChoicePlant8.value,
        tnawl1Plant8Controller: singleViewPlant8Controller.tnawl1Plant8Controller.text,
        tnawl2Plant8Controller: singleViewPlant8Controller.tnawl2Plant8Controller.text,
        tnawl3Plant8Controller: singleViewPlant8Controller.tnawl3Plant8Controller.text,
        tnawl4Plant8Controller: singleViewPlant8Controller.tnawl4Plant8Controller.text,
        tnawl5Plant8Controller: singleViewPlant8Controller.tnawl5Plant8Controller.text,
        selectedCmdSymptomSeverityPlant8: singleViewPlant8Controller.selectedCmdSymptomSeverityPlant8.value,
        selectedCmdInfectionSourcePlant8: singleViewPlant8Controller.selectedCmdInfectionSourcePlant8.value,
        selectedCmdLeafSymptomLocationPlant8: singleViewPlant8Controller.selectedCmdLeafSymptomLocationPlant8.value,
        cmdSystemicityNISControllerPlant8: singleViewPlant8Controller.cmdSystemicityNISControllerPlant8.text,
        cmdSystemicityTNSControllerPlant8: singleViewPlant8Controller.cmdSystemicityTNSControllerPlant8.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant8Checked: singleViewPlant8Controller.mosaicCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant8Checked: singleViewPlant8Controller.leafDiscortionCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant8Checked: singleViewPlant8Controller.veinClearingCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant8Checked: singleViewPlant8Controller.chloroticBlotchCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant8Checked: singleViewPlant8Controller.filiformsCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant8Checked: singleViewPlant8Controller.diebackCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant8Controller: singleViewPlant8Controller.cmdAdditionalNotesPlant8Controller.text,
        selectedCBSDLeafSymptomSeverityPlant8: singleViewPlant8Controller.selectedCBSDLeafSymptomSeverityPlant8.value,
        selectCBSDLeafSymptomLocationPlant8: singleViewPlant8Controller.selectCBSDLeafSymptomLocationPlant8.value,
        selectedCBSDStemSymptomSeverityPlant8: singleViewPlant8Controller.selectedCBSDStemSymptomSeverityPlant8.value,
        selectedCBSDRootSymptomSeverityPlant8: singleViewPlant8Controller.selectedCBSDRootSymptomSeverityPlant8.value,
        cbsdAdditionalNotesPlant8Controller: singleViewPlant8Controller.cbsdAdditionalNotesPlant8Controller.text,
        sbnPlant8Controller: singleViewPlant8Controller.sbnPlant8Controller.text,
        msiPlant8Controller: singleViewPlant8Controller.msiPlant8Controller.text,

        // Plant9
        selectedPlant9Cultivar: singleViewPlant9Controller.selectedPlant9Cultivar.value,
        whiteflyCountChoicePlant9: singleViewPlant9Controller.whiteflyCountChoicePlant9.value,
        tnawl1Plant9Controller: singleViewPlant9Controller.tnawl1Plant9Controller.text,
        tnawl2Plant9Controller: singleViewPlant9Controller.tnawl2Plant9Controller.text,
        tnawl3Plant9Controller: singleViewPlant9Controller.tnawl3Plant9Controller.text,
        tnawl4Plant9Controller: singleViewPlant9Controller.tnawl4Plant9Controller.text,
        tnawl5Plant9Controller: singleViewPlant9Controller.tnawl5Plant9Controller.text,
        selectedCmdSymptomSeverityPlant9: singleViewPlant9Controller.selectedCmdSymptomSeverityPlant9.value,
        selectedCmdInfectionSourcePlant9: singleViewPlant9Controller.selectedCmdInfectionSourcePlant9.value,
        selectedCmdLeafSymptomLocationPlant9: singleViewPlant9Controller.selectedCmdLeafSymptomLocationPlant9.value,
        cmdSystemicityNISControllerPlant9: singleViewPlant9Controller.cmdSystemicityNISControllerPlant9.text,
        cmdSystemicityTNSControllerPlant9: singleViewPlant9Controller.cmdSystemicityTNSControllerPlant9.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant9Checked: singleViewPlant9Controller.mosaicCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant9Checked: singleViewPlant9Controller.leafDiscortionCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant9Checked: singleViewPlant9Controller.veinClearingCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant9Checked: singleViewPlant9Controller.chloroticBlotchCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant9Checked: singleViewPlant9Controller.filiformsCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant9Checked: singleViewPlant9Controller.diebackCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant9Controller: singleViewPlant9Controller.cmdAdditionalNotesPlant9Controller.text,
        selectedCBSDLeafSymptomSeverityPlant9: singleViewPlant9Controller.selectedCBSDLeafSymptomSeverityPlant9.value,
        selectCBSDLeafSymptomLocationPlant9: singleViewPlant9Controller.selectCBSDLeafSymptomLocationPlant9.value,
        selectedCBSDStemSymptomSeverityPlant9: singleViewPlant9Controller.selectedCBSDStemSymptomSeverityPlant9.value,
        selectedCBSDRootSymptomSeverityPlant9: singleViewPlant9Controller.selectedCBSDRootSymptomSeverityPlant9.value,
        cbsdAdditionalNotesPlant9Controller: singleViewPlant9Controller.cbsdAdditionalNotesPlant9Controller.text,
        sbnPlant9Controller: singleViewPlant9Controller.sbnPlant9Controller.text,
        msiPlant9Controller: singleViewPlant9Controller.msiPlant9Controller.text,

        // Plant10
        selectedPlant10Cultivar: singleViewPlant10Controller.selectedPlant10Cultivar.value,
        whiteflyCountChoicePlant10: singleViewPlant10Controller.whiteflyCountChoicePlant10.value,
        tnawl1Plant10Controller: singleViewPlant10Controller.tnawl1Plant10Controller.text,
        tnawl2Plant10Controller: singleViewPlant10Controller.tnawl2Plant10Controller.text,
        tnawl3Plant10Controller: singleViewPlant10Controller.tnawl3Plant10Controller.text,
        tnawl4Plant10Controller: singleViewPlant10Controller.tnawl4Plant10Controller.text,
        tnawl5Plant10Controller: singleViewPlant10Controller.tnawl5Plant10Controller.text,
        selectedCmdSymptomSeverityPlant10: singleViewPlant10Controller.selectedCmdSymptomSeverityPlant10.value,
        selectedCmdInfectionSourcePlant10: singleViewPlant10Controller.selectedCmdInfectionSourcePlant10.value,
        selectedCmdLeafSymptomLocationPlant10: singleViewPlant10Controller.selectedCmdLeafSymptomLocationPlant10.value,
        cmdSystemicityNISControllerPlant10: singleViewPlant10Controller.cmdSystemicityNISControllerPlant10.text,
        cmdSystemicityTNSControllerPlant10: singleViewPlant10Controller.cmdSystemicityTNSControllerPlant10.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant10Checked: singleViewPlant10Controller.mosaicCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant10Checked: singleViewPlant10Controller.leafDiscortionCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant10Checked: singleViewPlant10Controller.veinClearingCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant10Checked: singleViewPlant10Controller.chloroticBlotchCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant10Checked: singleViewPlant10Controller.filiformsCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant10Checked: singleViewPlant10Controller.diebackCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant10Controller: singleViewPlant10Controller.cmdAdditionalNotesPlant10Controller.text,
        selectedCBSDLeafSymptomSeverityPlant10: singleViewPlant10Controller.selectedCBSDLeafSymptomSeverityPlant10.value,
        selectCBSDLeafSymptomLocationPlant10: singleViewPlant10Controller.selectCBSDLeafSymptomLocationPlant10.value,
        selectedCBSDStemSymptomSeverityPlant10: singleViewPlant10Controller.selectedCBSDStemSymptomSeverityPlant10.value,
        selectedCBSDRootSymptomSeverityPlant10: singleViewPlant10Controller.selectedCBSDRootSymptomSeverityPlant10.value,
        cbsdAdditionalNotesPlant10Controller: singleViewPlant10Controller.cbsdAdditionalNotesPlant10Controller.text,
        sbnPlant10Controller: singleViewPlant10Controller.sbnPlant10Controller.text,
        msiPlant10Controller: singleViewPlant10Controller.msiPlant10Controller.text,

        // Plant11
        selectedPlant11Cultivar: singleViewPlant11Controller.selectedPlant11Cultivar.value,
        whiteflyCountChoicePlant11: singleViewPlant11Controller.whiteflyCountChoicePlant11.value,
        tnawl1Plant11Controller: singleViewPlant11Controller.tnawl1Plant11Controller.text,
        tnawl2Plant11Controller: singleViewPlant11Controller.tnawl2Plant11Controller.text,
        tnawl3Plant11Controller: singleViewPlant11Controller.tnawl3Plant11Controller.text,
        tnawl4Plant11Controller: singleViewPlant11Controller.tnawl4Plant11Controller.text,
        tnawl5Plant11Controller: singleViewPlant11Controller.tnawl5Plant11Controller.text,
        selectedCmdSymptomSeverityPlant11: singleViewPlant11Controller.selectedCmdSymptomSeverityPlant11.value,
        selectedCmdInfectionSourcePlant11: singleViewPlant11Controller.selectedCmdInfectionSourcePlant11.value,
        selectedCmdLeafSymptomLocationPlant11: singleViewPlant11Controller.selectedCmdLeafSymptomLocationPlant11.value,
        cmdSystemicityNISControllerPlant11: singleViewPlant11Controller.cmdSystemicityNISControllerPlant11.text,
        cmdSystemicityTNSControllerPlant11: singleViewPlant11Controller.cmdSystemicityTNSControllerPlant11.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant11Checked: singleViewPlant11Controller.mosaicCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant11Checked: singleViewPlant11Controller.leafDiscortionCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant11Checked: singleViewPlant11Controller.veinClearingCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant11Checked: singleViewPlant11Controller.chloroticBlotchCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant11Checked: singleViewPlant11Controller.filiformsCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant11Checked: singleViewPlant11Controller.diebackCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant11Controller: singleViewPlant11Controller.cmdAdditionalNotesPlant11Controller.text,
        selectedCBSDLeafSymptomSeverityPlant11: singleViewPlant11Controller.selectedCBSDLeafSymptomSeverityPlant11.value,
        selectCBSDLeafSymptomLocationPlant11: singleViewPlant11Controller.selectCBSDLeafSymptomLocationPlant11.value,
        selectedCBSDStemSymptomSeverityPlant11: singleViewPlant11Controller.selectedCBSDStemSymptomSeverityPlant11.value,
        selectedCBSDRootSymptomSeverityPlant11: singleViewPlant11Controller.selectedCBSDRootSymptomSeverityPlant11.value,
        cbsdAdditionalNotesPlant11Controller: singleViewPlant11Controller.cbsdAdditionalNotesPlant11Controller.text,
        sbnPlant11Controller: singleViewPlant11Controller.sbnPlant11Controller.text,
        msiPlant11Controller: singleViewPlant11Controller.msiPlant11Controller.text,

        // Plant12
        selectedPlant12Cultivar: singleViewPlant12Controller.selectedPlant12Cultivar.value,
        whiteflyCountChoicePlant12: singleViewPlant12Controller.whiteflyCountChoicePlant12.value,
        tnawl1Plant12Controller: singleViewPlant12Controller.tnawl1Plant12Controller.text,
        tnawl2Plant12Controller: singleViewPlant12Controller.tnawl2Plant12Controller.text,
        tnawl3Plant12Controller: singleViewPlant12Controller.tnawl3Plant12Controller.text,
        tnawl4Plant12Controller: singleViewPlant12Controller.tnawl4Plant12Controller.text,
        tnawl5Plant12Controller: singleViewPlant12Controller.tnawl5Plant12Controller.text,
        selectedCmdSymptomSeverityPlant12: singleViewPlant12Controller.selectedCmdSymptomSeverityPlant12.value,
        selectedCmdInfectionSourcePlant12: singleViewPlant12Controller.selectedCmdInfectionSourcePlant12.value,
        selectedCmdLeafSymptomLocationPlant12: singleViewPlant12Controller.selectedCmdLeafSymptomLocationPlant12.value,
        cmdSystemicityNISControllerPlant12: singleViewPlant12Controller.cmdSystemicityNISControllerPlant12.text,
        cmdSystemicityTNSControllerPlant12: singleViewPlant12Controller.cmdSystemicityTNSControllerPlant12.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant12Checked: singleViewPlant12Controller.mosaicCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant12Checked: singleViewPlant12Controller.leafDiscortionCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant12Checked: singleViewPlant12Controller.veinClearingCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant12Checked: singleViewPlant12Controller.chloroticBlotchCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant12Checked: singleViewPlant12Controller.filiformsCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant12Checked: singleViewPlant12Controller.diebackCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant12Controller: singleViewPlant12Controller.cmdAdditionalNotesPlant12Controller.text,
        selectedCBSDLeafSymptomSeverityPlant12: singleViewPlant12Controller.selectedCBSDLeafSymptomSeverityPlant12.value,
        selectCBSDLeafSymptomLocationPlant12: singleViewPlant12Controller.selectCBSDLeafSymptomLocationPlant12.value,
        selectedCBSDStemSymptomSeverityPlant12: singleViewPlant12Controller.selectedCBSDStemSymptomSeverityPlant12.value,
        selectedCBSDRootSymptomSeverityPlant12: singleViewPlant12Controller.selectedCBSDRootSymptomSeverityPlant12.value,
        cbsdAdditionalNotesPlant12Controller: singleViewPlant12Controller.cbsdAdditionalNotesPlant12Controller.text,
        sbnPlant12Controller: singleViewPlant12Controller.sbnPlant12Controller.text,
        msiPlant12Controller: singleViewPlant12Controller.msiPlant12Controller.text,

        // Plant13
        selectedPlant13Cultivar: singleViewPlant13Controller.selectedPlant13Cultivar.value,
        whiteflyCountChoicePlant13: singleViewPlant13Controller.whiteflyCountChoicePlant13.value,
        tnawl1Plant13Controller: singleViewPlant13Controller.tnawl1Plant13Controller.text,
        tnawl2Plant13Controller: singleViewPlant13Controller.tnawl2Plant13Controller.text,
        tnawl3Plant13Controller: singleViewPlant13Controller.tnawl3Plant13Controller.text,
        tnawl4Plant13Controller: singleViewPlant13Controller.tnawl4Plant13Controller.text,
        tnawl5Plant13Controller: singleViewPlant13Controller.tnawl5Plant13Controller.text,
        selectedCmdSymptomSeverityPlant13: singleViewPlant13Controller.selectedCmdSymptomSeverityPlant13.value,
        selectedCmdInfectionSourcePlant13: singleViewPlant13Controller.selectedCmdInfectionSourcePlant13.value,
        selectedCmdLeafSymptomLocationPlant13: singleViewPlant13Controller.selectedCmdLeafSymptomLocationPlant13.value,
        cmdSystemicityNISControllerPlant13: singleViewPlant13Controller.cmdSystemicityNISControllerPlant13.text,
        cmdSystemicityTNSControllerPlant13: singleViewPlant13Controller.cmdSystemicityTNSControllerPlant13.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant13Checked: singleViewPlant13Controller.mosaicCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant13Checked: singleViewPlant13Controller.leafDiscortionCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant13Checked: singleViewPlant13Controller.veinClearingCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant13Checked: singleViewPlant13Controller.chloroticBlotchCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant13Checked: singleViewPlant13Controller.filiformsCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant13Checked: singleViewPlant13Controller.diebackCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant13Controller: singleViewPlant13Controller.cmdAdditionalNotesPlant13Controller.text,
        selectedCBSDLeafSymptomSeverityPlant13: singleViewPlant13Controller.selectedCBSDLeafSymptomSeverityPlant13.value,
        selectCBSDLeafSymptomLocationPlant13: singleViewPlant13Controller.selectCBSDLeafSymptomLocationPlant13.value,
        selectedCBSDStemSymptomSeverityPlant13: singleViewPlant13Controller.selectedCBSDStemSymptomSeverityPlant13.value,
        selectedCBSDRootSymptomSeverityPlant13: singleViewPlant13Controller.selectedCBSDRootSymptomSeverityPlant13.value,
        cbsdAdditionalNotesPlant13Controller: singleViewPlant13Controller.cbsdAdditionalNotesPlant13Controller.text,
        sbnPlant13Controller: singleViewPlant13Controller.sbnPlant13Controller.text,
        msiPlant13Controller: singleViewPlant13Controller.msiPlant13Controller.text,

        // Plant14
        selectedPlant14Cultivar: singleViewPlant14Controller.selectedPlant14Cultivar.value,
        whiteflyCountChoicePlant14: singleViewPlant14Controller.whiteflyCountChoicePlant14.value,
        tnawl1Plant14Controller: singleViewPlant14Controller.tnawl1Plant14Controller.text,
        tnawl2Plant14Controller: singleViewPlant14Controller.tnawl2Plant14Controller.text,
        tnawl3Plant14Controller: singleViewPlant14Controller.tnawl3Plant14Controller.text,
        tnawl4Plant14Controller: singleViewPlant14Controller.tnawl4Plant14Controller.text,
        tnawl5Plant14Controller: singleViewPlant14Controller.tnawl5Plant14Controller.text,
        selectedCmdSymptomSeverityPlant14: singleViewPlant14Controller.selectedCmdSymptomSeverityPlant14.value,
        selectedCmdInfectionSourcePlant14: singleViewPlant14Controller.selectedCmdInfectionSourcePlant14.value,
        selectedCmdLeafSymptomLocationPlant14: singleViewPlant14Controller.selectedCmdLeafSymptomLocationPlant14.value,
        cmdSystemicityNISControllerPlant14: singleViewPlant14Controller.cmdSystemicityNISControllerPlant14.text,
        cmdSystemicityTNSControllerPlant14: singleViewPlant14Controller.cmdSystemicityTNSControllerPlant14.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant14Checked: singleViewPlant14Controller.mosaicCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant14Checked: singleViewPlant14Controller.leafDiscortionCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant14Checked: singleViewPlant14Controller.veinClearingCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant14Checked: singleViewPlant14Controller.chloroticBlotchCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant14Checked: singleViewPlant14Controller.filiformsCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant14Checked: singleViewPlant14Controller.diebackCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant14Controller: singleViewPlant14Controller.cmdAdditionalNotesPlant14Controller.text,
        selectedCBSDLeafSymptomSeverityPlant14: singleViewPlant14Controller.selectedCBSDLeafSymptomSeverityPlant14.value,
        selectCBSDLeafSymptomLocationPlant14: singleViewPlant14Controller.selectCBSDLeafSymptomLocationPlant14.value,
        selectedCBSDStemSymptomSeverityPlant14: singleViewPlant14Controller.selectedCBSDStemSymptomSeverityPlant14.value,
        selectedCBSDRootSymptomSeverityPlant14: singleViewPlant14Controller.selectedCBSDRootSymptomSeverityPlant14.value,
        cbsdAdditionalNotesPlant14Controller: singleViewPlant14Controller.cbsdAdditionalNotesPlant14Controller.text,
        sbnPlant14Controller: singleViewPlant14Controller.sbnPlant14Controller.text,
        msiPlant14Controller: singleViewPlant14Controller.msiPlant14Controller.text,

        // Plant15
        selectedPlant15Cultivar: singleViewPlant15Controller.selectedPlant15Cultivar.value,
        whiteflyCountChoicePlant15: singleViewPlant15Controller.whiteflyCountChoicePlant15.value,
        tnawl1Plant15Controller: singleViewPlant15Controller.tnawl1Plant15Controller.text,
        tnawl2Plant15Controller: singleViewPlant15Controller.tnawl2Plant15Controller.text,
        tnawl3Plant15Controller: singleViewPlant15Controller.tnawl3Plant15Controller.text,
        tnawl4Plant15Controller: singleViewPlant15Controller.tnawl4Plant15Controller.text,
        tnawl5Plant15Controller: singleViewPlant15Controller.tnawl5Plant15Controller.text,
        selectedCmdSymptomSeverityPlant15: singleViewPlant15Controller.selectedCmdSymptomSeverityPlant15.value,
        selectedCmdInfectionSourcePlant15: singleViewPlant15Controller.selectedCmdInfectionSourcePlant15.value,
        selectedCmdLeafSymptomLocationPlant15: singleViewPlant15Controller.selectedCmdLeafSymptomLocationPlant15.value,
        cmdSystemicityNISControllerPlant15: singleViewPlant15Controller.cmdSystemicityNISControllerPlant15.text,
        cmdSystemicityTNSControllerPlant15: singleViewPlant15Controller.cmdSystemicityTNSControllerPlant15.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant15Checked: singleViewPlant15Controller.mosaicCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant15Checked: singleViewPlant15Controller.leafDiscortionCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant15Checked: singleViewPlant15Controller.veinClearingCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant15Checked: singleViewPlant15Controller.chloroticBlotchCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant15Checked: singleViewPlant15Controller.filiformsCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant15Checked: singleViewPlant15Controller.diebackCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant15Controller: singleViewPlant15Controller.cmdAdditionalNotesPlant15Controller.text,
        selectedCBSDLeafSymptomSeverityPlant15: singleViewPlant15Controller.selectedCBSDLeafSymptomSeverityPlant15.value,
        selectCBSDLeafSymptomLocationPlant15: singleViewPlant15Controller.selectCBSDLeafSymptomLocationPlant15.value,
        selectedCBSDStemSymptomSeverityPlant15: singleViewPlant15Controller.selectedCBSDStemSymptomSeverityPlant15.value,
        selectedCBSDRootSymptomSeverityPlant15: singleViewPlant15Controller.selectedCBSDRootSymptomSeverityPlant15.value,
        cbsdAdditionalNotesPlant15Controller: singleViewPlant15Controller.cbsdAdditionalNotesPlant15Controller.text,
        sbnPlant15Controller: singleViewPlant15Controller.sbnPlant15Controller.text,
        msiPlant15Controller: singleViewPlant15Controller.msiPlant15Controller.text,
        // Plant16
        selectedPlant16Cultivar: singleViewPlant16Controller.selectedPlant16Cultivar.value,
        whiteflyCountChoicePlant16: singleViewPlant16Controller.whiteflyCountChoicePlant16.value,
        tnawl1Plant16Controller: singleViewPlant16Controller.tnawl1Plant16Controller.text,
        tnawl2Plant16Controller: singleViewPlant16Controller.tnawl2Plant16Controller.text,
        tnawl3Plant16Controller: singleViewPlant16Controller.tnawl3Plant16Controller.text,
        tnawl4Plant16Controller: singleViewPlant16Controller.tnawl4Plant16Controller.text,
        tnawl5Plant16Controller: singleViewPlant16Controller.tnawl5Plant16Controller.text,
        selectedCmdSymptomSeverityPlant16: singleViewPlant16Controller.selectedCmdSymptomSeverityPlant16.value,
        selectedCmdInfectionSourcePlant16: singleViewPlant16Controller.selectedCmdInfectionSourcePlant16.value,
        selectedCmdLeafSymptomLocationPlant16: singleViewPlant16Controller.selectedCmdLeafSymptomLocationPlant16.value,
        cmdSystemicityNISControllerPlant16: singleViewPlant16Controller.cmdSystemicityNISControllerPlant16.text,
        cmdSystemicityTNSControllerPlant16: singleViewPlant16Controller.cmdSystemicityTNSControllerPlant16.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant16Checked: singleViewPlant16Controller.mosaicCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant16Checked: singleViewPlant16Controller.leafDiscortionCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant16Checked: singleViewPlant16Controller.veinClearingCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant16Checked: singleViewPlant16Controller.chloroticBlotchCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant16Checked: singleViewPlant16Controller.filiformsCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant16Checked: singleViewPlant16Controller.diebackCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant16Controller: singleViewPlant16Controller.cmdAdditionalNotesPlant16Controller.text,
        selectedCBSDLeafSymptomSeverityPlant16: singleViewPlant16Controller.selectedCBSDLeafSymptomSeverityPlant16.value,
        selectCBSDLeafSymptomLocationPlant16: singleViewPlant16Controller.selectCBSDLeafSymptomLocationPlant16.value,
        selectedCBSDStemSymptomSeverityPlant16: singleViewPlant16Controller.selectedCBSDStemSymptomSeverityPlant16.value,
        selectedCBSDRootSymptomSeverityPlant16: singleViewPlant16Controller.selectedCBSDRootSymptomSeverityPlant16.value,
        cbsdAdditionalNotesPlant16Controller: singleViewPlant16Controller.cbsdAdditionalNotesPlant16Controller.text,
        sbnPlant16Controller: singleViewPlant16Controller.sbnPlant16Controller.text,
        msiPlant16Controller: singleViewPlant16Controller.msiPlant16Controller.text,

        // Plant17
        selectedPlant17Cultivar: singleViewPlant17Controller.selectedPlant17Cultivar.value,
        whiteflyCountChoicePlant17: singleViewPlant17Controller.whiteflyCountChoicePlant17.value,
        tnawl1Plant17Controller: singleViewPlant17Controller.tnawl1Plant17Controller.text,
        tnawl2Plant17Controller: singleViewPlant17Controller.tnawl2Plant17Controller.text,
        tnawl3Plant17Controller: singleViewPlant17Controller.tnawl3Plant17Controller.text,
        tnawl4Plant17Controller: singleViewPlant17Controller.tnawl4Plant17Controller.text,
        tnawl5Plant17Controller: singleViewPlant17Controller.tnawl5Plant17Controller.text,
        selectedCmdSymptomSeverityPlant17: singleViewPlant17Controller.selectedCmdSymptomSeverityPlant17.value,
        selectedCmdInfectionSourcePlant17: singleViewPlant17Controller.selectedCmdInfectionSourcePlant17.value,
        selectedCmdLeafSymptomLocationPlant17: singleViewPlant17Controller.selectedCmdLeafSymptomLocationPlant17.value,
        cmdSystemicityNISControllerPlant17: singleViewPlant17Controller.cmdSystemicityNISControllerPlant17.text,
        cmdSystemicityTNSControllerPlant17: singleViewPlant17Controller.cmdSystemicityTNSControllerPlant17.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant17Checked: singleViewPlant17Controller.mosaicCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant17Checked: singleViewPlant17Controller.leafDiscortionCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant17Checked: singleViewPlant17Controller.veinClearingCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant17Checked: singleViewPlant17Controller.chloroticBlotchCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant17Checked: singleViewPlant17Controller.filiformsCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant17Checked: singleViewPlant17Controller.diebackCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant17Controller: singleViewPlant17Controller.cmdAdditionalNotesPlant17Controller.text,
        selectedCBSDLeafSymptomSeverityPlant17: singleViewPlant17Controller.selectedCBSDLeafSymptomSeverityPlant17.value,
        selectCBSDLeafSymptomLocationPlant17: singleViewPlant17Controller.selectCBSDLeafSymptomLocationPlant17.value,
        selectedCBSDStemSymptomSeverityPlant17: singleViewPlant17Controller.selectedCBSDStemSymptomSeverityPlant17.value,
        selectedCBSDRootSymptomSeverityPlant17: singleViewPlant17Controller.selectedCBSDRootSymptomSeverityPlant17.value,
        cbsdAdditionalNotesPlant17Controller: singleViewPlant17Controller.cbsdAdditionalNotesPlant17Controller.text,
        sbnPlant17Controller: singleViewPlant17Controller.sbnPlant17Controller.text,
        msiPlant17Controller: singleViewPlant17Controller.msiPlant17Controller.text,

        // Plant18
        selectedPlant18Cultivar: singleViewPlant18Controller.selectedPlant18Cultivar.value,
        whiteflyCountChoicePlant18: singleViewPlant18Controller.whiteflyCountChoicePlant18.value,
        tnawl1Plant18Controller: singleViewPlant18Controller.tnawl1Plant18Controller.text,
        tnawl2Plant18Controller: singleViewPlant18Controller.tnawl2Plant18Controller.text,
        tnawl3Plant18Controller: singleViewPlant18Controller.tnawl3Plant18Controller.text,
        tnawl4Plant18Controller: singleViewPlant18Controller.tnawl4Plant18Controller.text,
        tnawl5Plant18Controller: singleViewPlant18Controller.tnawl5Plant18Controller.text,
        selectedCmdSymptomSeverityPlant18: singleViewPlant18Controller.selectedCmdSymptomSeverityPlant18.value,
        selectedCmdInfectionSourcePlant18: singleViewPlant18Controller.selectedCmdInfectionSourcePlant18.value,
        selectedCmdLeafSymptomLocationPlant18: singleViewPlant18Controller.selectedCmdLeafSymptomLocationPlant18.value,
        cmdSystemicityNISControllerPlant18: singleViewPlant18Controller.cmdSystemicityNISControllerPlant18.text,
        cmdSystemicityTNSControllerPlant18: singleViewPlant18Controller.cmdSystemicityTNSControllerPlant18.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant18Checked: singleViewPlant18Controller.mosaicCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant18Checked: singleViewPlant18Controller.leafDiscortionCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant18Checked: singleViewPlant18Controller.veinClearingCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant18Checked: singleViewPlant18Controller.chloroticBlotchCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant18Checked: singleViewPlant18Controller.filiformsCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant18Checked: singleViewPlant18Controller.diebackCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant18Controller: singleViewPlant18Controller.cmdAdditionalNotesPlant18Controller.text,
        selectedCBSDLeafSymptomSeverityPlant18: singleViewPlant18Controller.selectedCBSDLeafSymptomSeverityPlant18.value,
        selectCBSDLeafSymptomLocationPlant18: singleViewPlant18Controller.selectCBSDLeafSymptomLocationPlant18.value,
        selectedCBSDStemSymptomSeverityPlant18: singleViewPlant18Controller.selectedCBSDStemSymptomSeverityPlant18.value,
        selectedCBSDRootSymptomSeverityPlant18: singleViewPlant18Controller.selectedCBSDRootSymptomSeverityPlant18.value,
        cbsdAdditionalNotesPlant18Controller: singleViewPlant18Controller.cbsdAdditionalNotesPlant18Controller.text,
        sbnPlant18Controller: singleViewPlant18Controller.sbnPlant18Controller.text,
        msiPlant18Controller: singleViewPlant18Controller.msiPlant18Controller.text,

        // Plant18
        selectedPlant19Cultivar: singleViewPlant19Controller.selectedPlant19Cultivar.value,
        whiteflyCountChoicePlant19: singleViewPlant19Controller.whiteflyCountChoicePlant19.value,
        tnawl1Plant19Controller: singleViewPlant19Controller.tnawl1Plant19Controller.text,
        tnawl2Plant19Controller: singleViewPlant19Controller.tnawl2Plant19Controller.text,
        tnawl3Plant19Controller: singleViewPlant19Controller.tnawl3Plant19Controller.text,
        tnawl4Plant19Controller: singleViewPlant19Controller.tnawl4Plant19Controller.text,
        tnawl5Plant19Controller: singleViewPlant19Controller.tnawl5Plant19Controller.text,
        selectedCmdSymptomSeverityPlant19: singleViewPlant19Controller.selectedCmdSymptomSeverityPlant19.value,
        selectedCmdInfectionSourcePlant19: singleViewPlant19Controller.selectedCmdInfectionSourcePlant19.value,
        selectedCmdLeafSymptomLocationPlant19: singleViewPlant19Controller.selectedCmdLeafSymptomLocationPlant19.value,
        cmdSystemicityNISControllerPlant19: singleViewPlant19Controller.cmdSystemicityNISControllerPlant19.text,
        cmdSystemicityTNSControllerPlant19: singleViewPlant19Controller.cmdSystemicityTNSControllerPlant19.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant19Checked: singleViewPlant19Controller.mosaicCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant19Checked: singleViewPlant19Controller.leafDiscortionCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant19Checked: singleViewPlant19Controller.veinClearingCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant19Checked: singleViewPlant19Controller.chloroticBlotchCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant19Checked: singleViewPlant19Controller.filiformsCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant19Checked: singleViewPlant19Controller.diebackCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant19Controller: singleViewPlant19Controller.cmdAdditionalNotesPlant19Controller.text,
        selectedCBSDLeafSymptomSeverityPlant19: singleViewPlant19Controller.selectedCBSDLeafSymptomSeverityPlant19.value,
        selectCBSDLeafSymptomLocationPlant19: singleViewPlant19Controller.selectCBSDLeafSymptomLocationPlant19.value,
        selectedCBSDStemSymptomSeverityPlant19: singleViewPlant19Controller.selectedCBSDStemSymptomSeverityPlant19.value,
        selectedCBSDRootSymptomSeverityPlant19: singleViewPlant19Controller.selectedCBSDRootSymptomSeverityPlant19.value,
        cbsdAdditionalNotesPlant19Controller: singleViewPlant19Controller.cbsdAdditionalNotesPlant19Controller.text,
        sbnPlant19Controller: singleViewPlant19Controller.sbnPlant19Controller.text,
        msiPlant19Controller: singleViewPlant19Controller.msiPlant19Controller.text,

        // Plant20
        selectedPlant20Cultivar: singleViewPlant20Controller.selectedPlant20Cultivar.value,
        whiteflyCountChoicePlant20: singleViewPlant20Controller.whiteflyCountChoicePlant20.value,
        tnawl1Plant20Controller: singleViewPlant20Controller.tnawl1Plant20Controller.text,
        tnawl2Plant20Controller: singleViewPlant20Controller.tnawl2Plant20Controller.text,
        tnawl3Plant20Controller: singleViewPlant20Controller.tnawl3Plant20Controller.text,
        tnawl4Plant20Controller: singleViewPlant20Controller.tnawl4Plant20Controller.text,
        tnawl5Plant20Controller: singleViewPlant20Controller.tnawl5Plant20Controller.text,
        selectedCmdSymptomSeverityPlant20: singleViewPlant20Controller.selectedCmdSymptomSeverityPlant20.value,
        selectedCmdInfectionSourcePlant20: singleViewPlant20Controller.selectedCmdInfectionSourcePlant20.value,
        selectedCmdLeafSymptomLocationPlant20: singleViewPlant20Controller.selectedCmdLeafSymptomLocationPlant20.value,
        cmdSystemicityNISControllerPlant20: singleViewPlant20Controller.cmdSystemicityNISControllerPlant20.text,
        cmdSystemicityTNSControllerPlant20: singleViewPlant20Controller.cmdSystemicityTNSControllerPlant20.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant20Checked: singleViewPlant20Controller.mosaicCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant20Checked: singleViewPlant20Controller.leafDiscortionCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant20Checked: singleViewPlant20Controller.veinClearingCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant20Checked: singleViewPlant20Controller.chloroticBlotchCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant20Checked: singleViewPlant20Controller.filiformsCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant20Checked: singleViewPlant20Controller.diebackCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant20Controller: singleViewPlant20Controller.cmdAdditionalNotesPlant20Controller.text,
        selectedCBSDLeafSymptomSeverityPlant20: singleViewPlant20Controller.selectedCBSDLeafSymptomSeverityPlant20.value,
        selectCBSDLeafSymptomLocationPlant20: singleViewPlant20Controller.selectCBSDLeafSymptomLocationPlant20.value,
        selectedCBSDStemSymptomSeverityPlant20: singleViewPlant20Controller.selectedCBSDStemSymptomSeverityPlant20.value,
        selectedCBSDRootSymptomSeverityPlant20: singleViewPlant20Controller.selectedCBSDRootSymptomSeverityPlant20.value,
        cbsdAdditionalNotesPlant20Controller: singleViewPlant20Controller.cbsdAdditionalNotesPlant20Controller.text,
        sbnPlant20Controller: singleViewPlant20Controller.sbnPlant20Controller.text,
        msiPlant20Controller: singleViewPlant20Controller.msiPlant20Controller.text,

        // Plant21
        selectedPlant21Cultivar: singleViewPlant21Controller.selectedPlant21Cultivar.value,
        whiteflyCountChoicePlant21: singleViewPlant21Controller.whiteflyCountChoicePlant21.value,
        tnawl1Plant21Controller: singleViewPlant21Controller.tnawl1Plant21Controller.text,
        tnawl2Plant21Controller: singleViewPlant21Controller.tnawl2Plant21Controller.text,
        tnawl3Plant21Controller: singleViewPlant21Controller.tnawl3Plant21Controller.text,
        tnawl4Plant21Controller: singleViewPlant21Controller.tnawl4Plant21Controller.text,
        tnawl5Plant21Controller: singleViewPlant21Controller.tnawl5Plant21Controller.text,
        selectedCmdSymptomSeverityPlant21: singleViewPlant21Controller.selectedCmdSymptomSeverityPlant21.value,
        selectedCmdInfectionSourcePlant21: singleViewPlant21Controller.selectedCmdInfectionSourcePlant21.value,
        selectedCmdLeafSymptomLocationPlant21: singleViewPlant21Controller.selectedCmdLeafSymptomLocationPlant21.value,
        cmdSystemicityNISControllerPlant21: singleViewPlant21Controller.cmdSystemicityNISControllerPlant21.text,
        cmdSystemicityTNSControllerPlant21: singleViewPlant21Controller.cmdSystemicityTNSControllerPlant21.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant21Checked: singleViewPlant21Controller.mosaicCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant21Checked: singleViewPlant21Controller.leafDiscortionCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant21Checked: singleViewPlant21Controller.veinClearingCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant21Checked: singleViewPlant21Controller.chloroticBlotchCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant21Checked: singleViewPlant21Controller.filiformsCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant21Checked: singleViewPlant21Controller.diebackCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant21Controller: singleViewPlant21Controller.cmdAdditionalNotesPlant21Controller.text,
        selectedCBSDLeafSymptomSeverityPlant21: singleViewPlant21Controller.selectedCBSDLeafSymptomSeverityPlant21.value,
        selectCBSDLeafSymptomLocationPlant21: singleViewPlant21Controller.selectCBSDLeafSymptomLocationPlant21.value,
        selectedCBSDStemSymptomSeverityPlant21: singleViewPlant21Controller.selectedCBSDStemSymptomSeverityPlant21.value,
        selectedCBSDRootSymptomSeverityPlant21: singleViewPlant21Controller.selectedCBSDRootSymptomSeverityPlant21.value,
        cbsdAdditionalNotesPlant21Controller: singleViewPlant21Controller.cbsdAdditionalNotesPlant21Controller.text,
        sbnPlant21Controller: singleViewPlant21Controller.sbnPlant21Controller.text,
        msiPlant21Controller: singleViewPlant21Controller.msiPlant21Controller.text,

        // Plant22
        selectedPlant22Cultivar: singleViewPlant22Controller.selectedPlant22Cultivar.value,
        whiteflyCountChoicePlant22: singleViewPlant22Controller.whiteflyCountChoicePlant22.value,
        tnawl1Plant22Controller: singleViewPlant22Controller.tnawl1Plant22Controller.text,
        tnawl2Plant22Controller: singleViewPlant22Controller.tnawl2Plant22Controller.text,
        tnawl3Plant22Controller: singleViewPlant22Controller.tnawl3Plant22Controller.text,
        tnawl4Plant22Controller: singleViewPlant22Controller.tnawl4Plant22Controller.text,
        tnawl5Plant22Controller: singleViewPlant22Controller.tnawl5Plant22Controller.text,
        selectedCmdSymptomSeverityPlant22: singleViewPlant22Controller.selectedCmdSymptomSeverityPlant22.value,
        selectedCmdInfectionSourcePlant22: singleViewPlant22Controller.selectedCmdInfectionSourcePlant22.value,
        selectedCmdLeafSymptomLocationPlant22: singleViewPlant22Controller.selectedCmdLeafSymptomLocationPlant22.value,
        cmdSystemicityNISControllerPlant22: singleViewPlant22Controller.cmdSystemicityNISControllerPlant22.text,
        cmdSystemicityTNSControllerPlant22: singleViewPlant22Controller.cmdSystemicityTNSControllerPlant22.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant22Checked: singleViewPlant22Controller.mosaicCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant22Checked: singleViewPlant22Controller.leafDiscortionCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant22Checked: singleViewPlant22Controller.veinClearingCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant22Checked: singleViewPlant22Controller.chloroticBlotchCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant22Checked: singleViewPlant22Controller.filiformsCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant22Checked: singleViewPlant22Controller.diebackCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant22Controller: singleViewPlant22Controller.cmdAdditionalNotesPlant22Controller.text,
        selectedCBSDLeafSymptomSeverityPlant22: singleViewPlant22Controller.selectedCBSDLeafSymptomSeverityPlant22.value,
        selectCBSDLeafSymptomLocationPlant22: singleViewPlant22Controller.selectCBSDLeafSymptomLocationPlant22.value,
        selectedCBSDStemSymptomSeverityPlant22: singleViewPlant22Controller.selectedCBSDStemSymptomSeverityPlant22.value,
        selectedCBSDRootSymptomSeverityPlant22: singleViewPlant22Controller.selectedCBSDRootSymptomSeverityPlant22.value,
        cbsdAdditionalNotesPlant22Controller: singleViewPlant22Controller.cbsdAdditionalNotesPlant22Controller.text,
        sbnPlant22Controller: singleViewPlant22Controller.sbnPlant22Controller.text,
        msiPlant22Controller: singleViewPlant22Controller.msiPlant22Controller.text,

        // Plant23
        selectedPlant23Cultivar: singleViewPlant23Controller.selectedPlant23Cultivar.value,
        whiteflyCountChoicePlant23: singleViewPlant23Controller.whiteflyCountChoicePlant23.value,
        tnawl1Plant23Controller: singleViewPlant23Controller.tnawl1Plant23Controller.text,
        tnawl2Plant23Controller: singleViewPlant23Controller.tnawl2Plant23Controller.text,
        tnawl3Plant23Controller: singleViewPlant23Controller.tnawl3Plant23Controller.text,
        tnawl4Plant23Controller: singleViewPlant23Controller.tnawl4Plant23Controller.text,
        tnawl5Plant23Controller: singleViewPlant23Controller.tnawl5Plant23Controller.text,
        selectedCmdSymptomSeverityPlant23: singleViewPlant23Controller.selectedCmdSymptomSeverityPlant23.value,
        selectedCmdInfectionSourcePlant23: singleViewPlant23Controller.selectedCmdInfectionSourcePlant23.value,
        selectedCmdLeafSymptomLocationPlant23: singleViewPlant23Controller.selectedCmdLeafSymptomLocationPlant23.value,
        cmdSystemicityNISControllerPlant23: singleViewPlant23Controller.cmdSystemicityNISControllerPlant23.text,
        cmdSystemicityTNSControllerPlant23: singleViewPlant23Controller.cmdSystemicityTNSControllerPlant23.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant23Checked: singleViewPlant23Controller.mosaicCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant23Checked: singleViewPlant23Controller.leafDiscortionCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant23Checked: singleViewPlant23Controller.veinClearingCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant23Checked: singleViewPlant23Controller.chloroticBlotchCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant23Checked: singleViewPlant23Controller.filiformsCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant23Checked: singleViewPlant23Controller.diebackCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant23Controller: singleViewPlant23Controller.cmdAdditionalNotesPlant23Controller.text,
        selectedCBSDLeafSymptomSeverityPlant23: singleViewPlant23Controller.selectedCBSDLeafSymptomSeverityPlant23.value,
        selectCBSDLeafSymptomLocationPlant23: singleViewPlant23Controller.selectCBSDLeafSymptomLocationPlant23.value,
        selectedCBSDStemSymptomSeverityPlant23: singleViewPlant23Controller.selectedCBSDStemSymptomSeverityPlant23.value,
        selectedCBSDRootSymptomSeverityPlant23: singleViewPlant23Controller.selectedCBSDRootSymptomSeverityPlant23.value,
        cbsdAdditionalNotesPlant23Controller: singleViewPlant23Controller.cbsdAdditionalNotesPlant23Controller.text,
        sbnPlant23Controller: singleViewPlant23Controller.sbnPlant23Controller.text,
        msiPlant23Controller: singleViewPlant23Controller.msiPlant23Controller.text,

        // Plant24
        selectedPlant24Cultivar: singleViewPlant24Controller.selectedPlant24Cultivar.value,
        whiteflyCountChoicePlant24: singleViewPlant24Controller.whiteflyCountChoicePlant24.value,
        tnawl1Plant24Controller: singleViewPlant24Controller.tnawl1Plant24Controller.text,
        tnawl2Plant24Controller: singleViewPlant24Controller.tnawl2Plant24Controller.text,
        tnawl3Plant24Controller: singleViewPlant24Controller.tnawl3Plant24Controller.text,
        tnawl4Plant24Controller: singleViewPlant24Controller.tnawl4Plant24Controller.text,
        tnawl5Plant24Controller: singleViewPlant24Controller.tnawl5Plant24Controller.text,
        selectedCmdSymptomSeverityPlant24: singleViewPlant24Controller.selectedCmdSymptomSeverityPlant24.value,
        selectedCmdInfectionSourcePlant24: singleViewPlant24Controller.selectedCmdInfectionSourcePlant24.value,
        selectedCmdLeafSymptomLocationPlant24: singleViewPlant24Controller.selectedCmdLeafSymptomLocationPlant24.value,
        cmdSystemicityNISControllerPlant24: singleViewPlant24Controller.cmdSystemicityNISControllerPlant24.text,
        cmdSystemicityTNSControllerPlant24: singleViewPlant24Controller.cmdSystemicityTNSControllerPlant24.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant24Checked: singleViewPlant24Controller.mosaicCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant24Checked: singleViewPlant24Controller.leafDiscortionCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant24Checked: singleViewPlant24Controller.veinClearingCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant24Checked: singleViewPlant24Controller.chloroticBlotchCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant24Checked: singleViewPlant24Controller.filiformsCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant24Checked: singleViewPlant24Controller.diebackCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant24Controller: singleViewPlant24Controller.cmdAdditionalNotesPlant24Controller.text,
        selectedCBSDLeafSymptomSeverityPlant24: singleViewPlant24Controller.selectedCBSDLeafSymptomSeverityPlant24.value,
        selectCBSDLeafSymptomLocationPlant24: singleViewPlant24Controller.selectCBSDLeafSymptomLocationPlant24.value,
        selectedCBSDStemSymptomSeverityPlant24: singleViewPlant24Controller.selectedCBSDStemSymptomSeverityPlant24.value,
        selectedCBSDRootSymptomSeverityPlant24: singleViewPlant24Controller.selectedCBSDRootSymptomSeverityPlant24.value,
        cbsdAdditionalNotesPlant24Controller: singleViewPlant24Controller.cbsdAdditionalNotesPlant24Controller.text,
        sbnPlant24Controller: singleViewPlant24Controller.sbnPlant24Controller.text,
        msiPlant24Controller: singleViewPlant24Controller.msiPlant24Controller.text,

        // Plant25
        selectedPlant25Cultivar: singleViewPlant25Controller.selectedPlant25Cultivar.value,
        whiteflyCountChoicePlant25: singleViewPlant25Controller.whiteflyCountChoicePlant25.value,
        tnawl1Plant25Controller: singleViewPlant25Controller.tnawl1Plant25Controller.text,
        tnawl2Plant25Controller: singleViewPlant25Controller.tnawl2Plant25Controller.text,
        tnawl3Plant25Controller: singleViewPlant25Controller.tnawl3Plant25Controller.text,
        tnawl4Plant25Controller: singleViewPlant25Controller.tnawl4Plant25Controller.text,
        tnawl5Plant25Controller: singleViewPlant25Controller.tnawl5Plant25Controller.text,
        selectedCmdSymptomSeverityPlant25: singleViewPlant25Controller.selectedCmdSymptomSeverityPlant25.value,
        selectedCmdInfectionSourcePlant25: singleViewPlant25Controller.selectedCmdInfectionSourcePlant25.value,
        selectedCmdLeafSymptomLocationPlant25: singleViewPlant25Controller.selectedCmdLeafSymptomLocationPlant25.value,
        cmdSystemicityNISControllerPlant25: singleViewPlant25Controller.cmdSystemicityNISControllerPlant25.text,
        cmdSystemicityTNSControllerPlant25: singleViewPlant25Controller.cmdSystemicityTNSControllerPlant25.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant25Checked: singleViewPlant25Controller.mosaicCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant25Checked: singleViewPlant25Controller.leafDiscortionCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant25Checked: singleViewPlant25Controller.veinClearingCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant25Checked: singleViewPlant25Controller.chloroticBlotchCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant25Checked: singleViewPlant25Controller.filiformsCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant25Checked: singleViewPlant25Controller.diebackCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant25Controller: singleViewPlant25Controller.cmdAdditionalNotesPlant25Controller.text,
        selectedCBSDLeafSymptomSeverityPlant25: singleViewPlant25Controller.selectedCBSDLeafSymptomSeverityPlant25.value,
        selectCBSDLeafSymptomLocationPlant25: singleViewPlant25Controller.selectCBSDLeafSymptomLocationPlant25.value,
        selectedCBSDStemSymptomSeverityPlant25: singleViewPlant25Controller.selectedCBSDStemSymptomSeverityPlant25.value,
        selectedCBSDRootSymptomSeverityPlant25: singleViewPlant25Controller.selectedCBSDRootSymptomSeverityPlant25.value,
        cbsdAdditionalNotesPlant25Controller: singleViewPlant25Controller.cbsdAdditionalNotesPlant25Controller.text,
        sbnPlant25Controller: singleViewPlant25Controller.sbnPlant25Controller.text,
        msiPlant25Controller: singleViewPlant25Controller.msiPlant25Controller.text,

        // Plant26
        selectedPlant26Cultivar: singleViewPlant26Controller.selectedPlant26Cultivar.value,
        whiteflyCountChoicePlant26: singleViewPlant26Controller.whiteflyCountChoicePlant26.value,
        tnawl1Plant26Controller: singleViewPlant26Controller.tnawl1Plant26Controller.text,
        tnawl2Plant26Controller: singleViewPlant26Controller.tnawl2Plant26Controller.text,
        tnawl3Plant26Controller: singleViewPlant26Controller.tnawl3Plant26Controller.text,
        tnawl4Plant26Controller: singleViewPlant26Controller.tnawl4Plant26Controller.text,
        tnawl5Plant26Controller: singleViewPlant26Controller.tnawl5Plant26Controller.text,
        selectedCmdSymptomSeverityPlant26: singleViewPlant26Controller.selectedCmdSymptomSeverityPlant26.value,
        selectedCmdInfectionSourcePlant26: singleViewPlant26Controller.selectedCmdInfectionSourcePlant26.value,
        selectedCmdLeafSymptomLocationPlant26: singleViewPlant26Controller.selectedCmdLeafSymptomLocationPlant26.value,
        cmdSystemicityNISControllerPlant26: singleViewPlant26Controller.cmdSystemicityNISControllerPlant26.text,
        cmdSystemicityTNSControllerPlant26: singleViewPlant26Controller.cmdSystemicityTNSControllerPlant26.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant26Checked: singleViewPlant26Controller.mosaicCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant26Checked: singleViewPlant26Controller.leafDiscortionCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant26Checked: singleViewPlant26Controller.veinClearingCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant26Checked: singleViewPlant26Controller.chloroticBlotchCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant26Checked: singleViewPlant26Controller.filiformsCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant26Checked: singleViewPlant26Controller.diebackCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant26Controller: singleViewPlant26Controller.cmdAdditionalNotesPlant26Controller.text,
        selectedCBSDLeafSymptomSeverityPlant26: singleViewPlant26Controller.selectedCBSDLeafSymptomSeverityPlant26.value,
        selectCBSDLeafSymptomLocationPlant26: singleViewPlant26Controller.selectCBSDLeafSymptomLocationPlant26.value,
        selectedCBSDStemSymptomSeverityPlant26: singleViewPlant26Controller.selectedCBSDStemSymptomSeverityPlant26.value,
        selectedCBSDRootSymptomSeverityPlant26: singleViewPlant26Controller.selectedCBSDRootSymptomSeverityPlant26.value,
        cbsdAdditionalNotesPlant26Controller: singleViewPlant26Controller.cbsdAdditionalNotesPlant26Controller.text,
        sbnPlant26Controller: singleViewPlant26Controller.sbnPlant26Controller.text,
        msiPlant26Controller: singleViewPlant26Controller.msiPlant26Controller.text,

        // Plant27
        selectedPlant27Cultivar: singleViewPlant27Controller.selectedPlant27Cultivar.value,
        whiteflyCountChoicePlant27: singleViewPlant27Controller.whiteflyCountChoicePlant27.value,
        tnawl1Plant27Controller: singleViewPlant27Controller.tnawl1Plant27Controller.text,
        tnawl2Plant27Controller: singleViewPlant27Controller.tnawl2Plant27Controller.text,
        tnawl3Plant27Controller: singleViewPlant27Controller.tnawl3Plant27Controller.text,
        tnawl4Plant27Controller: singleViewPlant27Controller.tnawl4Plant27Controller.text,
        tnawl5Plant27Controller: singleViewPlant27Controller.tnawl5Plant27Controller.text,
        selectedCmdSymptomSeverityPlant27: singleViewPlant27Controller.selectedCmdSymptomSeverityPlant27.value,
        selectedCmdInfectionSourcePlant27: singleViewPlant27Controller.selectedCmdInfectionSourcePlant27.value,
        selectedCmdLeafSymptomLocationPlant27: singleViewPlant27Controller.selectedCmdLeafSymptomLocationPlant27.value,
        cmdSystemicityNISControllerPlant27: singleViewPlant27Controller.cmdSystemicityNISControllerPlant27.text,
        cmdSystemicityTNSControllerPlant27: singleViewPlant27Controller.cmdSystemicityTNSControllerPlant27.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant27Checked: singleViewPlant27Controller.mosaicCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant27Checked: singleViewPlant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant27Checked: singleViewPlant27Controller.veinClearingCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant27Checked: singleViewPlant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant27Checked: singleViewPlant27Controller.filiformsCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant27Checked: singleViewPlant27Controller.diebackCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant27Controller: singleViewPlant27Controller.cmdAdditionalNotesPlant27Controller.text,
        selectedCBSDLeafSymptomSeverityPlant27: singleViewPlant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value,
        selectCBSDLeafSymptomLocationPlant27: singleViewPlant27Controller.selectCBSDLeafSymptomLocationPlant27.value,
        selectedCBSDStemSymptomSeverityPlant27: singleViewPlant27Controller.selectedCBSDStemSymptomSeverityPlant27.value,
        selectedCBSDRootSymptomSeverityPlant27: singleViewPlant27Controller.selectedCBSDRootSymptomSeverityPlant27.value,
        cbsdAdditionalNotesPlant27Controller: singleViewPlant27Controller.cbsdAdditionalNotesPlant27Controller.text,
        sbnPlant27Controller: singleViewPlant27Controller.sbnPlant27Controller.text,
        msiPlant27Controller: singleViewPlant27Controller.msiPlant27Controller.text,

        // Plant28
        selectedPlant28Cultivar: singleViewPlant28Controller.selectedPlant28Cultivar.value,
        whiteflyCountChoicePlant28: singleViewPlant28Controller.whiteflyCountChoicePlant28.value,
        tnawl1Plant28Controller: singleViewPlant28Controller.tnawl1Plant28Controller.text,
        tnawl2Plant28Controller: singleViewPlant28Controller.tnawl2Plant28Controller.text,
        tnawl3Plant28Controller: singleViewPlant28Controller.tnawl3Plant28Controller.text,
        tnawl4Plant28Controller: singleViewPlant28Controller.tnawl4Plant28Controller.text,
        tnawl5Plant28Controller: singleViewPlant28Controller.tnawl5Plant28Controller.text,
        selectedCmdSymptomSeverityPlant28: singleViewPlant28Controller.selectedCmdSymptomSeverityPlant28.value,
        selectedCmdInfectionSourcePlant28: singleViewPlant28Controller.selectedCmdInfectionSourcePlant28.value,
        selectedCmdLeafSymptomLocationPlant28: singleViewPlant28Controller.selectedCmdLeafSymptomLocationPlant28.value,
        cmdSystemicityNISControllerPlant28: singleViewPlant28Controller.cmdSystemicityNISControllerPlant28.text,
        cmdSystemicityTNSControllerPlant28: singleViewPlant28Controller.cmdSystemicityTNSControllerPlant28.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant28Checked: singleViewPlant28Controller.mosaicCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant28Checked: singleViewPlant28Controller.leafDiscortionCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant28Checked: singleViewPlant28Controller.veinClearingCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant28Checked: singleViewPlant28Controller.chloroticBlotchCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant28Checked: singleViewPlant28Controller.filiformsCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant28Checked: singleViewPlant28Controller.diebackCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant28Controller: singleViewPlant28Controller.cmdAdditionalNotesPlant28Controller.text,
        selectedCBSDLeafSymptomSeverityPlant28: singleViewPlant28Controller.selectedCBSDLeafSymptomSeverityPlant28.value,
        selectCBSDLeafSymptomLocationPlant28: singleViewPlant28Controller.selectCBSDLeafSymptomLocationPlant28.value,
        selectedCBSDStemSymptomSeverityPlant28: singleViewPlant28Controller.selectedCBSDStemSymptomSeverityPlant28.value,
        selectedCBSDRootSymptomSeverityPlant28: singleViewPlant28Controller.selectedCBSDRootSymptomSeverityPlant28.value,
        cbsdAdditionalNotesPlant28Controller: singleViewPlant28Controller.cbsdAdditionalNotesPlant28Controller.text,
        sbnPlant28Controller: singleViewPlant28Controller.sbnPlant28Controller.text,
        msiPlant28Controller: singleViewPlant28Controller.msiPlant28Controller.text,

        // Plant29
        selectedPlant29Cultivar: singleViewPlant29Controller.selectedPlant29Cultivar.value,
        whiteflyCountChoicePlant29: singleViewPlant29Controller.whiteflyCountChoicePlant29.value,
        tnawl1Plant29Controller: singleViewPlant29Controller.tnawl1Plant29Controller.text,
        tnawl2Plant29Controller: singleViewPlant29Controller.tnawl2Plant29Controller.text,
        tnawl3Plant29Controller: singleViewPlant29Controller.tnawl3Plant29Controller.text,
        tnawl4Plant29Controller: singleViewPlant29Controller.tnawl4Plant29Controller.text,
        tnawl5Plant29Controller: singleViewPlant29Controller.tnawl5Plant29Controller.text,
        selectedCmdSymptomSeverityPlant29: singleViewPlant29Controller.selectedCmdSymptomSeverityPlant29.value,
        selectedCmdInfectionSourcePlant29: singleViewPlant29Controller.selectedCmdInfectionSourcePlant29.value,
        selectedCmdLeafSymptomLocationPlant29: singleViewPlant29Controller.selectedCmdLeafSymptomLocationPlant29.value,
        cmdSystemicityNISControllerPlant29: singleViewPlant29Controller.cmdSystemicityNISControllerPlant29.text,
        cmdSystemicityTNSControllerPlant29: singleViewPlant29Controller.cmdSystemicityTNSControllerPlant29.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant29Checked: singleViewPlant29Controller.mosaicCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant29Checked: singleViewPlant29Controller.leafDiscortionCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant29Checked: singleViewPlant29Controller.veinClearingCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant29Checked: singleViewPlant29Controller.chloroticBlotchCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant29Checked: singleViewPlant29Controller.filiformsCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant29Checked: singleViewPlant29Controller.diebackCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant29Controller: singleViewPlant29Controller.cmdAdditionalNotesPlant29Controller.text,
        selectedCBSDLeafSymptomSeverityPlant29: singleViewPlant29Controller.selectedCBSDLeafSymptomSeverityPlant29.value,
        selectCBSDLeafSymptomLocationPlant29: singleViewPlant29Controller.selectCBSDLeafSymptomLocationPlant29.value,
        selectedCBSDStemSymptomSeverityPlant29: singleViewPlant29Controller.selectedCBSDStemSymptomSeverityPlant29.value,
        selectedCBSDRootSymptomSeverityPlant29: singleViewPlant29Controller.selectedCBSDRootSymptomSeverityPlant29.value,
        cbsdAdditionalNotesPlant29Controller: singleViewPlant29Controller.cbsdAdditionalNotesPlant29Controller.text,
        sbnPlant29Controller: singleViewPlant29Controller.sbnPlant29Controller.text,
        msiPlant29Controller: singleViewPlant29Controller.msiPlant29Controller.text,

        // Plant30
        selectedPlant30Cultivar: singleViewPlant30Controller.selectedPlant30Cultivar.value,
        whiteflyCountChoicePlant30: singleViewPlant30Controller.whiteflyCountChoicePlant30.value,
        tnawl1Plant30Controller: singleViewPlant30Controller.tnawl1Plant30Controller.text,
        tnawl2Plant30Controller: singleViewPlant30Controller.tnawl2Plant30Controller.text,
        tnawl3Plant30Controller: singleViewPlant30Controller.tnawl3Plant30Controller.text,
        tnawl4Plant30Controller: singleViewPlant30Controller.tnawl4Plant30Controller.text,
        tnawl5Plant30Controller: singleViewPlant30Controller.tnawl5Plant30Controller.text,
        selectedCmdSymptomSeverityPlant30: singleViewPlant30Controller.selectedCmdSymptomSeverityPlant30.value,
        selectedCmdInfectionSourcePlant30: singleViewPlant30Controller.selectedCmdInfectionSourcePlant30.value,
        selectedCmdLeafSymptomLocationPlant30: singleViewPlant30Controller.selectedCmdLeafSymptomLocationPlant30.value,
        cmdSystemicityNISControllerPlant30: singleViewPlant30Controller.cmdSystemicityNISControllerPlant30.text,
        cmdSystemicityTNSControllerPlant30: singleViewPlant30Controller.cmdSystemicityTNSControllerPlant30.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant30Checked: singleViewPlant30Controller.mosaicCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant30Checked: singleViewPlant30Controller.leafDiscortionCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant30Checked: singleViewPlant30Controller.veinClearingCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant30Checked: singleViewPlant30Controller.chloroticBlotchCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant30Checked: singleViewPlant30Controller.filiformsCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant30Checked: singleViewPlant30Controller.diebackCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant30Controller: singleViewPlant30Controller.cmdAdditionalNotesPlant30Controller.text,
        selectedCBSDLeafSymptomSeverityPlant30: singleViewPlant30Controller.selectedCBSDLeafSymptomSeverityPlant30.value,
        selectCBSDLeafSymptomLocationPlant30: singleViewPlant30Controller.selectCBSDLeafSymptomLocationPlant30.value,
        selectedCBSDStemSymptomSeverityPlant30: singleViewPlant30Controller.selectedCBSDStemSymptomSeverityPlant30.value,
        selectedCBSDRootSymptomSeverityPlant30: singleViewPlant30Controller.selectedCBSDRootSymptomSeverityPlant30.value,
        cbsdAdditionalNotesPlant30Controller: singleViewPlant30Controller.cbsdAdditionalNotesPlant30Controller.text,
        sbnPlant30Controller: singleViewPlant30Controller.sbnPlant30Controller.text,
        msiPlant30Controller: singleViewPlant30Controller.msiPlant30Controller.text);
    print('****************************************');
    print('pendant l\'édition de l\'objet');
    print('****************************************');
    // Ajouter à la base de données via le SurveyController
    updateSurvey(newSurvey).then((_) {
      Get.snackbar(
        'Modification',
        'Modification soumis avec succès !',
        snackPosition:
            SnackPosition.BOTTOM, // Optionnel : Afficher la notification en bas
        backgroundColor: Colors.yellow.withOpacity(0.8),
        colorText: Colors.white,
      );

      // Réinitialiser les champs après soumission
      clearAllFields();

      print("Redirection vers HOME...");
      // Get.toNamed(Routes.HOME);
      Get.offAllNamed(Routes.HOME);
    }).catchError((error) {
      Get.snackbar(
        'Erreur',
        'Impossible de soumettre le formulaire : $error',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.withOpacity(0.8),
        colorText: Colors.white,
      );

      print('Erreur lors de l\'envoi du formulaire : $error');
    });
  }

  void clearAllFields() {
    // Placez ici tout le code ci-dessus
    // Clear tous les champs liés à singleGeneralInformationController
    singleGeneralInformationController.lfssController.clear();
    singleGeneralInformationController.lfsfController.clear();
    singleGeneralInformationController.fnController.clear();
    singleGeneralInformationController.scController.clear();
    singleGeneralInformationController.spaGPSAutoController.value = '';
    singleGeneralInformationController.latGPSAutoController.value = '';
    singleGeneralInformationController.longGPSAutoController.value = '';
    singleGeneralInformationController.spaGPSAutoController.value = '';
    singleGeneralInformationController.dlaController.clear();
    singleGeneralInformationController.dloController.clear();
    singleGeneralInformationController.falGPSController.clear();
    singleGeneralInformationController.dtslfsController.clear();
    singleGeneralInformationController.ncfpslfsController.clear();
    singleGeneralInformationController.cropAgeController.clear();
    singleGeneralInformationController.dCulController.clear();
    singleGeneralInformationController.sdCulController.clear();
    singleGeneralInformationController.thdCulController.clear();
    singleGeneralInformationController.novController.clear();
    singleGeneralInformationController.afsController.clear();
    singleGeneralInformationController.ninterfieldController.clear();
// Clear les champs sélectionnés (réinitialisation des valeurs sélectionnées)
    singleGeneralInformationController.selectedOptionNorthSouth.value = null;
    singleGeneralInformationController.selectedOptionEastWest.value = null;
    singleGeneralInformationController.selectedFieldAreaUnit.value = '';
    singleGeneralInformationController.selectedFieldPlantingType.value = '';

//Plant1
// Clear tous les champs liés à singleViewPlant1Controller
    singleViewPlant1Controller.tnawl1Plant1Controller.clear();
    singleViewPlant1Controller.tnawl2Plant1Controller.clear();
    singleViewPlant1Controller.tnawl3Plant1Controller.clear();
    singleViewPlant1Controller.tnawl4Plant1Controller.clear();
    singleViewPlant1Controller.tnawl5Plant1Controller.clear();
    singleViewPlant1Controller.cmdSystemicityNISControllerPlant1.clear();
    singleViewPlant1Controller.cmdSystemicityTNSControllerPlant1.clear();
    singleViewPlant1Controller.cmdAdditionalNotesPlant1Controller.clear();
    singleViewPlant1Controller.cbsdAdditionalNotesPlant1Controller.clear();
    singleViewPlant1Controller.sbnPlant1Controller.clear();
    singleViewPlant1Controller.msiPlant1Controller.clear();
    singleViewPlant1Controller.selectedPlant1Cultivar.value = '';
    singleViewPlant1Controller.whiteflyCountChoicePlant1.value = '';
    singleViewPlant1Controller.selectedCmdSymptomSeverityPlant1.value = 0;
    singleViewPlant1Controller.selectedCmdInfectionSourcePlant1.value = '';
    singleViewPlant1Controller.selectedCmdLeafSymptomLocationPlant1.value = '';
    singleViewPlant1Controller.selectedCBSDLeafSymptomSeverityPlant1.value = 0;
    singleViewPlant1Controller.selectCBSDLeafSymptomLocationPlant1.value = '';
    singleViewPlant1Controller.selectedCBSDStemSymptomSeverityPlant1.value = 0;
    singleViewPlant1Controller.selectedCBSDRootSymptomSeverityPlant1.value = 0;
// Clear les booléens ou listes de choix
    singleViewPlant1Controller.mosaicCMDSymptomsPlant1Checked.value = false;
    singleViewPlant1Controller.leafDiscortionCMDSymptomsPlant1Checked.value =
        false;
    singleViewPlant1Controller.veinClearingCMDSymptomsPlant1Checked.value =
        false;
    singleViewPlant1Controller.chloroticBlotchCMDSymptomsPlant1Checked.value =
        false;
    singleViewPlant1Controller.filiformsCMDSymptomsPlant1Checked.value = false;
    singleViewPlant1Controller.diebackCMDSymptomsPlant1Checked.value = false;

    //Plant2
// Clear tous les champs liés à singleViewPlant2Controller
    singleViewPlant2Controller.tnawl2Plant2Controller.clear();
    singleViewPlant2Controller.tnawl2Plant2Controller.clear();
    singleViewPlant2Controller.tnawl3Plant2Controller.clear();
    singleViewPlant2Controller.tnawl4Plant2Controller.clear();
    singleViewPlant2Controller.tnawl5Plant2Controller.clear();
    singleViewPlant2Controller.cmdSystemicityNISControllerPlant2.clear();
    singleViewPlant2Controller.cmdSystemicityTNSControllerPlant2.clear();
    singleViewPlant2Controller.cmdAdditionalNotesPlant2Controller.clear();
    singleViewPlant2Controller.cbsdAdditionalNotesPlant2Controller.clear();
    singleViewPlant2Controller.sbnPlant2Controller.clear();
    singleViewPlant2Controller.msiPlant2Controller.clear();
    singleViewPlant2Controller.selectedPlant2Cultivar.value = '';
    singleViewPlant2Controller.whiteflyCountChoicePlant2.value = '';
    singleViewPlant2Controller.selectedCmdSymptomSeverityPlant2.value = 0;
    singleViewPlant2Controller.selectedCmdInfectionSourcePlant2.value = '';
    singleViewPlant2Controller.selectedCmdLeafSymptomLocationPlant2.value = '';
    singleViewPlant2Controller.selectedCBSDLeafSymptomSeverityPlant2.value = 0;
    singleViewPlant2Controller.selectCBSDLeafSymptomLocationPlant2.value = '';
    singleViewPlant2Controller.selectedCBSDStemSymptomSeverityPlant2.value = 0;
    singleViewPlant2Controller.selectedCBSDRootSymptomSeverityPlant2.value = 0;

// Clear les booléens ou listes de choix
    singleViewPlant2Controller.mosaicCMDSymptomsPlant2Checked.value = false;
    singleViewPlant2Controller.leafDiscortionCMDSymptomsPlant2Checked.value =
        false;
    singleViewPlant2Controller.veinClearingCMDSymptomsPlant2Checked.value =
        false;
    singleViewPlant2Controller.chloroticBlotchCMDSymptomsPlant2Checked.value =
        false;
    singleViewPlant2Controller.filiformsCMDSymptomsPlant2Checked.value = false;
    singleViewPlant2Controller.diebackCMDSymptomsPlant2Checked.value = false;

    //Plant3
// Clear tous les champs liés à singleViewPlant3Controller
    singleViewPlant3Controller.tnawl3Plant3Controller.clear();
    singleViewPlant3Controller.tnawl2Plant3Controller.clear();
    singleViewPlant3Controller.tnawl3Plant3Controller.clear();
    singleViewPlant3Controller.tnawl4Plant3Controller.clear();
    singleViewPlant3Controller.tnawl5Plant3Controller.clear();
    singleViewPlant3Controller.cmdSystemicityNISControllerPlant3.clear();
    singleViewPlant3Controller.cmdSystemicityTNSControllerPlant3.clear();
    singleViewPlant3Controller.cmdAdditionalNotesPlant3Controller.clear();
    singleViewPlant3Controller.cbsdAdditionalNotesPlant3Controller.clear();
    singleViewPlant3Controller.sbnPlant3Controller.clear();
    singleViewPlant3Controller.msiPlant3Controller.clear();
    singleViewPlant3Controller.selectedPlant3Cultivar.value = '';
    singleViewPlant3Controller.whiteflyCountChoicePlant3.value = '';
    singleViewPlant3Controller.selectedCmdSymptomSeverityPlant3.value = 0;
    singleViewPlant3Controller.selectedCmdInfectionSourcePlant3.value = '';
    singleViewPlant3Controller.selectedCmdLeafSymptomLocationPlant3.value = '';
    singleViewPlant3Controller.selectedCBSDLeafSymptomSeverityPlant3.value = 0;
    singleViewPlant3Controller.selectCBSDLeafSymptomLocationPlant3.value = '';
    singleViewPlant3Controller.selectedCBSDStemSymptomSeverityPlant3.value = 0;
    singleViewPlant3Controller.selectedCBSDRootSymptomSeverityPlant3.value = 0;
// Clear les booléens ou listes de choix
    singleViewPlant3Controller.mosaicCMDSymptomsPlant3Checked.value = false;
    singleViewPlant3Controller.leafDiscortionCMDSymptomsPlant3Checked.value =
        false;
    singleViewPlant3Controller.veinClearingCMDSymptomsPlant3Checked.value =
        false;
    singleViewPlant3Controller.chloroticBlotchCMDSymptomsPlant3Checked.value =
        false;
    singleViewPlant3Controller.filiformsCMDSymptomsPlant3Checked.value = false;
    singleViewPlant3Controller.diebackCMDSymptomsPlant3Checked.value = false;

    //Plant4
// Clear tous les champs liés à singleViewPlant4Controller
    singleViewPlant4Controller.tnawl4Plant4Controller.clear();
    singleViewPlant4Controller.tnawl2Plant4Controller.clear();
    singleViewPlant4Controller.tnawl3Plant4Controller.clear();
    singleViewPlant4Controller.tnawl4Plant4Controller.clear();
    singleViewPlant4Controller.tnawl5Plant4Controller.clear();
    singleViewPlant4Controller.cmdSystemicityNISControllerPlant4.clear();
    singleViewPlant4Controller.cmdSystemicityTNSControllerPlant4.clear();
    singleViewPlant4Controller.cmdAdditionalNotesPlant4Controller.clear();
    singleViewPlant4Controller.cbsdAdditionalNotesPlant4Controller.clear();
    singleViewPlant4Controller.sbnPlant4Controller.clear();
    singleViewPlant4Controller.msiPlant4Controller.clear();
    singleViewPlant4Controller.selectedPlant4Cultivar.value = '';
    singleViewPlant4Controller.whiteflyCountChoicePlant4.value = '';
    singleViewPlant4Controller.selectedCmdSymptomSeverityPlant4.value = 0;
    singleViewPlant4Controller.selectedCmdInfectionSourcePlant4.value = '';
    singleViewPlant4Controller.selectedCmdLeafSymptomLocationPlant4.value = '';
    singleViewPlant4Controller.selectedCBSDLeafSymptomSeverityPlant4.value = 0;
    singleViewPlant4Controller.selectCBSDLeafSymptomLocationPlant4.value = '';
    singleViewPlant4Controller.selectedCBSDStemSymptomSeverityPlant4.value = 0;
    singleViewPlant4Controller.selectedCBSDRootSymptomSeverityPlant4.value = 0;
// Clear les booléens ou listes de choix
    singleViewPlant4Controller.mosaicCMDSymptomsPlant4Checked.value = false;
    singleViewPlant4Controller.leafDiscortionCMDSymptomsPlant4Checked.value =
        false;
    singleViewPlant4Controller.veinClearingCMDSymptomsPlant4Checked.value =
        false;
    singleViewPlant4Controller.chloroticBlotchCMDSymptomsPlant4Checked.value =
        false;
    singleViewPlant4Controller.filiformsCMDSymptomsPlant4Checked.value = false;
    singleViewPlant4Controller.diebackCMDSymptomsPlant4Checked.value = false;

    //Plant5
// Clear tous les champs liés à singleViewPlant5Controller
    singleViewPlant5Controller.tnawl5Plant5Controller.clear();
    singleViewPlant5Controller.tnawl2Plant5Controller.clear();
    singleViewPlant5Controller.tnawl3Plant5Controller.clear();
    singleViewPlant5Controller.tnawl4Plant5Controller.clear();
    singleViewPlant5Controller.tnawl5Plant5Controller.clear();
    singleViewPlant5Controller.cmdSystemicityNISControllerPlant5.clear();
    singleViewPlant5Controller.cmdSystemicityTNSControllerPlant5.clear();
    singleViewPlant5Controller.cmdAdditionalNotesPlant5Controller.clear();
    singleViewPlant5Controller.cbsdAdditionalNotesPlant5Controller.clear();
    singleViewPlant5Controller.sbnPlant5Controller.clear();
    singleViewPlant5Controller.msiPlant5Controller.clear();
    singleViewPlant5Controller.selectedPlant5Cultivar.value = '';
    singleViewPlant5Controller.whiteflyCountChoicePlant5.value = '';
    singleViewPlant5Controller.selectedCmdSymptomSeverityPlant5.value = 0;
    singleViewPlant5Controller.selectedCmdInfectionSourcePlant5.value = '';
    singleViewPlant5Controller.selectedCmdLeafSymptomLocationPlant5.value = '';
    singleViewPlant5Controller.selectedCBSDLeafSymptomSeverityPlant5.value = 0;
    singleViewPlant5Controller.selectCBSDLeafSymptomLocationPlant5.value = '';
    singleViewPlant5Controller.selectedCBSDStemSymptomSeverityPlant5.value = 0;
    singleViewPlant5Controller.selectedCBSDRootSymptomSeverityPlant5.value = 0;
// Clear les booléens ou listes de choix
    singleViewPlant5Controller.mosaicCMDSymptomsPlant5Checked.value = false;
    singleViewPlant5Controller.leafDiscortionCMDSymptomsPlant5Checked.value =
        false;
    singleViewPlant5Controller.veinClearingCMDSymptomsPlant5Checked.value =
        false;
    singleViewPlant5Controller.chloroticBlotchCMDSymptomsPlant5Checked.value =
        false;
    singleViewPlant5Controller.filiformsCMDSymptomsPlant5Checked.value = false;
    singleViewPlant5Controller.diebackCMDSymptomsPlant5Checked.value = false;

    //Plant6
// Clear tous les champs liés à singleViewPlant6Controller
    singleViewPlant6Controller.tnawl1Plant6Controller.clear();
    singleViewPlant6Controller.tnawl2Plant6Controller.clear();
    singleViewPlant6Controller.tnawl3Plant6Controller.clear();
    singleViewPlant6Controller.tnawl4Plant6Controller.clear();
    singleViewPlant6Controller.tnawl5Plant6Controller.clear();
    singleViewPlant6Controller.cmdSystemicityNISControllerPlant6.clear();
    singleViewPlant6Controller.cmdSystemicityTNSControllerPlant6.clear();
    singleViewPlant6Controller.cmdAdditionalNotesPlant6Controller.clear();
    singleViewPlant6Controller.cbsdAdditionalNotesPlant6Controller.clear();
    singleViewPlant6Controller.sbnPlant6Controller.clear();
    singleViewPlant6Controller.msiPlant6Controller.clear();
    singleViewPlant6Controller.selectedPlant6Cultivar.value = '';
    singleViewPlant6Controller.whiteflyCountChoicePlant6.value = '';
    singleViewPlant6Controller.selectedCmdSymptomSeverityPlant6.value = 0;
    singleViewPlant6Controller.selectedCmdInfectionSourcePlant6.value = '';
    singleViewPlant6Controller.selectedCmdLeafSymptomLocationPlant6.value = '';
    singleViewPlant6Controller.selectedCBSDLeafSymptomSeverityPlant6.value = 0;
    singleViewPlant6Controller.selectCBSDLeafSymptomLocationPlant6.value = '';
    singleViewPlant6Controller.selectedCBSDStemSymptomSeverityPlant6.value = 0;
    singleViewPlant6Controller.selectedCBSDRootSymptomSeverityPlant6.value = 0;
// Clear les booléens ou listes de choix
    singleViewPlant6Controller.mosaicCMDSymptomsPlant6Checked.value = false;
    singleViewPlant6Controller.leafDiscortionCMDSymptomsPlant6Checked.value =
        false;
    singleViewPlant6Controller.veinClearingCMDSymptomsPlant6Checked.value =
        false;
    singleViewPlant6Controller.chloroticBlotchCMDSymptomsPlant6Checked.value =
        false;
    singleViewPlant6Controller.filiformsCMDSymptomsPlant6Checked.value = false;
    singleViewPlant6Controller.diebackCMDSymptomsPlant6Checked.value = false;

    //Plant7
// Clear tous les champs liés à singleViewPlant7Controller
    singleViewPlant7Controller.tnawl1Plant7Controller.clear();
    singleViewPlant7Controller.tnawl2Plant7Controller.clear();
    singleViewPlant7Controller.tnawl3Plant7Controller.clear();
    singleViewPlant7Controller.tnawl4Plant7Controller.clear();
    singleViewPlant7Controller.tnawl5Plant7Controller.clear();
    singleViewPlant7Controller.cmdSystemicityNISControllerPlant7.clear();
    singleViewPlant7Controller.cmdSystemicityTNSControllerPlant7.clear();
    singleViewPlant7Controller.cmdAdditionalNotesPlant7Controller.clear();
    singleViewPlant7Controller.cbsdAdditionalNotesPlant7Controller.clear();
    singleViewPlant7Controller.sbnPlant7Controller.clear();
    singleViewPlant7Controller.msiPlant7Controller.clear();
    singleViewPlant7Controller.selectedPlant7Cultivar.value = '';
    singleViewPlant7Controller.whiteflyCountChoicePlant7.value = '';
    singleViewPlant7Controller.selectedCmdSymptomSeverityPlant7.value = 0;
    singleViewPlant7Controller.selectedCmdInfectionSourcePlant7.value = '';
    singleViewPlant7Controller.selectedCmdLeafSymptomLocationPlant7.value = '';
    singleViewPlant7Controller.selectedCBSDLeafSymptomSeverityPlant7.value = 0;
    singleViewPlant7Controller.selectCBSDLeafSymptomLocationPlant7.value = '';
    singleViewPlant7Controller.selectedCBSDStemSymptomSeverityPlant7.value = 0;
    singleViewPlant7Controller.selectedCBSDRootSymptomSeverityPlant7.value = 0;
// Clear les booléens ou listes de choix
    singleViewPlant7Controller.mosaicCMDSymptomsPlant7Checked.value = false;
    singleViewPlant7Controller.leafDiscortionCMDSymptomsPlant7Checked.value =
        false;
    singleViewPlant7Controller.veinClearingCMDSymptomsPlant7Checked.value =
        false;
    singleViewPlant7Controller.chloroticBlotchCMDSymptomsPlant7Checked.value =
        false;
    singleViewPlant7Controller.filiformsCMDSymptomsPlant7Checked.value = false;
    singleViewPlant7Controller.diebackCMDSymptomsPlant7Checked.value = false;

    //Plant8
// Clear tous les champs liés à singleViewPlant8Controller
    singleViewPlant8Controller.tnawl1Plant8Controller.clear();
    singleViewPlant8Controller.tnawl2Plant8Controller.clear();
    singleViewPlant8Controller.tnawl3Plant8Controller.clear();
    singleViewPlant8Controller.tnawl4Plant8Controller.clear();
    singleViewPlant8Controller.tnawl5Plant8Controller.clear();
    singleViewPlant8Controller.cmdSystemicityNISControllerPlant8.clear();
    singleViewPlant8Controller.cmdSystemicityTNSControllerPlant8.clear();
    singleViewPlant8Controller.cmdAdditionalNotesPlant8Controller.clear();
    singleViewPlant8Controller.cbsdAdditionalNotesPlant8Controller.clear();
    singleViewPlant8Controller.sbnPlant8Controller.clear();
    singleViewPlant8Controller.msiPlant8Controller.clear();
    singleViewPlant8Controller.selectedPlant8Cultivar.value = '';
    singleViewPlant8Controller.whiteflyCountChoicePlant8.value = '';
    singleViewPlant8Controller.selectedCmdSymptomSeverityPlant8.value = 0;
    singleViewPlant8Controller.selectedCmdInfectionSourcePlant8.value = '';
    singleViewPlant8Controller.selectedCmdLeafSymptomLocationPlant8.value = '';
    singleViewPlant8Controller.selectedCBSDLeafSymptomSeverityPlant8.value = 0;
    singleViewPlant8Controller.selectCBSDLeafSymptomLocationPlant8.value = '';
    singleViewPlant8Controller.selectedCBSDStemSymptomSeverityPlant8.value = 0;
    singleViewPlant8Controller.selectedCBSDRootSymptomSeverityPlant8.value = 0;

// Clear les booléens ou listes de choix
    singleViewPlant8Controller.mosaicCMDSymptomsPlant8Checked.value = false;
    singleViewPlant8Controller.leafDiscortionCMDSymptomsPlant8Checked.value =
        false;
    singleViewPlant8Controller.veinClearingCMDSymptomsPlant8Checked.value =
        false;
    singleViewPlant8Controller.chloroticBlotchCMDSymptomsPlant8Checked.value =
        false;
    singleViewPlant8Controller.filiformsCMDSymptomsPlant8Checked.value = false;
    singleViewPlant8Controller.diebackCMDSymptomsPlant8Checked.value = false;

    //Plant9
// Clear tous les champs liés à singleViewPlant9Controller
    singleViewPlant9Controller.tnawl1Plant9Controller.clear();
    singleViewPlant9Controller.tnawl2Plant9Controller.clear();
    singleViewPlant9Controller.tnawl3Plant9Controller.clear();
    singleViewPlant9Controller.tnawl4Plant9Controller.clear();
    singleViewPlant9Controller.tnawl5Plant9Controller.clear();
    singleViewPlant9Controller.cmdSystemicityNISControllerPlant9.clear();
    singleViewPlant9Controller.cmdSystemicityTNSControllerPlant9.clear();
    singleViewPlant9Controller.cmdAdditionalNotesPlant9Controller.clear();
    singleViewPlant9Controller.cbsdAdditionalNotesPlant9Controller.clear();
    singleViewPlant9Controller.sbnPlant9Controller.clear();
    singleViewPlant9Controller.msiPlant9Controller.clear();
    singleViewPlant9Controller.selectedPlant9Cultivar.value = '';
    singleViewPlant9Controller.whiteflyCountChoicePlant9.value = '';
    singleViewPlant9Controller.selectedCmdSymptomSeverityPlant9.value = 0;
    singleViewPlant9Controller.selectedCmdInfectionSourcePlant9.value = '';
    singleViewPlant9Controller.selectedCmdLeafSymptomLocationPlant9.value = '';
    singleViewPlant9Controller.selectedCBSDLeafSymptomSeverityPlant9.value = 0;
    singleViewPlant9Controller.selectCBSDLeafSymptomLocationPlant9.value = '';
    singleViewPlant9Controller.selectedCBSDStemSymptomSeverityPlant9.value = 0;
    singleViewPlant9Controller.selectedCBSDRootSymptomSeverityPlant9.value = 0;
// Clear les booléens ou listes de choix
    singleViewPlant9Controller.mosaicCMDSymptomsPlant9Checked.value = false;
    singleViewPlant9Controller.leafDiscortionCMDSymptomsPlant9Checked.value =
        false;
    singleViewPlant9Controller.veinClearingCMDSymptomsPlant9Checked.value =
        false;
    singleViewPlant9Controller.chloroticBlotchCMDSymptomsPlant9Checked.value =
        false;
    singleViewPlant9Controller.filiformsCMDSymptomsPlant9Checked.value = false;
    singleViewPlant9Controller.diebackCMDSymptomsPlant9Checked.value = false;

    //Plant10
// Clear tous les champs liés à singleViewPlant10Controller
    singleViewPlant10Controller.tnawl1Plant10Controller.clear();
    singleViewPlant10Controller.tnawl2Plant10Controller.clear();
    singleViewPlant10Controller.tnawl3Plant10Controller.clear();
    singleViewPlant10Controller.tnawl4Plant10Controller.clear();
    singleViewPlant10Controller.tnawl5Plant10Controller.clear();
    singleViewPlant10Controller.cmdSystemicityNISControllerPlant10.clear();
    singleViewPlant10Controller.cmdSystemicityTNSControllerPlant10.clear();
    singleViewPlant10Controller.cmdAdditionalNotesPlant10Controller.clear();
    singleViewPlant10Controller.cbsdAdditionalNotesPlant10Controller.clear();
    singleViewPlant10Controller.sbnPlant10Controller.clear();
    singleViewPlant10Controller.msiPlant10Controller.clear();
    singleViewPlant10Controller.selectedPlant10Cultivar.value = '';
    singleViewPlant10Controller.whiteflyCountChoicePlant10.value = '';
    singleViewPlant10Controller.selectedCmdSymptomSeverityPlant10.value = 0;
    singleViewPlant10Controller.selectedCmdInfectionSourcePlant10.value = '';
    singleViewPlant10Controller.selectedCmdLeafSymptomLocationPlant10.value =
        '';
    singleViewPlant10Controller.selectedCBSDLeafSymptomSeverityPlant10.value =
        0;
    singleViewPlant10Controller.selectCBSDLeafSymptomLocationPlant10.value = '';
    singleViewPlant10Controller.selectedCBSDStemSymptomSeverityPlant10.value =
        0;
    singleViewPlant10Controller.selectedCBSDRootSymptomSeverityPlant10.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant10Controller.mosaicCMDSymptomsPlant10Checked.value = false;
    singleViewPlant10Controller.leafDiscortionCMDSymptomsPlant10Checked.value =
        false;
    singleViewPlant10Controller.veinClearingCMDSymptomsPlant10Checked.value =
        false;
    singleViewPlant10Controller.chloroticBlotchCMDSymptomsPlant10Checked.value =
        false;
    singleViewPlant10Controller.filiformsCMDSymptomsPlant10Checked.value =
        false;
    singleViewPlant10Controller.diebackCMDSymptomsPlant10Checked.value = false;

    //Plant11
// Clear tous les champs liés à singleViewPlant11Controller
    singleViewPlant11Controller.tnawl1Plant11Controller.clear();
    singleViewPlant11Controller.tnawl2Plant11Controller.clear();
    singleViewPlant11Controller.tnawl3Plant11Controller.clear();
    singleViewPlant11Controller.tnawl4Plant11Controller.clear();
    singleViewPlant11Controller.tnawl5Plant11Controller.clear();
    singleViewPlant11Controller.cmdSystemicityNISControllerPlant11.clear();
    singleViewPlant11Controller.cmdSystemicityTNSControllerPlant11.clear();
    singleViewPlant11Controller.cmdAdditionalNotesPlant11Controller.clear();
    singleViewPlant11Controller.cbsdAdditionalNotesPlant11Controller.clear();
    singleViewPlant11Controller.sbnPlant11Controller.clear();
    singleViewPlant11Controller.msiPlant11Controller.clear();
    singleViewPlant11Controller.selectedPlant11Cultivar.value = '';
    singleViewPlant11Controller.whiteflyCountChoicePlant11.value = '';
    singleViewPlant11Controller.selectedCmdSymptomSeverityPlant11.value = 0;
    singleViewPlant11Controller.selectedCmdInfectionSourcePlant11.value = '';
    singleViewPlant11Controller.selectedCmdLeafSymptomLocationPlant11.value =
        '';
    singleViewPlant11Controller.selectedCBSDLeafSymptomSeverityPlant11.value =
        0;
    singleViewPlant11Controller.selectCBSDLeafSymptomLocationPlant11.value = '';
    singleViewPlant11Controller.selectedCBSDStemSymptomSeverityPlant11.value =
        0;
    singleViewPlant11Controller.selectedCBSDRootSymptomSeverityPlant11.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant11Controller.mosaicCMDSymptomsPlant11Checked.value = false;
    singleViewPlant11Controller.leafDiscortionCMDSymptomsPlant11Checked.value =
        false;
    singleViewPlant11Controller.veinClearingCMDSymptomsPlant11Checked.value =
        false;
    singleViewPlant11Controller.chloroticBlotchCMDSymptomsPlant11Checked.value =
        false;
    singleViewPlant11Controller.filiformsCMDSymptomsPlant11Checked.value =
        false;
    singleViewPlant11Controller.diebackCMDSymptomsPlant11Checked.value = false;

    //Plant12
// Clear tous les champs liés à singleViewPlant12Controller
    singleViewPlant12Controller.tnawl1Plant12Controller.clear();
    singleViewPlant12Controller.tnawl2Plant12Controller.clear();
    singleViewPlant12Controller.tnawl3Plant12Controller.clear();
    singleViewPlant12Controller.tnawl4Plant12Controller.clear();
    singleViewPlant12Controller.tnawl5Plant12Controller.clear();
    singleViewPlant12Controller.cmdSystemicityNISControllerPlant12.clear();
    singleViewPlant12Controller.cmdSystemicityTNSControllerPlant12.clear();
    singleViewPlant12Controller.cmdAdditionalNotesPlant12Controller.clear();
    singleViewPlant12Controller.cbsdAdditionalNotesPlant12Controller.clear();
    singleViewPlant12Controller.sbnPlant12Controller.clear();
    singleViewPlant12Controller.msiPlant12Controller.clear();
    singleViewPlant12Controller.selectedPlant12Cultivar.value = '';
    singleViewPlant12Controller.whiteflyCountChoicePlant12.value = '';
    singleViewPlant12Controller.selectedCmdSymptomSeverityPlant12.value = 0;
    singleViewPlant12Controller.selectedCmdInfectionSourcePlant12.value = '';
    singleViewPlant12Controller.selectedCmdLeafSymptomLocationPlant12.value =
        '';
    singleViewPlant12Controller.selectedCBSDLeafSymptomSeverityPlant12.value =
        0;
    singleViewPlant12Controller.selectCBSDLeafSymptomLocationPlant12.value = '';
    singleViewPlant12Controller.selectedCBSDStemSymptomSeverityPlant12.value =
        0;
    singleViewPlant12Controller.selectedCBSDRootSymptomSeverityPlant12.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant12Controller.mosaicCMDSymptomsPlant12Checked.value = false;
    singleViewPlant12Controller.leafDiscortionCMDSymptomsPlant12Checked.value =
        false;
    singleViewPlant12Controller.veinClearingCMDSymptomsPlant12Checked.value =
        false;
    singleViewPlant12Controller.chloroticBlotchCMDSymptomsPlant12Checked.value =
        false;
    singleViewPlant12Controller.filiformsCMDSymptomsPlant12Checked.value =
        false;
    singleViewPlant12Controller.diebackCMDSymptomsPlant12Checked.value = false;

    //Plant13
// Clear tous les champs liés à singleViewPlant13Controller
    singleViewPlant13Controller.tnawl1Plant13Controller.clear();
    singleViewPlant13Controller.tnawl2Plant13Controller.clear();
    singleViewPlant13Controller.tnawl3Plant13Controller.clear();
    singleViewPlant13Controller.tnawl4Plant13Controller.clear();
    singleViewPlant13Controller.tnawl5Plant13Controller.clear();
    singleViewPlant13Controller.cmdSystemicityNISControllerPlant13.clear();
    singleViewPlant13Controller.cmdSystemicityTNSControllerPlant13.clear();
    singleViewPlant13Controller.cmdAdditionalNotesPlant13Controller.clear();
    singleViewPlant13Controller.cbsdAdditionalNotesPlant13Controller.clear();
    singleViewPlant13Controller.sbnPlant13Controller.clear();
    singleViewPlant13Controller.msiPlant13Controller.clear();
    singleViewPlant13Controller.selectedPlant13Cultivar.value = '';
    singleViewPlant13Controller.whiteflyCountChoicePlant13.value = '';
    singleViewPlant13Controller.selectedCmdSymptomSeverityPlant13.value = 0;
    singleViewPlant13Controller.selectedCmdInfectionSourcePlant13.value = '';
    singleViewPlant13Controller.selectedCmdLeafSymptomLocationPlant13.value =
        '';
    singleViewPlant13Controller.selectedCBSDLeafSymptomSeverityPlant13.value =
        0;
    singleViewPlant13Controller.selectCBSDLeafSymptomLocationPlant13.value = '';
    singleViewPlant13Controller.selectedCBSDStemSymptomSeverityPlant13.value =
        0;
    singleViewPlant13Controller.selectedCBSDRootSymptomSeverityPlant13.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant13Controller.mosaicCMDSymptomsPlant13Checked.value = false;
    singleViewPlant13Controller.leafDiscortionCMDSymptomsPlant13Checked.value =
        false;
    singleViewPlant13Controller.veinClearingCMDSymptomsPlant13Checked.value =
        false;
    singleViewPlant13Controller.chloroticBlotchCMDSymptomsPlant13Checked.value =
        false;
    singleViewPlant13Controller.filiformsCMDSymptomsPlant13Checked.value =
        false;
    singleViewPlant13Controller.diebackCMDSymptomsPlant13Checked.value = false;

    //Plant14
// Clear tous les champs liés à singleViewPlant14Controller
    singleViewPlant14Controller.tnawl1Plant14Controller.clear();
    singleViewPlant14Controller.tnawl2Plant14Controller.clear();
    singleViewPlant14Controller.tnawl3Plant14Controller.clear();
    singleViewPlant14Controller.tnawl4Plant14Controller.clear();
    singleViewPlant14Controller.tnawl5Plant14Controller.clear();
    singleViewPlant14Controller.cmdSystemicityNISControllerPlant14.clear();
    singleViewPlant14Controller.cmdSystemicityTNSControllerPlant14.clear();
    singleViewPlant14Controller.cmdAdditionalNotesPlant14Controller.clear();
    singleViewPlant14Controller.cbsdAdditionalNotesPlant14Controller.clear();
    singleViewPlant14Controller.sbnPlant14Controller.clear();
    singleViewPlant14Controller.msiPlant14Controller.clear();
    singleViewPlant14Controller.selectedPlant14Cultivar.value = '';
    singleViewPlant14Controller.whiteflyCountChoicePlant14.value = '';
    singleViewPlant14Controller.selectedCmdSymptomSeverityPlant14.value = 0;
    singleViewPlant14Controller.selectedCmdInfectionSourcePlant14.value = '';
    singleViewPlant14Controller.selectedCmdLeafSymptomLocationPlant14.value =
        '';
    singleViewPlant14Controller.selectedCBSDLeafSymptomSeverityPlant14.value =
        0;
    singleViewPlant14Controller.selectCBSDLeafSymptomLocationPlant14.value = '';
    singleViewPlant14Controller.selectedCBSDStemSymptomSeverityPlant14.value =
        0;
    singleViewPlant14Controller.selectedCBSDRootSymptomSeverityPlant14.value =
        0;

// Clear les booléens ou listes de choix
    singleViewPlant14Controller.mosaicCMDSymptomsPlant14Checked.value = false;
    singleViewPlant14Controller.leafDiscortionCMDSymptomsPlant14Checked.value =
        false;
    singleViewPlant14Controller.veinClearingCMDSymptomsPlant14Checked.value =
        false;
    singleViewPlant14Controller.chloroticBlotchCMDSymptomsPlant14Checked.value =
        false;
    singleViewPlant14Controller.filiformsCMDSymptomsPlant14Checked.value =
        false;
    singleViewPlant14Controller.diebackCMDSymptomsPlant14Checked.value = false;

    //Plant15
// Clear tous les champs liés à singleViewPlant15Controller
    singleViewPlant15Controller.tnawl1Plant15Controller.clear();
    singleViewPlant15Controller.tnawl2Plant15Controller.clear();
    singleViewPlant15Controller.tnawl3Plant15Controller.clear();
    singleViewPlant15Controller.tnawl4Plant15Controller.clear();
    singleViewPlant15Controller.tnawl5Plant15Controller.clear();
    singleViewPlant15Controller.cmdSystemicityNISControllerPlant15.clear();
    singleViewPlant15Controller.cmdSystemicityTNSControllerPlant15.clear();
    singleViewPlant15Controller.cmdAdditionalNotesPlant15Controller.clear();
    singleViewPlant15Controller.cbsdAdditionalNotesPlant15Controller.clear();
    singleViewPlant15Controller.sbnPlant15Controller.clear();
    singleViewPlant15Controller.msiPlant15Controller.clear();
    singleViewPlant15Controller.selectedPlant15Cultivar.value = '';
    singleViewPlant15Controller.whiteflyCountChoicePlant15.value = '';
    singleViewPlant15Controller.selectedCmdSymptomSeverityPlant15.value = 0;
    singleViewPlant15Controller.selectedCmdInfectionSourcePlant15.value = '';
    singleViewPlant15Controller.selectedCmdLeafSymptomLocationPlant15.value =
        '';
    singleViewPlant15Controller.selectedCBSDLeafSymptomSeverityPlant15.value =
        0;
    singleViewPlant15Controller.selectCBSDLeafSymptomLocationPlant15.value = '';
    singleViewPlant15Controller.selectedCBSDStemSymptomSeverityPlant15.value =
        0;
    singleViewPlant15Controller.selectedCBSDRootSymptomSeverityPlant15.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant15Controller.mosaicCMDSymptomsPlant15Checked.value = false;
    singleViewPlant15Controller.leafDiscortionCMDSymptomsPlant15Checked.value =
        false;
    singleViewPlant15Controller.veinClearingCMDSymptomsPlant15Checked.value =
        false;
    singleViewPlant15Controller.chloroticBlotchCMDSymptomsPlant15Checked.value =
        false;
    singleViewPlant15Controller.filiformsCMDSymptomsPlant15Checked.value =
        false;
    singleViewPlant15Controller.diebackCMDSymptomsPlant15Checked.value = false;

    //Plant16
// Clear tous les champs liés à singleViewPlant16Controller
    singleViewPlant16Controller.tnawl1Plant16Controller.clear();
    singleViewPlant16Controller.tnawl2Plant16Controller.clear();
    singleViewPlant16Controller.tnawl3Plant16Controller.clear();
    singleViewPlant16Controller.tnawl4Plant16Controller.clear();
    singleViewPlant16Controller.tnawl5Plant16Controller.clear();
    singleViewPlant16Controller.cmdSystemicityNISControllerPlant16.clear();
    singleViewPlant16Controller.cmdSystemicityTNSControllerPlant16.clear();
    singleViewPlant16Controller.cmdAdditionalNotesPlant16Controller.clear();
    singleViewPlant16Controller.cbsdAdditionalNotesPlant16Controller.clear();
    singleViewPlant16Controller.sbnPlant16Controller.clear();
    singleViewPlant16Controller.msiPlant16Controller.clear();
    singleViewPlant16Controller.selectedPlant16Cultivar.value = '';
    singleViewPlant16Controller.whiteflyCountChoicePlant16.value = '';
    singleViewPlant16Controller.selectedCmdSymptomSeverityPlant16.value = 0;
    singleViewPlant16Controller.selectedCmdInfectionSourcePlant16.value = '';
    singleViewPlant16Controller.selectedCmdLeafSymptomLocationPlant16.value =
        '';
    singleViewPlant16Controller.selectedCBSDLeafSymptomSeverityPlant16.value =
        0;
    singleViewPlant16Controller.selectCBSDLeafSymptomLocationPlant16.value = '';
    singleViewPlant16Controller.selectedCBSDStemSymptomSeverityPlant16.value =
        0;
    singleViewPlant16Controller.selectedCBSDRootSymptomSeverityPlant16.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant16Controller.mosaicCMDSymptomsPlant16Checked.value = false;
    singleViewPlant16Controller.leafDiscortionCMDSymptomsPlant16Checked.value =
        false;
    singleViewPlant16Controller.veinClearingCMDSymptomsPlant16Checked.value =
        false;
    singleViewPlant16Controller.chloroticBlotchCMDSymptomsPlant16Checked.value =
        false;
    singleViewPlant16Controller.filiformsCMDSymptomsPlant16Checked.value =
        false;
    singleViewPlant16Controller.diebackCMDSymptomsPlant16Checked.value = false;

    //Plant17
// Clear tous les champs liés à singleViewPlant17Controller
    singleViewPlant17Controller.tnawl1Plant17Controller.clear();
    singleViewPlant17Controller.tnawl2Plant17Controller.clear();
    singleViewPlant17Controller.tnawl3Plant17Controller.clear();
    singleViewPlant17Controller.tnawl4Plant17Controller.clear();
    singleViewPlant17Controller.tnawl5Plant17Controller.clear();
    singleViewPlant17Controller.cmdSystemicityNISControllerPlant17.clear();
    singleViewPlant17Controller.cmdSystemicityTNSControllerPlant17.clear();
    singleViewPlant17Controller.cmdAdditionalNotesPlant17Controller.clear();
    singleViewPlant17Controller.cbsdAdditionalNotesPlant17Controller.clear();
    singleViewPlant17Controller.sbnPlant17Controller.clear();
    singleViewPlant17Controller.msiPlant17Controller.clear();
    singleViewPlant17Controller.selectedPlant17Cultivar.value = '';
    singleViewPlant17Controller.whiteflyCountChoicePlant17.value = '';
    singleViewPlant17Controller.selectedCmdSymptomSeverityPlant17.value = 0;
    singleViewPlant17Controller.selectedCmdInfectionSourcePlant17.value = '';
    singleViewPlant17Controller.selectedCmdLeafSymptomLocationPlant17.value =
        '';
    singleViewPlant17Controller.selectedCBSDLeafSymptomSeverityPlant17.value =
        0;
    singleViewPlant17Controller.selectCBSDLeafSymptomLocationPlant17.value = '';
    singleViewPlant17Controller.selectedCBSDStemSymptomSeverityPlant17.value =
        0;
    singleViewPlant17Controller.selectedCBSDRootSymptomSeverityPlant17.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant17Controller.mosaicCMDSymptomsPlant17Checked.value = false;
    singleViewPlant17Controller.leafDiscortionCMDSymptomsPlant17Checked.value =
        false;
    singleViewPlant17Controller.veinClearingCMDSymptomsPlant17Checked.value =
        false;
    singleViewPlant17Controller.chloroticBlotchCMDSymptomsPlant17Checked.value =
        false;
    singleViewPlant17Controller.filiformsCMDSymptomsPlant17Checked.value =
        false;
    singleViewPlant17Controller.diebackCMDSymptomsPlant17Checked.value = false;

    //Plant18
// Clear tous les champs liés à singleViewPlant18Controller
    singleViewPlant18Controller.tnawl1Plant18Controller.clear();
    singleViewPlant18Controller.tnawl2Plant18Controller.clear();
    singleViewPlant18Controller.tnawl3Plant18Controller.clear();
    singleViewPlant18Controller.tnawl4Plant18Controller.clear();
    singleViewPlant18Controller.tnawl5Plant18Controller.clear();
    singleViewPlant18Controller.cmdSystemicityNISControllerPlant18.clear();
    singleViewPlant18Controller.cmdSystemicityTNSControllerPlant18.clear();
    singleViewPlant18Controller.cmdAdditionalNotesPlant18Controller.clear();
    singleViewPlant18Controller.cbsdAdditionalNotesPlant18Controller.clear();
    singleViewPlant18Controller.sbnPlant18Controller.clear();
    singleViewPlant18Controller.msiPlant18Controller.clear();
    singleViewPlant18Controller.selectedPlant18Cultivar.value = '';
    singleViewPlant18Controller.whiteflyCountChoicePlant18.value = '';
    singleViewPlant18Controller.selectedCmdSymptomSeverityPlant18.value = 0;
    singleViewPlant18Controller.selectedCmdInfectionSourcePlant18.value = '';
    singleViewPlant18Controller.selectedCmdLeafSymptomLocationPlant18.value =
        '';
    singleViewPlant18Controller.selectedCBSDLeafSymptomSeverityPlant18.value =
        0;
    singleViewPlant18Controller.selectCBSDLeafSymptomLocationPlant18.value = '';
    singleViewPlant18Controller.selectedCBSDStemSymptomSeverityPlant18.value =
        0;
    singleViewPlant18Controller.selectedCBSDRootSymptomSeverityPlant18.value =
        0;

// Clear les booléens ou listes de choix
    singleViewPlant18Controller.mosaicCMDSymptomsPlant18Checked.value = false;
    singleViewPlant18Controller.leafDiscortionCMDSymptomsPlant18Checked.value =
        false;
    singleViewPlant18Controller.veinClearingCMDSymptomsPlant18Checked.value =
        false;
    singleViewPlant18Controller.chloroticBlotchCMDSymptomsPlant18Checked.value =
        false;
    singleViewPlant18Controller.filiformsCMDSymptomsPlant18Checked.value =
        false;
    singleViewPlant18Controller.diebackCMDSymptomsPlant18Checked.value = false;

    //Plant19
// Clear tous les champs liés à singleViewPlant19Controller
    singleViewPlant19Controller.tnawl1Plant19Controller.clear();
    singleViewPlant19Controller.tnawl2Plant19Controller.clear();
    singleViewPlant19Controller.tnawl3Plant19Controller.clear();
    singleViewPlant19Controller.tnawl4Plant19Controller.clear();
    singleViewPlant19Controller.tnawl5Plant19Controller.clear();
    singleViewPlant19Controller.cmdSystemicityNISControllerPlant19.clear();
    singleViewPlant19Controller.cmdSystemicityTNSControllerPlant19.clear();
    singleViewPlant19Controller.cmdAdditionalNotesPlant19Controller.clear();
    singleViewPlant19Controller.cbsdAdditionalNotesPlant19Controller.clear();
    singleViewPlant19Controller.sbnPlant19Controller.clear();
    singleViewPlant19Controller.msiPlant19Controller.clear();
    singleViewPlant19Controller.selectedPlant19Cultivar.value = '';
    singleViewPlant19Controller.whiteflyCountChoicePlant19.value = '';
    singleViewPlant19Controller.selectedCmdSymptomSeverityPlant19.value = 0;
    singleViewPlant19Controller.selectedCmdInfectionSourcePlant19.value = '';
    singleViewPlant19Controller.selectedCmdLeafSymptomLocationPlant19.value =
        '';
    singleViewPlant19Controller.selectedCBSDLeafSymptomSeverityPlant19.value =
        0;
    singleViewPlant19Controller.selectCBSDLeafSymptomLocationPlant19.value = '';
    singleViewPlant19Controller.selectedCBSDStemSymptomSeverityPlant19.value =
        0;
    singleViewPlant19Controller.selectedCBSDRootSymptomSeverityPlant19.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant19Controller.mosaicCMDSymptomsPlant19Checked.value = false;
    singleViewPlant19Controller.leafDiscortionCMDSymptomsPlant19Checked.value =
        false;
    singleViewPlant19Controller.veinClearingCMDSymptomsPlant19Checked.value =
        false;
    singleViewPlant19Controller.chloroticBlotchCMDSymptomsPlant19Checked.value =
        false;
    singleViewPlant19Controller.filiformsCMDSymptomsPlant19Checked.value =
        false;
    singleViewPlant19Controller.diebackCMDSymptomsPlant19Checked.value = false;

    //Plant20
// Clear tous les champs liés à singleViewPlant20Controller
    singleViewPlant20Controller.tnawl1Plant20Controller.clear();
    singleViewPlant20Controller.tnawl2Plant20Controller.clear();
    singleViewPlant20Controller.tnawl3Plant20Controller.clear();
    singleViewPlant20Controller.tnawl4Plant20Controller.clear();
    singleViewPlant20Controller.tnawl5Plant20Controller.clear();
    singleViewPlant20Controller.cmdSystemicityNISControllerPlant20.clear();
    singleViewPlant20Controller.cmdSystemicityTNSControllerPlant20.clear();
    singleViewPlant20Controller.cmdAdditionalNotesPlant20Controller.clear();
    singleViewPlant20Controller.cbsdAdditionalNotesPlant20Controller.clear();
    singleViewPlant20Controller.sbnPlant20Controller.clear();
    singleViewPlant20Controller.msiPlant20Controller.clear();
    singleViewPlant20Controller.selectedPlant20Cultivar.value = '';
    singleViewPlant20Controller.whiteflyCountChoicePlant20.value = '';
    singleViewPlant20Controller.selectedCmdSymptomSeverityPlant20.value = 0;
    singleViewPlant20Controller.selectedCmdInfectionSourcePlant20.value = '';
    singleViewPlant20Controller.selectedCmdLeafSymptomLocationPlant20.value =
        '';
    singleViewPlant20Controller.selectedCBSDLeafSymptomSeverityPlant20.value =
        0;
    singleViewPlant20Controller.selectCBSDLeafSymptomLocationPlant20.value = '';
    singleViewPlant20Controller.selectedCBSDStemSymptomSeverityPlant20.value =
        0;
    singleViewPlant20Controller.selectedCBSDRootSymptomSeverityPlant20.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant20Controller.mosaicCMDSymptomsPlant20Checked.value = false;
    singleViewPlant20Controller.leafDiscortionCMDSymptomsPlant20Checked.value =
        false;
    singleViewPlant20Controller.veinClearingCMDSymptomsPlant20Checked.value =
        false;
    singleViewPlant20Controller.chloroticBlotchCMDSymptomsPlant20Checked.value =
        false;
    singleViewPlant20Controller.filiformsCMDSymptomsPlant20Checked.value =
        false;
    singleViewPlant20Controller.diebackCMDSymptomsPlant20Checked.value = false;

    //Plant21
// Clear tous les champs liés à singleViewPlant21Controller
    singleViewPlant21Controller.tnawl1Plant21Controller.clear();
    singleViewPlant21Controller.tnawl2Plant21Controller.clear();
    singleViewPlant21Controller.tnawl3Plant21Controller.clear();
    singleViewPlant21Controller.tnawl4Plant21Controller.clear();
    singleViewPlant21Controller.tnawl5Plant21Controller.clear();
    singleViewPlant21Controller.cmdSystemicityNISControllerPlant21.clear();
    singleViewPlant21Controller.cmdSystemicityTNSControllerPlant21.clear();
    singleViewPlant21Controller.cmdAdditionalNotesPlant21Controller.clear();
    singleViewPlant21Controller.cbsdAdditionalNotesPlant21Controller.clear();
    singleViewPlant21Controller.sbnPlant21Controller.clear();
    singleViewPlant21Controller.msiPlant21Controller.clear();
    singleViewPlant21Controller.selectedPlant21Cultivar.value = '';
    singleViewPlant21Controller.whiteflyCountChoicePlant21.value = '';
    singleViewPlant21Controller.selectedCmdSymptomSeverityPlant21.value = 0;
    singleViewPlant21Controller.selectedCmdInfectionSourcePlant21.value = '';
    singleViewPlant21Controller.selectedCmdLeafSymptomLocationPlant21.value =
        '';
    singleViewPlant21Controller.selectedCBSDLeafSymptomSeverityPlant21.value =
        0;
    singleViewPlant21Controller.selectCBSDLeafSymptomLocationPlant21.value = '';
    singleViewPlant21Controller.selectedCBSDStemSymptomSeverityPlant21.value =
        0;
    singleViewPlant21Controller.selectedCBSDRootSymptomSeverityPlant21.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant21Controller.mosaicCMDSymptomsPlant21Checked.value = false;
    singleViewPlant21Controller.leafDiscortionCMDSymptomsPlant21Checked.value =
        false;
    singleViewPlant21Controller.veinClearingCMDSymptomsPlant21Checked.value =
        false;
    singleViewPlant21Controller.chloroticBlotchCMDSymptomsPlant21Checked.value =
        false;
    singleViewPlant21Controller.filiformsCMDSymptomsPlant21Checked.value =
        false;
    singleViewPlant21Controller.diebackCMDSymptomsPlant21Checked.value = false;

    //Plant22
// Clear tous les champs liés à singleViewPlant22Controller
    singleViewPlant22Controller.tnawl1Plant22Controller.clear();
    singleViewPlant22Controller.tnawl2Plant22Controller.clear();
    singleViewPlant22Controller.tnawl3Plant22Controller.clear();
    singleViewPlant22Controller.tnawl4Plant22Controller.clear();
    singleViewPlant22Controller.tnawl5Plant22Controller.clear();
    singleViewPlant22Controller.cmdSystemicityNISControllerPlant22.clear();
    singleViewPlant22Controller.cmdSystemicityTNSControllerPlant22.clear();
    singleViewPlant22Controller.cmdAdditionalNotesPlant22Controller.clear();
    singleViewPlant22Controller.cbsdAdditionalNotesPlant22Controller.clear();
    singleViewPlant22Controller.sbnPlant22Controller.clear();
    singleViewPlant22Controller.msiPlant22Controller.clear();
    singleViewPlant22Controller.selectedPlant22Cultivar.value = '';
    singleViewPlant22Controller.whiteflyCountChoicePlant22.value = '';
    singleViewPlant22Controller.selectedCmdSymptomSeverityPlant22.value = 0;
    singleViewPlant22Controller.selectedCmdInfectionSourcePlant22.value = '';
    singleViewPlant22Controller.selectedCmdLeafSymptomLocationPlant22.value =
        '';
    singleViewPlant22Controller.selectedCBSDLeafSymptomSeverityPlant22.value =
        0;
    singleViewPlant22Controller.selectCBSDLeafSymptomLocationPlant22.value = '';
    singleViewPlant22Controller.selectedCBSDStemSymptomSeverityPlant22.value =
        0;
    singleViewPlant22Controller.selectedCBSDRootSymptomSeverityPlant22.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant22Controller.mosaicCMDSymptomsPlant22Checked.value = false;
    singleViewPlant22Controller.leafDiscortionCMDSymptomsPlant22Checked.value =
        false;
    singleViewPlant22Controller.veinClearingCMDSymptomsPlant22Checked.value =
        false;
    singleViewPlant22Controller.chloroticBlotchCMDSymptomsPlant22Checked.value =
        false;
    singleViewPlant22Controller.filiformsCMDSymptomsPlant22Checked.value =
        false;
    singleViewPlant22Controller.diebackCMDSymptomsPlant22Checked.value = false;

    //Plant23
// Clear tous les champs liés à singleViewPlant23Controller
    singleViewPlant23Controller.tnawl1Plant23Controller.clear();
    singleViewPlant23Controller.tnawl2Plant23Controller.clear();
    singleViewPlant23Controller.tnawl3Plant23Controller.clear();
    singleViewPlant23Controller.tnawl4Plant23Controller.clear();
    singleViewPlant23Controller.tnawl5Plant23Controller.clear();
    singleViewPlant23Controller.cmdSystemicityNISControllerPlant23.clear();
    singleViewPlant23Controller.cmdSystemicityTNSControllerPlant23.clear();
    singleViewPlant23Controller.cmdAdditionalNotesPlant23Controller.clear();
    singleViewPlant23Controller.cbsdAdditionalNotesPlant23Controller.clear();
    singleViewPlant23Controller.sbnPlant23Controller.clear();
    singleViewPlant23Controller.msiPlant23Controller.clear();
    singleViewPlant23Controller.selectedPlant23Cultivar.value = '';
    singleViewPlant23Controller.whiteflyCountChoicePlant23.value = '';
    singleViewPlant23Controller.selectedCmdSymptomSeverityPlant23.value = 0;
    singleViewPlant23Controller.selectedCmdInfectionSourcePlant23.value = '';
    singleViewPlant23Controller.selectedCmdLeafSymptomLocationPlant23.value =
        '';
    singleViewPlant23Controller.selectedCBSDLeafSymptomSeverityPlant23.value =
        0;
    singleViewPlant23Controller.selectCBSDLeafSymptomLocationPlant23.value = '';
    singleViewPlant23Controller.selectedCBSDStemSymptomSeverityPlant23.value =
        0;
    singleViewPlant23Controller.selectedCBSDRootSymptomSeverityPlant23.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant23Controller.mosaicCMDSymptomsPlant23Checked.value = false;
    singleViewPlant23Controller.leafDiscortionCMDSymptomsPlant23Checked.value =
        false;
    singleViewPlant23Controller.veinClearingCMDSymptomsPlant23Checked.value =
        false;
    singleViewPlant23Controller.chloroticBlotchCMDSymptomsPlant23Checked.value =
        false;
    singleViewPlant23Controller.filiformsCMDSymptomsPlant23Checked.value =
        false;
    singleViewPlant23Controller.diebackCMDSymptomsPlant23Checked.value = false;

    //Plant24
// Clear tous les champs liés à singleViewPlant24Controller
    singleViewPlant24Controller.tnawl1Plant24Controller.clear();
    singleViewPlant24Controller.tnawl2Plant24Controller.clear();
    singleViewPlant24Controller.tnawl3Plant24Controller.clear();
    singleViewPlant24Controller.tnawl4Plant24Controller.clear();
    singleViewPlant24Controller.tnawl5Plant24Controller.clear();
    singleViewPlant24Controller.cmdSystemicityNISControllerPlant24.clear();
    singleViewPlant24Controller.cmdSystemicityTNSControllerPlant24.clear();
    singleViewPlant24Controller.cmdAdditionalNotesPlant24Controller.clear();
    singleViewPlant24Controller.cbsdAdditionalNotesPlant24Controller.clear();
    singleViewPlant24Controller.sbnPlant24Controller.clear();
    singleViewPlant24Controller.msiPlant24Controller.clear();
    singleViewPlant24Controller.selectedPlant24Cultivar.value = '';
    singleViewPlant24Controller.whiteflyCountChoicePlant24.value = '';
    singleViewPlant24Controller.selectedCmdSymptomSeverityPlant24.value = 0;
    singleViewPlant24Controller.selectedCmdInfectionSourcePlant24.value = '';
    singleViewPlant24Controller.selectedCmdLeafSymptomLocationPlant24.value =
        '';
    singleViewPlant24Controller.selectedCBSDLeafSymptomSeverityPlant24.value =
        0;
    singleViewPlant24Controller.selectCBSDLeafSymptomLocationPlant24.value = '';
    singleViewPlant24Controller.selectedCBSDStemSymptomSeverityPlant24.value =
        0;
    singleViewPlant24Controller.selectedCBSDRootSymptomSeverityPlant24.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant24Controller.mosaicCMDSymptomsPlant24Checked.value = false;
    singleViewPlant24Controller.leafDiscortionCMDSymptomsPlant24Checked.value =
        false;
    singleViewPlant24Controller.veinClearingCMDSymptomsPlant24Checked.value =
        false;
    singleViewPlant24Controller.chloroticBlotchCMDSymptomsPlant24Checked.value =
        false;
    singleViewPlant24Controller.filiformsCMDSymptomsPlant24Checked.value =
        false;
    singleViewPlant24Controller.diebackCMDSymptomsPlant24Checked.value = false;

    //Plant25
// Clear tous les champs liés à singleViewPlant25Controller
    singleViewPlant25Controller.tnawl1Plant25Controller.clear();
    singleViewPlant25Controller.tnawl2Plant25Controller.clear();
    singleViewPlant25Controller.tnawl3Plant25Controller.clear();
    singleViewPlant25Controller.tnawl4Plant25Controller.clear();
    singleViewPlant25Controller.tnawl5Plant25Controller.clear();
    singleViewPlant25Controller.cmdSystemicityNISControllerPlant25.clear();
    singleViewPlant25Controller.cmdSystemicityTNSControllerPlant25.clear();
    singleViewPlant25Controller.cmdAdditionalNotesPlant25Controller.clear();
    singleViewPlant25Controller.cbsdAdditionalNotesPlant25Controller.clear();
    singleViewPlant25Controller.sbnPlant25Controller.clear();
    singleViewPlant25Controller.msiPlant25Controller.clear();
    singleViewPlant25Controller.selectedPlant25Cultivar.value = '';
    singleViewPlant25Controller.whiteflyCountChoicePlant25.value = '';
    singleViewPlant25Controller.selectedCmdSymptomSeverityPlant25.value = 0;
    singleViewPlant25Controller.selectedCmdInfectionSourcePlant25.value = '';
    singleViewPlant25Controller.selectedCmdLeafSymptomLocationPlant25.value =
        '';
    singleViewPlant25Controller.selectedCBSDLeafSymptomSeverityPlant25.value =
        0;
    singleViewPlant25Controller.selectCBSDLeafSymptomLocationPlant25.value = '';
    singleViewPlant25Controller.selectedCBSDStemSymptomSeverityPlant25.value =
        0;
    singleViewPlant25Controller.selectedCBSDRootSymptomSeverityPlant25.value =
        0;

    //Plant26
// Clear tous les champs liés à singleViewPlant26Controller
    singleViewPlant26Controller.tnawl1Plant26Controller.clear();
    singleViewPlant26Controller.tnawl2Plant26Controller.clear();
    singleViewPlant26Controller.tnawl3Plant26Controller.clear();
    singleViewPlant26Controller.tnawl4Plant26Controller.clear();
    singleViewPlant26Controller.tnawl5Plant26Controller.clear();
    singleViewPlant26Controller.cmdSystemicityNISControllerPlant26.clear();
    singleViewPlant26Controller.cmdSystemicityTNSControllerPlant26.clear();
    singleViewPlant26Controller.cmdAdditionalNotesPlant26Controller.clear();
    singleViewPlant26Controller.cbsdAdditionalNotesPlant26Controller.clear();
    singleViewPlant26Controller.sbnPlant26Controller.clear();
    singleViewPlant26Controller.msiPlant26Controller.clear();
    singleViewPlant26Controller.selectedPlant26Cultivar.value = '';
    singleViewPlant26Controller.whiteflyCountChoicePlant26.value = '';
    singleViewPlant26Controller.selectedCmdSymptomSeverityPlant26.value = 0;
    singleViewPlant26Controller.selectedCmdInfectionSourcePlant26.value = '';
    singleViewPlant26Controller.selectedCmdLeafSymptomLocationPlant26.value =
        '';
    singleViewPlant26Controller.selectedCBSDLeafSymptomSeverityPlant26.value =
        0;
    singleViewPlant26Controller.selectCBSDLeafSymptomLocationPlant26.value = '';
    singleViewPlant26Controller.selectedCBSDStemSymptomSeverityPlant26.value =
        0;
    singleViewPlant26Controller.selectedCBSDRootSymptomSeverityPlant26.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant26Controller.mosaicCMDSymptomsPlant26Checked.value = false;
    singleViewPlant26Controller.leafDiscortionCMDSymptomsPlant26Checked.value =
        false;
    singleViewPlant26Controller.veinClearingCMDSymptomsPlant26Checked.value =
        false;
    singleViewPlant26Controller.chloroticBlotchCMDSymptomsPlant26Checked.value =
        false;
    singleViewPlant26Controller.filiformsCMDSymptomsPlant26Checked.value =
        false;
    singleViewPlant26Controller.diebackCMDSymptomsPlant26Checked.value = false;

    //Plant27
// Clear tous les champs liés à singleViewPlant27Controller
    singleViewPlant27Controller.tnawl1Plant27Controller.clear();
    singleViewPlant27Controller.tnawl2Plant27Controller.clear();
    singleViewPlant27Controller.tnawl3Plant27Controller.clear();
    singleViewPlant27Controller.tnawl4Plant27Controller.clear();
    singleViewPlant27Controller.tnawl5Plant27Controller.clear();
    singleViewPlant27Controller.cmdSystemicityNISControllerPlant27.clear();
    singleViewPlant27Controller.cmdSystemicityTNSControllerPlant27.clear();
    singleViewPlant27Controller.cmdAdditionalNotesPlant27Controller.clear();
    singleViewPlant27Controller.cbsdAdditionalNotesPlant27Controller.clear();
    singleViewPlant27Controller.sbnPlant27Controller.clear();
    singleViewPlant27Controller.msiPlant27Controller.clear();
    singleViewPlant27Controller.selectedPlant27Cultivar.value = '';
    singleViewPlant27Controller.whiteflyCountChoicePlant27.value = '';
    singleViewPlant27Controller.selectedCmdSymptomSeverityPlant27.value = 0;
    singleViewPlant27Controller.selectedCmdInfectionSourcePlant27.value = '';
    singleViewPlant27Controller.selectedCmdLeafSymptomLocationPlant27.value =
        '';
    singleViewPlant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value =
        0;
    singleViewPlant27Controller.selectCBSDLeafSymptomLocationPlant27.value = '';
    singleViewPlant27Controller.selectedCBSDStemSymptomSeverityPlant27.value =
        0;
    singleViewPlant27Controller.selectedCBSDRootSymptomSeverityPlant27.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant27Controller.mosaicCMDSymptomsPlant27Checked.value = false;
    singleViewPlant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value =
        false;
    singleViewPlant27Controller.veinClearingCMDSymptomsPlant27Checked.value =
        false;
    singleViewPlant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value =
        false;
    singleViewPlant27Controller.filiformsCMDSymptomsPlant27Checked.value =
        false;
    singleViewPlant27Controller.diebackCMDSymptomsPlant27Checked.value = false;

    //Plant27
// Clear tous les champs liés à singleViewPlant27Controller
    singleViewPlant27Controller.tnawl1Plant27Controller.clear();
    singleViewPlant27Controller.tnawl2Plant27Controller.clear();
    singleViewPlant27Controller.tnawl3Plant27Controller.clear();
    singleViewPlant27Controller.tnawl4Plant27Controller.clear();
    singleViewPlant27Controller.tnawl5Plant27Controller.clear();
    singleViewPlant27Controller.cmdSystemicityNISControllerPlant27.clear();
    singleViewPlant27Controller.cmdSystemicityTNSControllerPlant27.clear();
    singleViewPlant27Controller.cmdAdditionalNotesPlant27Controller.clear();
    singleViewPlant27Controller.cbsdAdditionalNotesPlant27Controller.clear();
    singleViewPlant27Controller.sbnPlant27Controller.clear();
    singleViewPlant27Controller.msiPlant27Controller.clear();
    singleViewPlant27Controller.selectedPlant27Cultivar.value = '';
    singleViewPlant27Controller.whiteflyCountChoicePlant27.value = '';
    singleViewPlant27Controller.selectedCmdSymptomSeverityPlant27.value = 0;
    singleViewPlant27Controller.selectedCmdInfectionSourcePlant27.value = '';
    singleViewPlant27Controller.selectedCmdLeafSymptomLocationPlant27.value =
        '';
    singleViewPlant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value =
        0;
    singleViewPlant27Controller.selectCBSDLeafSymptomLocationPlant27.value = '';
    singleViewPlant27Controller.selectedCBSDStemSymptomSeverityPlant27.value =
        0;
    singleViewPlant27Controller.selectedCBSDRootSymptomSeverityPlant27.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant27Controller.mosaicCMDSymptomsPlant27Checked.value = false;
    singleViewPlant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value =
        false;
    singleViewPlant27Controller.veinClearingCMDSymptomsPlant27Checked.value =
        false;
    singleViewPlant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value =
        false;
    singleViewPlant27Controller.filiformsCMDSymptomsPlant27Checked.value =
        false;
    singleViewPlant27Controller.diebackCMDSymptomsPlant27Checked.value = false;

    //Plant28
// Clear tous les champs liés à singleViewPlant28Controller
    singleViewPlant28Controller.tnawl1Plant28Controller.clear();
    singleViewPlant28Controller.tnawl2Plant28Controller.clear();
    singleViewPlant28Controller.tnawl3Plant28Controller.clear();
    singleViewPlant28Controller.tnawl4Plant28Controller.clear();
    singleViewPlant28Controller.tnawl5Plant28Controller.clear();
    singleViewPlant28Controller.cmdSystemicityNISControllerPlant28.clear();
    singleViewPlant28Controller.cmdSystemicityTNSControllerPlant28.clear();
    singleViewPlant28Controller.cmdAdditionalNotesPlant28Controller.clear();
    singleViewPlant28Controller.cbsdAdditionalNotesPlant28Controller.clear();
    singleViewPlant28Controller.sbnPlant28Controller.clear();
    singleViewPlant28Controller.msiPlant28Controller.clear();
    singleViewPlant28Controller.selectedPlant28Cultivar.value = '';
    singleViewPlant28Controller.whiteflyCountChoicePlant28.value = '';
    singleViewPlant28Controller.selectedCmdSymptomSeverityPlant28.value = 0;
    singleViewPlant28Controller.selectedCmdInfectionSourcePlant28.value = '';
    singleViewPlant28Controller.selectedCmdLeafSymptomLocationPlant28.value =
        '';
    singleViewPlant28Controller.selectedCBSDLeafSymptomSeverityPlant28.value =
        0;
    singleViewPlant28Controller.selectCBSDLeafSymptomLocationPlant28.value = '';
    singleViewPlant28Controller.selectedCBSDStemSymptomSeverityPlant28.value =
        0;
    singleViewPlant28Controller.selectedCBSDRootSymptomSeverityPlant28.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant28Controller.mosaicCMDSymptomsPlant28Checked.value = false;
    singleViewPlant28Controller.leafDiscortionCMDSymptomsPlant28Checked.value =
        false;
    singleViewPlant28Controller.veinClearingCMDSymptomsPlant28Checked.value =
        false;
    singleViewPlant28Controller.chloroticBlotchCMDSymptomsPlant28Checked.value =
        false;
    singleViewPlant28Controller.filiformsCMDSymptomsPlant28Checked.value =
        false;
    singleViewPlant28Controller.diebackCMDSymptomsPlant28Checked.value = false;

    //Plant29
// Clear tous les champs liés à singleViewPlant29Controller
    singleViewPlant29Controller.tnawl1Plant29Controller.clear();
    singleViewPlant29Controller.tnawl2Plant29Controller.clear();
    singleViewPlant29Controller.tnawl3Plant29Controller.clear();
    singleViewPlant29Controller.tnawl4Plant29Controller.clear();
    singleViewPlant29Controller.tnawl5Plant29Controller.clear();
    singleViewPlant29Controller.cmdSystemicityNISControllerPlant29.clear();
    singleViewPlant29Controller.cmdSystemicityTNSControllerPlant29.clear();
    singleViewPlant29Controller.cmdAdditionalNotesPlant29Controller.clear();
    singleViewPlant29Controller.cbsdAdditionalNotesPlant29Controller.clear();
    singleViewPlant29Controller.sbnPlant29Controller.clear();
    singleViewPlant29Controller.msiPlant29Controller.clear();
    singleViewPlant29Controller.selectedPlant29Cultivar.value = '';
    singleViewPlant29Controller.whiteflyCountChoicePlant29.value = '';
    singleViewPlant29Controller.selectedCmdSymptomSeverityPlant29.value = 0;
    singleViewPlant29Controller.selectedCmdInfectionSourcePlant29.value = '';
    singleViewPlant29Controller.selectedCmdLeafSymptomLocationPlant29.value =
        '';
    singleViewPlant29Controller.selectedCBSDLeafSymptomSeverityPlant29.value =
        0;
    singleViewPlant29Controller.selectCBSDLeafSymptomLocationPlant29.value = '';
    singleViewPlant29Controller.selectedCBSDStemSymptomSeverityPlant29.value =
        0;
    singleViewPlant29Controller.selectedCBSDRootSymptomSeverityPlant29.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant29Controller.mosaicCMDSymptomsPlant29Checked.value = false;
    singleViewPlant29Controller.leafDiscortionCMDSymptomsPlant29Checked.value =
        false;
    singleViewPlant29Controller.veinClearingCMDSymptomsPlant29Checked.value =
        false;
    singleViewPlant29Controller.chloroticBlotchCMDSymptomsPlant29Checked.value =
        false;
    singleViewPlant29Controller.filiformsCMDSymptomsPlant29Checked.value =
        false;
    singleViewPlant29Controller.diebackCMDSymptomsPlant29Checked.value = false;

    //Plant30
// Clear tous les champs liés à singleViewPlant30Controller
    singleViewPlant30Controller.tnawl1Plant30Controller.clear();
    singleViewPlant30Controller.tnawl2Plant30Controller.clear();
    singleViewPlant30Controller.tnawl3Plant30Controller.clear();
    singleViewPlant30Controller.tnawl4Plant30Controller.clear();
    singleViewPlant30Controller.tnawl5Plant30Controller.clear();
    singleViewPlant30Controller.cmdSystemicityNISControllerPlant30.clear();
    singleViewPlant30Controller.cmdSystemicityTNSControllerPlant30.clear();
    singleViewPlant30Controller.cmdAdditionalNotesPlant30Controller.clear();
    singleViewPlant30Controller.cbsdAdditionalNotesPlant30Controller.clear();
    singleViewPlant30Controller.sbnPlant30Controller.clear();
    singleViewPlant30Controller.msiPlant30Controller.clear();
    singleViewPlant30Controller.selectedPlant30Cultivar.value = '';
    singleViewPlant30Controller.whiteflyCountChoicePlant30.value = '';
    singleViewPlant30Controller.selectedCmdSymptomSeverityPlant30.value = 0;
    singleViewPlant30Controller.selectedCmdInfectionSourcePlant30.value = '';
    singleViewPlant30Controller.selectedCmdLeafSymptomLocationPlant30.value =
        '';
    singleViewPlant30Controller.selectedCBSDLeafSymptomSeverityPlant30.value =
        0;
    singleViewPlant30Controller.selectCBSDLeafSymptomLocationPlant30.value = '';
    singleViewPlant30Controller.selectedCBSDStemSymptomSeverityPlant30.value =
        0;
    singleViewPlant30Controller.selectedCBSDRootSymptomSeverityPlant30.value =
        0;
// Clear les booléens ou listes de choix
    singleViewPlant30Controller.mosaicCMDSymptomsPlant30Checked.value = false;
    singleViewPlant30Controller.leafDiscortionCMDSymptomsPlant30Checked.value =
        false;
    singleViewPlant30Controller.veinClearingCMDSymptomsPlant30Checked.value =
        false;
    singleViewPlant30Controller.chloroticBlotchCMDSymptomsPlant30Checked.value =
        false;
    singleViewPlant30Controller.filiformsCMDSymptomsPlant30Checked.value =
        false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../data/databases/db_local_banana.dart';
import '../../../../data/models/banana/survey_banana_model.dart';
import 'single_general_information_banana_controller.dart';
import 'single_plant10_banana_controller.dart';
import 'single_plant11_banana_controller.dart';
import 'single_plant12_banana_controller.dart';
import 'single_plant13_banana_controller.dart';
import 'single_plant14_banana_controller.dart';
import 'single_plant15_banana_controller.dart';
import 'single_plant16_banana_controller.dart';
import 'single_plant17_banana_controller.dart';
import 'single_plant18_banana_controller.dart';
import 'single_plant19_banana_controller.dart';
import 'single_plant1_banana_controller.dart';
import 'single_plant20_banana_controller.dart';
import 'single_plant21_banana_controller.dart';
import 'single_plant22_banana_controller.dart';
import 'single_plant23_banana_controller.dart';
import 'single_plant24_banana_controller.dart';
import 'single_plant25_banana_controller.dart';
import 'single_plant26_banana_controller.dart';
import 'single_plant27_banana_controller.dart';
import 'single_plant28_banana_controller.dart';
import 'single_plant29_banana_controller.dart';
import 'single_plant2_banana_controller.dart';
import 'single_plant30_banana_controller.dart';
import 'single_plant3_banana_controller.dart';
import 'single_plant4_banana_controller.dart';
import 'single_plant5_banana_controller.dart';
import 'single_plant6_banana_controller.dart';
import 'single_plant7_banana_controller.dart';
import 'single_plant8_banana_controller.dart';
import 'single_plant9_banana_controller.dart';

class SingleGestionSurveysBananaController extends GetxController {
  //TODO: Implement SingleViewGestionSurveysBananaController

  SingleGeneralInformationBananaController
      singleGeneralInformationControllerBanana =
      Get.put(SingleGeneralInformationBananaController());
  final SinglePlant1BananaController singlePlant1BananaController =
      Get.put(SinglePlant1BananaController());
  final SinglePlant2BananaController singlePlant2BananaController =
      Get.put(SinglePlant2BananaController());
  final SinglePlant3BananaController singlePlant3BananaController =
      Get.put(SinglePlant3BananaController());
  final SinglePlant4BananaController singlePlant4BananaController =
      Get.put(SinglePlant4BananaController());
  final SinglePlant5BananaController singlePlant5BananaController =
      Get.put(SinglePlant5BananaController());
  final SinglePlant6BananaController singlePlant6BananaController =
      Get.put(SinglePlant6BananaController());
  final SinglePlant7BananaController singlePlant7BananaController =
      Get.put(SinglePlant7BananaController());
  final SinglePlant8BananaController singlePlant8BananaController =
      Get.put(SinglePlant8BananaController());
  final SinglePlant9BananaController singlePlant9BananaController =
      Get.put(SinglePlant9BananaController());
  final SinglePlant10BananaController singlePlant10BananaController =
      Get.put(SinglePlant10BananaController());

  final SinglePlant11BananaController singlePlant11BananaController =
      Get.put(SinglePlant11BananaController());

  final SinglePlant12BananaController singlePlant12BananaController =
      Get.put(SinglePlant12BananaController());

  final SinglePlant13BananaController singlePlant13BananaController =
      Get.put(SinglePlant13BananaController());

  final SinglePlant14BananaController singlePlant14BananaController =
      Get.put(SinglePlant14BananaController());

  final SinglePlant15BananaController singlePlant15BananaController =
      Get.put(SinglePlant15BananaController());

  final SinglePlant16BananaController singlePlant16BananaController =
      Get.put(SinglePlant16BananaController());

  final SinglePlant17BananaController singlePlant17BananaController =
      Get.put(SinglePlant17BananaController());

  final SinglePlant18BananaController singlePlant18BananaController =
      Get.put(SinglePlant18BananaController());

  final SinglePlant19BananaController singlePlant19BananaController =
      Get.put(SinglePlant19BananaController());

  final SinglePlant20BananaController singlePlant20BananaController =
      Get.put(SinglePlant20BananaController());

  final SinglePlant21BananaController singlePlant21BananaController =
      Get.put(SinglePlant21BananaController());

  final SinglePlant22BananaController singlePlant22BananaController =
      Get.put(SinglePlant22BananaController());

  final SinglePlant23BananaController singlePlant23BananaController =
      Get.put(SinglePlant23BananaController());

  final SinglePlant24BananaController singlePlant24BananaController =
      Get.put(SinglePlant24BananaController());

  final SinglePlant25BananaController singlePlant25BananaController =
      Get.put(SinglePlant25BananaController());

  final SinglePlant26BananaController singlePlant26BananaController =
      Get.put(SinglePlant26BananaController());

  final SinglePlant27BananaController singlePlant27BananaController =
      Get.put(SinglePlant27BananaController());

  final SinglePlant28BananaController singlePlant28BananaController =
      Get.put(SinglePlant28BananaController());

  final SinglePlant29BananaController singlePlant29BananaController =
      Get.put(SinglePlant29BananaController());

  final SinglePlant30BananaController singlePlant30BananaController =
      Get.put(SinglePlant30BananaController());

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

  var bananaSurveys = <SurveyBananaModel>[].obs;
  late var singleSurveyBanana;
  final DatabaseLocalBanana dbLocalBanana = DatabaseLocalBanana();
  int? currentSurveyId;
  Future<void> fetchedSurveys() async {
    try {
      final fetchedSurveys = await dbLocalBanana.getSurveys();
      bananaSurveys.assignAll(fetchedSurveys);
    } catch (e) {
      Get.snackbar('Erreur', 'Impossible de récupérer les données');
    }
  }

  Future<void> updateSurvey(SurveyBananaModel survey) async {
    if (survey.id == null) {
      print("❌ Erreur : Impossible de mettre à jour un survey sans ID !");
      return;
    }

    int result = await dbLocalBanana.updateSurvey(survey);

    if (result > 0) {
      await fetchedSurveys(); // Rafraîchir les données seulement si la mise à jour réussit
    } else {
      print("⚠️ Aucune ligne mise à jour !");
    }
  }

  Future<SurveyBananaModel?> getSurveyById(int id) async {
    var surveyBanana = await dbLocalBanana.getSurveyById(id);
    if (surveyBanana != null) {
      singleSurveyBanana = surveyBanana; // Mettre à jour l'objet global
      singleGeneralInformationControllerBanana.tmController.text =
          singleSurveyBanana.tmController;
      singleGeneralInformationControllerBanana.lfssController.text =
          singleSurveyBanana.lfssController;
      singleGeneralInformationControllerBanana.lfsfController.text =
          singleSurveyBanana.lfsfController;
      singleGeneralInformationControllerBanana.dciController.text =
          singleSurveyBanana.dciController;
      singleGeneralInformationControllerBanana.fnController.text =
          singleSurveyBanana.fnController;
      singleGeneralInformationControllerBanana.selectedDatePage1.value =
          DateFormat('dd/MM/yyyy').parse(singleSurveyBanana.formattedDatePage1);
      singleGeneralInformationControllerBanana.selectedTimePage1.value =
          TimeOfDay.fromDateTime(
              DateFormat('HH:mm').parse(singleSurveyBanana.formattedTime));

      singleGeneralInformationControllerBanana.spaGPSAutoController.value =
          singleSurveyBanana.spaGPSAutoController;

      singleGeneralInformationControllerBanana.latGPSAutoController.value =
          singleSurveyBanana.latGPSAutoController;

      singleGeneralInformationControllerBanana.longGPSAutoController.value =
          singleSurveyBanana.longGPSAutoController;

      singleGeneralInformationControllerBanana.altGPSAutoController.value =
          singleSurveyBanana.altGPSAutoController;
      singleGeneralInformationControllerBanana.accGPSAutoController.value =
          singleSurveyBanana.accGPSAutoController;

      singleGeneralInformationControllerBanana.selectedOptionNorthSouth.value =
          singleSurveyBanana.selectedOptionNorthSouth;
      singleGeneralInformationControllerBanana.dlaController.text =
          singleSurveyBanana.dlaController;
      singleGeneralInformationControllerBanana.selectedOptionEastWest.value =
          singleSurveyBanana.selectedOptionEastWest;

      singleGeneralInformationControllerBanana.dloController.text =
          singleSurveyBanana.dloController;

      // Charger les valeurs enregistrées pour Pays, Région et District
      singleGeneralInformationControllerBanana.selectedInstitution.value =
          singleSurveyBanana.selectedInstitution;
      singleGeneralInformationControllerBanana.selectedCountry.value =
          singleSurveyBanana.selectedCountry;
      singleGeneralInformationControllerBanana.selectedRegion.value =
          singleSurveyBanana.selectedRegion;
      singleGeneralInformationControllerBanana.selectedDistrict.value =
          singleSurveyBanana.selectedDistrict;
      singleGeneralInformationControllerBanana.falGPSController.text =
          singleSurveyBanana.falGPSController;
      singleGeneralInformationControllerBanana.locationVillageController.text =
          singleSurveyBanana.locationVillageController;
      singleGeneralInformationControllerBanana.agroZone.value =
          singleSurveyBanana.agroZone;
      singleGeneralInformationControllerBanana.falGPSController.text =
          singleSurveyBanana.falGPSController;
      singleGeneralInformationControllerBanana.dtslfsController.text =
          singleSurveyBanana.dtslfsController;
      singleGeneralInformationControllerBanana.ncfpslfsController.text =
          singleSurveyBanana.ncfpslfsController;
      singleGeneralInformationControllerBanana.cropAgeController.text =
          singleSurveyBanana.cropAgeController;
      singleGeneralInformationControllerBanana.interWithinFieldController.text =
          singleSurveyBanana.interWithinFieldController;
      singleGeneralInformationControllerBanana.cropAroundFieldController.text =
          singleSurveyBanana.cropAroundFieldController;
      singleGeneralInformationControllerBanana.managedUnmanaged.value =
          singleSurveyBanana.managedUnmanaged;
      singleGeneralInformationControllerBanana.weediness.value =
          singleSurveyBanana.weediness;
      singleGeneralInformationControllerBanana.productionType.value =
          singleSurveyBanana.productionType;
      singleGeneralInformationControllerBanana.otherProductionTypeController
          .text = singleSurveyBanana.otherProductionTypeController;
      singleGeneralInformationControllerBanana.afsController.text =
          singleSurveyBanana.afsController;
      singleGeneralInformationControllerBanana.selectedFieldAreaUnit.value =
          singleSurveyBanana.selectedFieldAreaUnit;
      singleGeneralInformationControllerBanana.selectedImageFarmPath.value =
          singleSurveyBanana.imageFarmPath;
      // print('✅ Image Path loaded: ${singleSurveyBanana.imageFarmPath}');
      singleGeneralInformationControllerBanana.selectedImageFarmSize.value =
          singleSurveyBanana.imageFarmSize;
      // print('✅ Image Size loaded: ${singleSurveyBanana.imageFarmSize}');
      //Plant 01
      singlePlant1BananaController.totalSuckerNumberPlant1Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant1Controller).toString();
      singlePlant1BananaController.surveyedSuckerPlant1Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant1Controller).toString();
      singlePlant1BananaController.selectedOptionDiseaseStatePlant1.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant1;
      singlePlant1BananaController.no_symptomsPlant1.value =
          singleSurveyBanana.no_symptomsPlant1 == 'true' ? true : false;
      singlePlant1BananaController.bunchingPlant1.value =
          singleSurveyBanana.bunchingPlant1 == 'true' ? true : false;
      singlePlant1BananaController.dotDashSymptomsOnLeavesPlant1.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant1 == 'true'
              ? true
              : false;
      singlePlant1BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked ==
              'true'
          ? true
          : false;
      singlePlant1BananaController.selectedOptionSeverityScorePlant1.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant1;
      singlePlant1BananaController.selectedOptionVarietyPlant1.value =
          singleSurveyBanana.selectedOptionVarietyPlant1;
      singlePlant1BananaController.localVarietyOtherPlant1Controller.text =
          singleSurveyBanana.localVarietyOtherPlant1Controller;

      singlePlant1BananaController.selectedImagePlant1Path.value =
          singleSurveyBanana.selectedImagePlant1Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant1Path}');
      singlePlant1BananaController.selectedImagePlant1Size.value =
          singleSurveyBanana.selectedImagePlant1Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant1Size}');

      singlePlant1BananaController
              .numberOfWinglessColoniesLeafSheathPlant1.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant1)
              .toString();
      singlePlant1BananaController.numberOfWingedColoniesLeafSheathPlant1.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant1)
              .toString();
      singlePlant1BananaController.numberOfWinglessColoniesNeckPlant1.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant1).toString();
      singlePlant1BananaController.numberOfWingedColoniesNeckPlant1.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant1).toString();
      singlePlant1BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant1.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant1)
              .toString();
      singlePlant1BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant1.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant1)
              .toString();
      singlePlant1BananaController.selectedOptionCMVPlant1.value =
          singleSurveyBanana.selectedOptionCMVPlant1;
      singlePlant1BananaController.selectedOptionBSVPlant1.value =
          singleSurveyBanana.selectedOptionBSVPlant1;
      singlePlant1BananaController.selectedOptionBXWPlant1.value =
          singleSurveyBanana.selectedOptionBXWPlant1;
      singlePlant1BananaController.selectedOptionSigatokaPlant1.value =
          singleSurveyBanana.selectedOptionSigatokaPlant1;
      singlePlant1BananaController.selectedOptionFusariumWiltPlant1.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant1;
      singlePlant1BananaController.sampleCollectedPlant1Controller.text =
          singleSurveyBanana.sampleCollectedPlant1Controller;

      //Plant 02
      singlePlant2BananaController.totalSuckerNumberPlant2Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant2Controller).toString();
      singlePlant2BananaController.surveyedSuckerPlant2Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant2Controller).toString();
      singlePlant2BananaController.selectedOptionDiseaseStatePlant2.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant2;
      singlePlant2BananaController.no_symptomsPlant2.value =
          singleSurveyBanana.no_symptomsPlant2 == 'true' ? true : false;
      singlePlant2BananaController.bunchingPlant2.value =
          singleSurveyBanana.bunchingPlant2 == 'true' ? true : false;
      singlePlant2BananaController.dotDashSymptomsOnLeavesPlant2.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant2 == 'true'
              ? true
              : false;
      singlePlant2BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked ==
              'true'
          ? true
          : false;
      singlePlant2BananaController.selectedOptionSeverityScorePlant2.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant2;
      singlePlant2BananaController.selectedOptionVarietyPlant2.value =
          singleSurveyBanana.selectedOptionVarietyPlant2;
      singlePlant2BananaController.localVarietyOtherPlant2Controller.text =
          singleSurveyBanana.localVarietyOtherPlant2Controller;

      singlePlant2BananaController.selectedImagePlant2Path.value =
          singleSurveyBanana.selectedImagePlant2Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant2Path}');
      singlePlant2BananaController.selectedImagePlant2Size.value =
          singleSurveyBanana.selectedImagePlant2Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant2Size}');

      singlePlant2BananaController
              .numberOfWinglessColoniesLeafSheathPlant2.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant2)
              .toString();
      singlePlant2BananaController.numberOfWingedColoniesLeafSheathPlant2.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant2)
              .toString();
      singlePlant2BananaController.numberOfWinglessColoniesNeckPlant2.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant2).toString();
      singlePlant2BananaController.numberOfWingedColoniesNeckPlant2.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant2).toString();
      singlePlant2BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant2.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant2)
              .toString();
      singlePlant2BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant2.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant2)
              .toString();
      singlePlant2BananaController.selectedOptionCMVPlant2.value =
          singleSurveyBanana.selectedOptionCMVPlant2;
      singlePlant2BananaController.selectedOptionBSVPlant2.value =
          singleSurveyBanana.selectedOptionBSVPlant2;
      singlePlant2BananaController.selectedOptionBXWPlant2.value =
          singleSurveyBanana.selectedOptionBXWPlant2;
      singlePlant2BananaController.selectedOptionSigatokaPlant2.value =
          singleSurveyBanana.selectedOptionSigatokaPlant2;
      singlePlant2BananaController.selectedOptionFusariumWiltPlant2.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant2;
      singlePlant2BananaController.sampleCollectedPlant2Controller.text =
          singleSurveyBanana.sampleCollectedPlant2Controller;

      //Plant 03
      singlePlant3BananaController.totalSuckerNumberPlant3Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant3Controller).toString();
      singlePlant3BananaController.surveyedSuckerPlant3Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant3Controller).toString();
      singlePlant3BananaController.selectedOptionDiseaseStatePlant3.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant3;
      singlePlant3BananaController.no_symptomsPlant3.value =
          singleSurveyBanana.no_symptomsPlant3 == 'true' ? true : false;
      singlePlant3BananaController.bunchingPlant3.value =
          singleSurveyBanana.bunchingPlant3 == 'true' ? true : false;
      singlePlant3BananaController.dotDashSymptomsOnLeavesPlant3.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant3 == 'true'
              ? true
              : false;
      singlePlant3BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked ==
              'true'
          ? true
          : false;
      singlePlant3BananaController.selectedOptionSeverityScorePlant3.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant3;
      singlePlant3BananaController.selectedOptionVarietyPlant3.value =
          singleSurveyBanana.selectedOptionVarietyPlant3;
      singlePlant3BananaController.localVarietyOtherPlant3Controller.text =
          singleSurveyBanana.localVarietyOtherPlant3Controller;

      singlePlant3BananaController.selectedImagePlant3Path.value =
          singleSurveyBanana.selectedImagePlant3Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant3Path}');
      singlePlant3BananaController.selectedImagePlant3Size.value =
          singleSurveyBanana.selectedImagePlant3Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant3Size}');

      singlePlant3BananaController
              .numberOfWinglessColoniesLeafSheathPlant3.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant3)
              .toString();
      singlePlant3BananaController.numberOfWingedColoniesLeafSheathPlant3.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant3)
              .toString();
      singlePlant3BananaController.numberOfWinglessColoniesNeckPlant3.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant3).toString();
      singlePlant3BananaController.numberOfWingedColoniesNeckPlant3.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant3).toString();
      singlePlant3BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant3.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant3)
              .toString();
      singlePlant3BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant3.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant3)
              .toString();
      singlePlant3BananaController.selectedOptionCMVPlant3.value =
          singleSurveyBanana.selectedOptionCMVPlant3;
      singlePlant3BananaController.selectedOptionBSVPlant3.value =
          singleSurveyBanana.selectedOptionBSVPlant3;
      singlePlant3BananaController.selectedOptionBXWPlant3.value =
          singleSurveyBanana.selectedOptionBXWPlant3;
      singlePlant3BananaController.selectedOptionSigatokaPlant3.value =
          singleSurveyBanana.selectedOptionSigatokaPlant3;
      singlePlant3BananaController.selectedOptionFusariumWiltPlant3.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant3;
      singlePlant3BananaController.sampleCollectedPlant3Controller.text =
          singleSurveyBanana.sampleCollectedPlant3Controller;

      //Plant 04
      singlePlant4BananaController.totalSuckerNumberPlant4Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant4Controller).toString();
      singlePlant4BananaController.surveyedSuckerPlant4Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant4Controller).toString();
      singlePlant4BananaController.selectedOptionDiseaseStatePlant4.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant4;
      singlePlant4BananaController.no_symptomsPlant4.value =
          singleSurveyBanana.no_symptomsPlant4 == 'true' ? true : false;
      singlePlant4BananaController.bunchingPlant4.value =
          singleSurveyBanana.bunchingPlant4 == 'true' ? true : false;
      singlePlant4BananaController.dotDashSymptomsOnLeavesPlant4.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant4 == 'true'
              ? true
              : false;
      singlePlant4BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked ==
              'true'
          ? true
          : false;
      singlePlant4BananaController.selectedOptionSeverityScorePlant4.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant4;
      singlePlant4BananaController.selectedOptionVarietyPlant4.value =
          singleSurveyBanana.selectedOptionVarietyPlant4;
      singlePlant4BananaController.localVarietyOtherPlant4Controller.text =
          singleSurveyBanana.localVarietyOtherPlant4Controller;

      singlePlant4BananaController.selectedImagePlant4Path.value =
          singleSurveyBanana.selectedImagePlant4Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant4Path}');
      singlePlant4BananaController.selectedImagePlant4Size.value =
          singleSurveyBanana.selectedImagePlant4Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant4Size}');

      singlePlant4BananaController
              .numberOfWinglessColoniesLeafSheathPlant4.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant4)
              .toString();
      singlePlant4BananaController.numberOfWingedColoniesLeafSheathPlant4.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant4)
              .toString();
      singlePlant4BananaController.numberOfWinglessColoniesNeckPlant4.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant4).toString();
      singlePlant4BananaController.numberOfWingedColoniesNeckPlant4.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant4).toString();
      singlePlant4BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant4.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant4)
              .toString();
      singlePlant4BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant4.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant4)
              .toString();
      singlePlant4BananaController.selectedOptionCMVPlant4.value =
          singleSurveyBanana.selectedOptionCMVPlant4;
      singlePlant4BananaController.selectedOptionBSVPlant4.value =
          singleSurveyBanana.selectedOptionBSVPlant4;
      singlePlant4BananaController.selectedOptionBXWPlant4.value =
          singleSurveyBanana.selectedOptionBXWPlant4;
      singlePlant4BananaController.selectedOptionSigatokaPlant4.value =
          singleSurveyBanana.selectedOptionSigatokaPlant4;
      singlePlant4BananaController.selectedOptionFusariumWiltPlant4.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant4;
      singlePlant4BananaController.sampleCollectedPlant4Controller.text =
          singleSurveyBanana.sampleCollectedPlant4Controller;

      //Plant 05
      singlePlant5BananaController.totalSuckerNumberPlant5Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant5Controller).toString();
      singlePlant5BananaController.surveyedSuckerPlant5Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant5Controller).toString();
      singlePlant5BananaController.selectedOptionDiseaseStatePlant5.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant5;
      singlePlant5BananaController.no_symptomsPlant5.value =
          singleSurveyBanana.no_symptomsPlant5 == 'true' ? true : false;
      singlePlant5BananaController.bunchingPlant5.value =
          singleSurveyBanana.bunchingPlant5 == 'true' ? true : false;
      singlePlant5BananaController.dotDashSymptomsOnLeavesPlant5.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant5 == 'true'
              ? true
              : false;
      singlePlant5BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked ==
              'true'
          ? true
          : false;
      singlePlant5BananaController.selectedOptionSeverityScorePlant5.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant5;
      singlePlant5BananaController.selectedOptionVarietyPlant5.value =
          singleSurveyBanana.selectedOptionVarietyPlant5;
      singlePlant5BananaController.localVarietyOtherPlant5Controller.text =
          singleSurveyBanana.localVarietyOtherPlant5Controller;

      singlePlant5BananaController.selectedImagePlant5Path.value =
          singleSurveyBanana.selectedImagePlant5Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant5Path}');
      singlePlant5BananaController.selectedImagePlant5Size.value =
          singleSurveyBanana.selectedImagePlant5Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant5Size}');

      singlePlant5BananaController
              .numberOfWinglessColoniesLeafSheathPlant5.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant5)
              .toString();
      singlePlant5BananaController.numberOfWingedColoniesLeafSheathPlant5.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant5)
              .toString();
      singlePlant5BananaController.numberOfWinglessColoniesNeckPlant5.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant5).toString();
      singlePlant5BananaController.numberOfWingedColoniesNeckPlant5.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant5).toString();
      singlePlant5BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant5.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant5)
              .toString();
      singlePlant5BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant5.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant5)
              .toString();
      singlePlant5BananaController.selectedOptionCMVPlant5.value =
          singleSurveyBanana.selectedOptionCMVPlant5;
      singlePlant5BananaController.selectedOptionBSVPlant5.value =
          singleSurveyBanana.selectedOptionBSVPlant5;
      singlePlant5BananaController.selectedOptionBXWPlant5.value =
          singleSurveyBanana.selectedOptionBXWPlant5;
      singlePlant5BananaController.selectedOptionSigatokaPlant5.value =
          singleSurveyBanana.selectedOptionSigatokaPlant5;
      singlePlant5BananaController.selectedOptionFusariumWiltPlant5.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant5;
      singlePlant5BananaController.sampleCollectedPlant5Controller.text =
          singleSurveyBanana.sampleCollectedPlant5Controller;

      //Plant 06
      singlePlant6BananaController.totalSuckerNumberPlant6Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant6Controller).toString();
      singlePlant6BananaController.surveyedSuckerPlant6Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant6Controller).toString();
      singlePlant6BananaController.selectedOptionDiseaseStatePlant6.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant6;
      singlePlant6BananaController.no_symptomsPlant6.value =
          singleSurveyBanana.no_symptomsPlant6 == 'true' ? true : false;
      singlePlant6BananaController.bunchingPlant6.value =
          singleSurveyBanana.bunchingPlant6 == 'true' ? true : false;
      singlePlant6BananaController.dotDashSymptomsOnLeavesPlant6.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant6 == 'true'
              ? true
              : false;
      singlePlant6BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked ==
              'true'
          ? true
          : false;
      singlePlant6BananaController.selectedOptionSeverityScorePlant6.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant6;
      singlePlant6BananaController.selectedOptionVarietyPlant6.value =
          singleSurveyBanana.selectedOptionVarietyPlant6;
      singlePlant6BananaController.localVarietyOtherPlant6Controller.text =
          singleSurveyBanana.localVarietyOtherPlant6Controller;

      singlePlant6BananaController.selectedImagePlant6Path.value =
          singleSurveyBanana.selectedImagePlant6Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant6Path}');
      singlePlant6BananaController.selectedImagePlant6Size.value =
          singleSurveyBanana.selectedImagePlant6Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant6Size}');

      singlePlant6BananaController
              .numberOfWinglessColoniesLeafSheathPlant6.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant6)
              .toString();
      singlePlant6BananaController.numberOfWingedColoniesLeafSheathPlant6.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant6)
              .toString();
      singlePlant6BananaController.numberOfWinglessColoniesNeckPlant6.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant6).toString();
      singlePlant6BananaController.numberOfWingedColoniesNeckPlant6.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant6).toString();
      singlePlant6BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant6.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant6)
              .toString();
      singlePlant6BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant6.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant6)
              .toString();
      singlePlant6BananaController.selectedOptionCMVPlant6.value =
          singleSurveyBanana.selectedOptionCMVPlant6;
      singlePlant6BananaController.selectedOptionBSVPlant6.value =
          singleSurveyBanana.selectedOptionBSVPlant6;
      singlePlant6BananaController.selectedOptionBXWPlant6.value =
          singleSurveyBanana.selectedOptionBXWPlant6;
      singlePlant6BananaController.selectedOptionSigatokaPlant6.value =
          singleSurveyBanana.selectedOptionSigatokaPlant6;
      singlePlant6BananaController.selectedOptionFusariumWiltPlant6.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant6;
      singlePlant6BananaController.sampleCollectedPlant6Controller.text =
          singleSurveyBanana.sampleCollectedPlant6Controller;

      //Plant 07
      singlePlant7BananaController.totalSuckerNumberPlant7Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant7Controller).toString();
      singlePlant7BananaController.surveyedSuckerPlant7Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant7Controller).toString();
      singlePlant7BananaController.selectedOptionDiseaseStatePlant7.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant7;
      singlePlant7BananaController.no_symptomsPlant7.value =
          singleSurveyBanana.no_symptomsPlant7 == 'true' ? true : false;
      singlePlant7BananaController.bunchingPlant7.value =
          singleSurveyBanana.bunchingPlant7 == 'true' ? true : false;
      singlePlant7BananaController.dotDashSymptomsOnLeavesPlant7.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant7 == 'true'
              ? true
              : false;
      singlePlant7BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked ==
              'true'
          ? true
          : false;
      singlePlant7BananaController.selectedOptionSeverityScorePlant7.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant7;
      singlePlant7BananaController.selectedOptionVarietyPlant7.value =
          singleSurveyBanana.selectedOptionVarietyPlant7;
      singlePlant7BananaController.localVarietyOtherPlant7Controller.text =
          singleSurveyBanana.localVarietyOtherPlant7Controller;

      singlePlant7BananaController.selectedImagePlant7Path.value =
          singleSurveyBanana.selectedImagePlant7Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant7Path}');
      singlePlant7BananaController.selectedImagePlant7Size.value =
          singleSurveyBanana.selectedImagePlant7Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant7Size}');

      singlePlant7BananaController
              .numberOfWinglessColoniesLeafSheathPlant7.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant7)
              .toString();
      singlePlant7BananaController.numberOfWingedColoniesLeafSheathPlant7.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant7)
              .toString();
      singlePlant7BananaController.numberOfWinglessColoniesNeckPlant7.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant7).toString();
      singlePlant7BananaController.numberOfWingedColoniesNeckPlant7.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant7).toString();
      singlePlant7BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant7.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant7)
              .toString();
      singlePlant7BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant7.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant7)
              .toString();
      singlePlant7BananaController.selectedOptionCMVPlant7.value =
          singleSurveyBanana.selectedOptionCMVPlant7;
      singlePlant7BananaController.selectedOptionBSVPlant7.value =
          singleSurveyBanana.selectedOptionBSVPlant7;
      singlePlant7BananaController.selectedOptionBXWPlant7.value =
          singleSurveyBanana.selectedOptionBXWPlant7;
      singlePlant7BananaController.selectedOptionSigatokaPlant7.value =
          singleSurveyBanana.selectedOptionSigatokaPlant7;
      singlePlant7BananaController.selectedOptionFusariumWiltPlant7.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant7;
      singlePlant7BananaController.sampleCollectedPlant7Controller.text =
          singleSurveyBanana.sampleCollectedPlant7Controller;

      //Plant 08
      singlePlant8BananaController.totalSuckerNumberPlant8Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant8Controller).toString();
      singlePlant8BananaController.surveyedSuckerPlant8Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant8Controller).toString();
      singlePlant8BananaController.selectedOptionDiseaseStatePlant8.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant8;
      singlePlant8BananaController.no_symptomsPlant8.value =
          singleSurveyBanana.no_symptomsPlant8 == 'true' ? true : false;
      singlePlant8BananaController.bunchingPlant8.value =
          singleSurveyBanana.bunchingPlant8 == 'true' ? true : false;
      singlePlant8BananaController.dotDashSymptomsOnLeavesPlant8.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant8 == 'true'
              ? true
              : false;
      singlePlant8BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked ==
              'true'
          ? true
          : false;
      singlePlant8BananaController.selectedOptionSeverityScorePlant8.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant8;
      singlePlant8BananaController.selectedOptionVarietyPlant8.value =
          singleSurveyBanana.selectedOptionVarietyPlant8;
      singlePlant8BananaController.localVarietyOtherPlant8Controller.text =
          singleSurveyBanana.localVarietyOtherPlant8Controller;

      singlePlant8BananaController.selectedImagePlant8Path.value =
          singleSurveyBanana.selectedImagePlant8Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant8Path}');
      singlePlant8BananaController.selectedImagePlant8Size.value =
          singleSurveyBanana.selectedImagePlant8Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant8Size}');

      singlePlant8BananaController
              .numberOfWinglessColoniesLeafSheathPlant8.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant8)
              .toString();
      singlePlant8BananaController.numberOfWingedColoniesLeafSheathPlant8.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant8)
              .toString();
      singlePlant8BananaController.numberOfWinglessColoniesNeckPlant8.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant8).toString();
      singlePlant8BananaController.numberOfWingedColoniesNeckPlant8.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant8).toString();
      singlePlant8BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant8.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant8)
              .toString();
      singlePlant8BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant8.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant8)
              .toString();
      singlePlant8BananaController.selectedOptionCMVPlant8.value =
          singleSurveyBanana.selectedOptionCMVPlant8;
      singlePlant8BananaController.selectedOptionBSVPlant8.value =
          singleSurveyBanana.selectedOptionBSVPlant8;
      singlePlant8BananaController.selectedOptionBXWPlant8.value =
          singleSurveyBanana.selectedOptionBXWPlant8;
      singlePlant8BananaController.selectedOptionSigatokaPlant8.value =
          singleSurveyBanana.selectedOptionSigatokaPlant8;
      singlePlant8BananaController.selectedOptionFusariumWiltPlant8.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant8;
      singlePlant8BananaController.sampleCollectedPlant8Controller.text =
          singleSurveyBanana.sampleCollectedPlant8Controller;

      //Plant 09
      singlePlant9BananaController.totalSuckerNumberPlant9Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant9Controller).toString();
      singlePlant9BananaController.surveyedSuckerPlant9Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant9Controller).toString();
      singlePlant9BananaController.selectedOptionDiseaseStatePlant9.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant9;
      singlePlant9BananaController.no_symptomsPlant9.value =
          singleSurveyBanana.no_symptomsPlant9 == 'true' ? true : false;
      singlePlant9BananaController.bunchingPlant9.value =
          singleSurveyBanana.bunchingPlant9 == 'true' ? true : false;
      singlePlant9BananaController.dotDashSymptomsOnLeavesPlant9.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant9 == 'true'
              ? true
              : false;
      singlePlant9BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked ==
              'true'
          ? true
          : false;
      singlePlant9BananaController.selectedOptionSeverityScorePlant9.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant9;
      singlePlant9BananaController.selectedOptionVarietyPlant9.value =
          singleSurveyBanana.selectedOptionVarietyPlant9;
      singlePlant9BananaController.localVarietyOtherPlant9Controller.text =
          singleSurveyBanana.localVarietyOtherPlant9Controller;

      singlePlant9BananaController.selectedImagePlant9Path.value =
          singleSurveyBanana.selectedImagePlant9Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant9Path}');
      singlePlant9BananaController.selectedImagePlant9Size.value =
          singleSurveyBanana.selectedImagePlant9Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant9Size}');

      singlePlant9BananaController
              .numberOfWinglessColoniesLeafSheathPlant9.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant9)
              .toString();
      singlePlant9BananaController.numberOfWingedColoniesLeafSheathPlant9.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant9)
              .toString();
      singlePlant9BananaController.numberOfWinglessColoniesNeckPlant9.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant9).toString();
      singlePlant9BananaController.numberOfWingedColoniesNeckPlant9.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant9).toString();
      singlePlant9BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant9.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant9)
              .toString();
      singlePlant9BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant9.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant9)
              .toString();
      singlePlant9BananaController.selectedOptionCMVPlant9.value =
          singleSurveyBanana.selectedOptionCMVPlant9;
      singlePlant9BananaController.selectedOptionBSVPlant9.value =
          singleSurveyBanana.selectedOptionBSVPlant9;
      singlePlant9BananaController.selectedOptionBXWPlant9.value =
          singleSurveyBanana.selectedOptionBXWPlant9;
      singlePlant9BananaController.selectedOptionSigatokaPlant9.value =
          singleSurveyBanana.selectedOptionSigatokaPlant9;
      singlePlant9BananaController.selectedOptionFusariumWiltPlant9.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant9;
      singlePlant9BananaController.sampleCollectedPlant9Controller.text =
          singleSurveyBanana.sampleCollectedPlant9Controller;

      //Plant 10
      singlePlant10BananaController.totalSuckerNumberPlant10Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant10Controller).toString();
      singlePlant10BananaController.surveyedSuckerPlant10Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant10Controller).toString();
      singlePlant10BananaController.selectedOptionDiseaseStatePlant10.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant10;
      singlePlant10BananaController.no_symptomsPlant10.value =
          singleSurveyBanana.no_symptomsPlant10 == 'true' ? true : false;
      singlePlant10BananaController.bunchingPlant10.value =
          singleSurveyBanana.bunchingPlant10 == 'true' ? true : false;
      singlePlant10BananaController.dotDashSymptomsOnLeavesPlant10.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant10 == 'true'
              ? true
              : false;
      singlePlant10BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked ==
              'true'
          ? true
          : false;
      singlePlant10BananaController.selectedOptionSeverityScorePlant10.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant10;
      singlePlant10BananaController.selectedOptionVarietyPlant10.value =
          singleSurveyBanana.selectedOptionVarietyPlant10;
      singlePlant10BananaController.localVarietyOtherPlant10Controller.text =
          singleSurveyBanana.localVarietyOtherPlant10Controller;

      singlePlant10BananaController.selectedImagePlant10Path.value =
          singleSurveyBanana.selectedImagePlant10Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant10Path}');
      singlePlant10BananaController.selectedImagePlant10Size.value =
          singleSurveyBanana.selectedImagePlant10Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant10Size}');

      singlePlant10BananaController
              .numberOfWinglessColoniesLeafSheathPlant10.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant10)
              .toString();
      singlePlant10BananaController
              .numberOfWingedColoniesLeafSheathPlant10.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant10)
              .toString();
      singlePlant10BananaController.numberOfWinglessColoniesNeckPlant10.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant10).toString();
      singlePlant10BananaController.numberOfWingedColoniesNeckPlant10.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant10).toString();
      singlePlant10BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant10.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant10)
              .toString();
      singlePlant10BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant10.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant10)
              .toString();
      singlePlant10BananaController.selectedOptionCMVPlant10.value =
          singleSurveyBanana.selectedOptionCMVPlant10;
      singlePlant10BananaController.selectedOptionBSVPlant10.value =
          singleSurveyBanana.selectedOptionBSVPlant10;
      singlePlant10BananaController.selectedOptionBXWPlant10.value =
          singleSurveyBanana.selectedOptionBXWPlant10;
      singlePlant10BananaController.selectedOptionSigatokaPlant10.value =
          singleSurveyBanana.selectedOptionSigatokaPlant10;
      singlePlant10BananaController.selectedOptionFusariumWiltPlant10.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant10;
      singlePlant10BananaController.sampleCollectedPlant10Controller.text =
          singleSurveyBanana.sampleCollectedPlant10Controller;

      //Plant 11
      singlePlant11BananaController.totalSuckerNumberPlant11Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant11Controller).toString();
      singlePlant11BananaController.surveyedSuckerPlant11Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant11Controller).toString();
      singlePlant11BananaController.selectedOptionDiseaseStatePlant11.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant11;
      singlePlant11BananaController.no_symptomsPlant11.value =
          singleSurveyBanana.no_symptomsPlant11 == 'true' ? true : false;
      singlePlant11BananaController.bunchingPlant11.value =
          singleSurveyBanana.bunchingPlant11 == 'true' ? true : false;
      singlePlant11BananaController.dotDashSymptomsOnLeavesPlant11.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant11 == 'true'
              ? true
              : false;
      singlePlant11BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked ==
              'true'
          ? true
          : false;
      singlePlant11BananaController.selectedOptionSeverityScorePlant11.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant11;
      singlePlant11BananaController.selectedOptionVarietyPlant11.value =
          singleSurveyBanana.selectedOptionVarietyPlant11;
      singlePlant11BananaController.localVarietyOtherPlant11Controller.text =
          singleSurveyBanana.localVarietyOtherPlant11Controller;

      singlePlant11BananaController.selectedImagePlant11Path.value =
          singleSurveyBanana.selectedImagePlant11Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant11Path}');
      singlePlant11BananaController.selectedImagePlant11Size.value =
          singleSurveyBanana.selectedImagePlant11Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant11Size}');

      singlePlant11BananaController
              .numberOfWinglessColoniesLeafSheathPlant11.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant11)
              .toString();
      singlePlant11BananaController
              .numberOfWingedColoniesLeafSheathPlant11.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant11)
              .toString();
      singlePlant11BananaController.numberOfWinglessColoniesNeckPlant11.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant11).toString();
      singlePlant11BananaController.numberOfWingedColoniesNeckPlant11.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant11).toString();
      singlePlant11BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant11.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant11)
              .toString();
      singlePlant11BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant11.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant11)
              .toString();
      singlePlant11BananaController.selectedOptionCMVPlant11.value =
          singleSurveyBanana.selectedOptionCMVPlant11;
      singlePlant11BananaController.selectedOptionBSVPlant11.value =
          singleSurveyBanana.selectedOptionBSVPlant11;
      singlePlant11BananaController.selectedOptionBXWPlant11.value =
          singleSurveyBanana.selectedOptionBXWPlant11;
      singlePlant11BananaController.selectedOptionSigatokaPlant11.value =
          singleSurveyBanana.selectedOptionSigatokaPlant11;
      singlePlant11BananaController.selectedOptionFusariumWiltPlant11.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant11;
      singlePlant11BananaController.sampleCollectedPlant11Controller.text =
          singleSurveyBanana.sampleCollectedPlant11Controller;

      //Plant 12
      singlePlant12BananaController.totalSuckerNumberPlant12Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant12Controller).toString();
      singlePlant12BananaController.surveyedSuckerPlant12Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant12Controller).toString();
      singlePlant12BananaController.selectedOptionDiseaseStatePlant12.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant12;
      singlePlant12BananaController.no_symptomsPlant12.value =
          singleSurveyBanana.no_symptomsPlant12 == 'true' ? true : false;
      singlePlant12BananaController.bunchingPlant12.value =
          singleSurveyBanana.bunchingPlant12 == 'true' ? true : false;
      singlePlant12BananaController.dotDashSymptomsOnLeavesPlant12.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant12 == 'true'
              ? true
              : false;
      singlePlant12BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked ==
              'true'
          ? true
          : false;
      singlePlant12BananaController.selectedOptionSeverityScorePlant12.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant12;
      singlePlant12BananaController.selectedOptionVarietyPlant12.value =
          singleSurveyBanana.selectedOptionVarietyPlant12;
      singlePlant12BananaController.localVarietyOtherPlant12Controller.text =
          singleSurveyBanana.localVarietyOtherPlant12Controller;

      singlePlant12BananaController.selectedImagePlant12Path.value =
          singleSurveyBanana.selectedImagePlant12Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant12Path}');
      singlePlant12BananaController.selectedImagePlant12Size.value =
          singleSurveyBanana.selectedImagePlant12Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant12Size}');

      singlePlant12BananaController
              .numberOfWinglessColoniesLeafSheathPlant12.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant12)
              .toString();
      singlePlant12BananaController
              .numberOfWingedColoniesLeafSheathPlant12.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant12)
              .toString();
      singlePlant12BananaController.numberOfWinglessColoniesNeckPlant12.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant12).toString();
      singlePlant12BananaController.numberOfWingedColoniesNeckPlant12.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant12).toString();
      singlePlant12BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant12.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant12)
              .toString();
      singlePlant12BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant12.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant12)
              .toString();
      singlePlant12BananaController.selectedOptionCMVPlant12.value =
          singleSurveyBanana.selectedOptionCMVPlant12;
      singlePlant12BananaController.selectedOptionBSVPlant12.value =
          singleSurveyBanana.selectedOptionBSVPlant12;
      singlePlant12BananaController.selectedOptionBXWPlant12.value =
          singleSurveyBanana.selectedOptionBXWPlant12;
      singlePlant12BananaController.selectedOptionSigatokaPlant12.value =
          singleSurveyBanana.selectedOptionSigatokaPlant12;
      singlePlant12BananaController.selectedOptionFusariumWiltPlant12.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant12;
      singlePlant12BananaController.sampleCollectedPlant12Controller.text =
          singleSurveyBanana.sampleCollectedPlant12Controller;

      //Plant 13
      singlePlant13BananaController.totalSuckerNumberPlant13Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant13Controller).toString();
      singlePlant13BananaController.surveyedSuckerPlant13Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant13Controller).toString();
      singlePlant13BananaController.selectedOptionDiseaseStatePlant13.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant13;
      singlePlant13BananaController.no_symptomsPlant13.value =
          singleSurveyBanana.no_symptomsPlant13 == 'true' ? true : false;
      singlePlant13BananaController.bunchingPlant13.value =
          singleSurveyBanana.bunchingPlant13 == 'true' ? true : false;
      singlePlant13BananaController.dotDashSymptomsOnLeavesPlant13.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant13 == 'true'
              ? true
              : false;
      singlePlant13BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked ==
              'true'
          ? true
          : false;
      singlePlant13BananaController.selectedOptionSeverityScorePlant13.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant13;
      singlePlant13BananaController.selectedOptionVarietyPlant13.value =
          singleSurveyBanana.selectedOptionVarietyPlant13;
      singlePlant13BananaController.localVarietyOtherPlant13Controller.text =
          singleSurveyBanana.localVarietyOtherPlant13Controller;

      singlePlant13BananaController.selectedImagePlant13Path.value =
          singleSurveyBanana.selectedImagePlant13Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant13Path}');
      singlePlant13BananaController.selectedImagePlant13Size.value =
          singleSurveyBanana.selectedImagePlant13Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant13Size}');

      singlePlant13BananaController
              .numberOfWinglessColoniesLeafSheathPlant13.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant13)
              .toString();
      singlePlant13BananaController
              .numberOfWingedColoniesLeafSheathPlant13.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant13)
              .toString();
      singlePlant13BananaController.numberOfWinglessColoniesNeckPlant13.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant13).toString();
      singlePlant13BananaController.numberOfWingedColoniesNeckPlant13.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant13).toString();
      singlePlant13BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant13.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant13)
              .toString();
      singlePlant13BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant13.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant13)
              .toString();
      singlePlant13BananaController.selectedOptionCMVPlant13.value =
          singleSurveyBanana.selectedOptionCMVPlant13;
      singlePlant13BananaController.selectedOptionBSVPlant13.value =
          singleSurveyBanana.selectedOptionBSVPlant13;
      singlePlant13BananaController.selectedOptionBXWPlant13.value =
          singleSurveyBanana.selectedOptionBXWPlant13;
      singlePlant13BananaController.selectedOptionSigatokaPlant13.value =
          singleSurveyBanana.selectedOptionSigatokaPlant13;
      singlePlant13BananaController.selectedOptionFusariumWiltPlant13.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant13;
      singlePlant13BananaController.sampleCollectedPlant13Controller.text =
          singleSurveyBanana.sampleCollectedPlant13Controller;

      //Plant 14
      singlePlant14BananaController.totalSuckerNumberPlant14Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant14Controller).toString();
      singlePlant14BananaController.surveyedSuckerPlant14Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant14Controller).toString();
      singlePlant14BananaController.selectedOptionDiseaseStatePlant14.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant14;
      singlePlant14BananaController.no_symptomsPlant14.value =
          singleSurveyBanana.no_symptomsPlant14 == 'true' ? true : false;
      singlePlant14BananaController.bunchingPlant14.value =
          singleSurveyBanana.bunchingPlant14 == 'true' ? true : false;
      singlePlant14BananaController.dotDashSymptomsOnLeavesPlant14.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant14 == 'true'
              ? true
              : false;
      singlePlant14BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked ==
              'true'
          ? true
          : false;
      singlePlant14BananaController.selectedOptionSeverityScorePlant14.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant14;
      singlePlant14BananaController.selectedOptionVarietyPlant14.value =
          singleSurveyBanana.selectedOptionVarietyPlant14;
      singlePlant14BananaController.localVarietyOtherPlant14Controller.text =
          singleSurveyBanana.localVarietyOtherPlant14Controller;

      singlePlant14BananaController.selectedImagePlant14Path.value =
          singleSurveyBanana.selectedImagePlant14Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant14Path}');
      singlePlant14BananaController.selectedImagePlant14Size.value =
          singleSurveyBanana.selectedImagePlant14Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant14Size}');

      singlePlant14BananaController
              .numberOfWinglessColoniesLeafSheathPlant14.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant14)
              .toString();
      singlePlant14BananaController
              .numberOfWingedColoniesLeafSheathPlant14.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant14)
              .toString();
      singlePlant14BananaController.numberOfWinglessColoniesNeckPlant14.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant14).toString();
      singlePlant14BananaController.numberOfWingedColoniesNeckPlant14.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant14).toString();
      singlePlant14BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant14.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant14)
              .toString();
      singlePlant14BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant14.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant14)
              .toString();
      singlePlant14BananaController.selectedOptionCMVPlant14.value =
          singleSurveyBanana.selectedOptionCMVPlant14;
      singlePlant14BananaController.selectedOptionBSVPlant14.value =
          singleSurveyBanana.selectedOptionBSVPlant14;
      singlePlant14BananaController.selectedOptionBXWPlant14.value =
          singleSurveyBanana.selectedOptionBXWPlant14;
      singlePlant14BananaController.selectedOptionSigatokaPlant14.value =
          singleSurveyBanana.selectedOptionSigatokaPlant14;
      singlePlant14BananaController.selectedOptionFusariumWiltPlant14.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant14;
      singlePlant14BananaController.sampleCollectedPlant14Controller.text =
          singleSurveyBanana.sampleCollectedPlant14Controller;

      //Plant 15
      singlePlant15BananaController.totalSuckerNumberPlant15Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant15Controller).toString();
      singlePlant15BananaController.surveyedSuckerPlant15Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant15Controller).toString();
      singlePlant15BananaController.selectedOptionDiseaseStatePlant15.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant15;
      singlePlant15BananaController.no_symptomsPlant15.value =
          singleSurveyBanana.no_symptomsPlant15 == 'true' ? true : false;
      singlePlant15BananaController.bunchingPlant15.value =
          singleSurveyBanana.bunchingPlant15 == 'true' ? true : false;
      singlePlant15BananaController.dotDashSymptomsOnLeavesPlant15.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant15 == 'true'
              ? true
              : false;
      singlePlant15BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked ==
              'true'
          ? true
          : false;
      singlePlant15BananaController.selectedOptionSeverityScorePlant15.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant15;
      singlePlant15BananaController.selectedOptionVarietyPlant15.value =
          singleSurveyBanana.selectedOptionVarietyPlant15;
      singlePlant15BananaController.localVarietyOtherPlant15Controller.text =
          singleSurveyBanana.localVarietyOtherPlant15Controller;

      singlePlant15BananaController.selectedImagePlant15Path.value =
          singleSurveyBanana.selectedImagePlant15Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant15Path}');
      singlePlant15BananaController.selectedImagePlant15Size.value =
          singleSurveyBanana.selectedImagePlant15Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant15Size}');

      singlePlant15BananaController
              .numberOfWinglessColoniesLeafSheathPlant15.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant15)
              .toString();
      singlePlant15BananaController
              .numberOfWingedColoniesLeafSheathPlant15.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant15)
              .toString();
      singlePlant15BananaController.numberOfWinglessColoniesNeckPlant15.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant15).toString();
      singlePlant15BananaController.numberOfWingedColoniesNeckPlant15.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant15).toString();
      singlePlant15BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant15.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant15)
              .toString();
      singlePlant15BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant15.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant15)
              .toString();
      singlePlant15BananaController.selectedOptionCMVPlant15.value =
          singleSurveyBanana.selectedOptionCMVPlant15;
      singlePlant15BananaController.selectedOptionBSVPlant15.value =
          singleSurveyBanana.selectedOptionBSVPlant15;
      singlePlant15BananaController.selectedOptionBXWPlant15.value =
          singleSurveyBanana.selectedOptionBXWPlant15;
      singlePlant15BananaController.selectedOptionSigatokaPlant15.value =
          singleSurveyBanana.selectedOptionSigatokaPlant15;
      singlePlant15BananaController.selectedOptionFusariumWiltPlant15.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant15;
      singlePlant15BananaController.sampleCollectedPlant15Controller.text =
          singleSurveyBanana.sampleCollectedPlant15Controller;

      //Plant 16
      singlePlant16BananaController.totalSuckerNumberPlant16Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant16Controller).toString();
      singlePlant16BananaController.surveyedSuckerPlant16Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant16Controller).toString();
      singlePlant16BananaController.selectedOptionDiseaseStatePlant16.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant16;
      singlePlant16BananaController.no_symptomsPlant16.value =
          singleSurveyBanana.no_symptomsPlant16 == 'true' ? true : false;
      singlePlant16BananaController.bunchingPlant16.value =
          singleSurveyBanana.bunchingPlant16 == 'true' ? true : false;
      singlePlant16BananaController.dotDashSymptomsOnLeavesPlant16.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant16 == 'true'
              ? true
              : false;
      singlePlant16BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked ==
              'true'
          ? true
          : false;
      singlePlant16BananaController.selectedOptionSeverityScorePlant16.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant16;
      singlePlant16BananaController.selectedOptionVarietyPlant16.value =
          singleSurveyBanana.selectedOptionVarietyPlant16;
      singlePlant16BananaController.localVarietyOtherPlant16Controller.text =
          singleSurveyBanana.localVarietyOtherPlant16Controller;

      singlePlant16BananaController.selectedImagePlant16Path.value =
          singleSurveyBanana.selectedImagePlant16Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant16Path}');
      singlePlant16BananaController.selectedImagePlant16Size.value =
          singleSurveyBanana.selectedImagePlant16Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant16Size}');

      singlePlant16BananaController
              .numberOfWinglessColoniesLeafSheathPlant16.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant16)
              .toString();
      singlePlant16BananaController
              .numberOfWingedColoniesLeafSheathPlant16.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant16)
              .toString();
      singlePlant16BananaController.numberOfWinglessColoniesNeckPlant16.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant16).toString();
      singlePlant16BananaController.numberOfWingedColoniesNeckPlant16.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant16).toString();
      singlePlant16BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant16.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant16)
              .toString();
      singlePlant16BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant16.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant16)
              .toString();
      singlePlant16BananaController.selectedOptionCMVPlant16.value =
          singleSurveyBanana.selectedOptionCMVPlant16;
      singlePlant16BananaController.selectedOptionBSVPlant16.value =
          singleSurveyBanana.selectedOptionBSVPlant16;
      singlePlant16BananaController.selectedOptionBXWPlant16.value =
          singleSurveyBanana.selectedOptionBXWPlant16;
      singlePlant16BananaController.selectedOptionSigatokaPlant16.value =
          singleSurveyBanana.selectedOptionSigatokaPlant16;
      singlePlant16BananaController.selectedOptionFusariumWiltPlant16.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant16;
      singlePlant16BananaController.sampleCollectedPlant16Controller.text =
          singleSurveyBanana.sampleCollectedPlant16Controller;

      //Plant 17
      singlePlant17BananaController.totalSuckerNumberPlant17Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant17Controller).toString();
      singlePlant17BananaController.surveyedSuckerPlant17Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant17Controller).toString();
      singlePlant17BananaController.selectedOptionDiseaseStatePlant17.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant17;
      singlePlant17BananaController.no_symptomsPlant17.value =
          singleSurveyBanana.no_symptomsPlant17 == 'true' ? true : false;
      singlePlant17BananaController.bunchingPlant17.value =
          singleSurveyBanana.bunchingPlant17 == 'true' ? true : false;
      singlePlant17BananaController.dotDashSymptomsOnLeavesPlant17.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant17 == 'true'
              ? true
              : false;
      singlePlant17BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked ==
              'true'
          ? true
          : false;
      singlePlant17BananaController.selectedOptionSeverityScorePlant17.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant17;
      singlePlant17BananaController.selectedOptionVarietyPlant17.value =
          singleSurveyBanana.selectedOptionVarietyPlant17;
      singlePlant17BananaController.localVarietyOtherPlant17Controller.text =
          singleSurveyBanana.localVarietyOtherPlant17Controller;

      singlePlant17BananaController.selectedImagePlant17Path.value =
          singleSurveyBanana.selectedImagePlant17Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant17Path}');
      singlePlant17BananaController.selectedImagePlant17Size.value =
          singleSurveyBanana.selectedImagePlant17Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant17Size}');

      singlePlant17BananaController
              .numberOfWinglessColoniesLeafSheathPlant17.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant17)
              .toString();
      singlePlant17BananaController
              .numberOfWingedColoniesLeafSheathPlant17.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant17)
              .toString();
      singlePlant17BananaController.numberOfWinglessColoniesNeckPlant17.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant17).toString();
      singlePlant17BananaController.numberOfWingedColoniesNeckPlant17.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant17).toString();
      singlePlant17BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant17.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant17)
              .toString();
      singlePlant17BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant17.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant17)
              .toString();
      singlePlant17BananaController.selectedOptionCMVPlant17.value =
          singleSurveyBanana.selectedOptionCMVPlant17;
      singlePlant17BananaController.selectedOptionBSVPlant17.value =
          singleSurveyBanana.selectedOptionBSVPlant17;
      singlePlant17BananaController.selectedOptionBXWPlant17.value =
          singleSurveyBanana.selectedOptionBXWPlant17;
      singlePlant17BananaController.selectedOptionSigatokaPlant17.value =
          singleSurveyBanana.selectedOptionSigatokaPlant17;
      singlePlant17BananaController.selectedOptionFusariumWiltPlant17.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant17;
      singlePlant17BananaController.sampleCollectedPlant17Controller.text =
          singleSurveyBanana.sampleCollectedPlant17Controller;

      //Plant 18
      singlePlant18BananaController.totalSuckerNumberPlant18Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant18Controller).toString();
      singlePlant18BananaController.surveyedSuckerPlant18Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant18Controller).toString();
      singlePlant18BananaController.selectedOptionDiseaseStatePlant18.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant18;
      singlePlant18BananaController.no_symptomsPlant18.value =
          singleSurveyBanana.no_symptomsPlant18 == 'true' ? true : false;
      singlePlant18BananaController.bunchingPlant18.value =
          singleSurveyBanana.bunchingPlant18 == 'true' ? true : false;
      singlePlant18BananaController.dotDashSymptomsOnLeavesPlant18.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant18 == 'true'
              ? true
              : false;
      singlePlant18BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked ==
              'true'
          ? true
          : false;
      singlePlant18BananaController.selectedOptionSeverityScorePlant18.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant18;
      singlePlant18BananaController.selectedOptionVarietyPlant18.value =
          singleSurveyBanana.selectedOptionVarietyPlant18;
      singlePlant18BananaController.localVarietyOtherPlant18Controller.text =
          singleSurveyBanana.localVarietyOtherPlant18Controller;

      singlePlant18BananaController.selectedImagePlant18Path.value =
          singleSurveyBanana.selectedImagePlant18Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant18Path}');
      singlePlant18BananaController.selectedImagePlant18Size.value =
          singleSurveyBanana.selectedImagePlant18Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant18Size}');

      singlePlant18BananaController
              .numberOfWinglessColoniesLeafSheathPlant18.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant18)
              .toString();
      singlePlant18BananaController
              .numberOfWingedColoniesLeafSheathPlant18.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant18)
              .toString();
      singlePlant18BananaController.numberOfWinglessColoniesNeckPlant18.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant18).toString();
      singlePlant18BananaController.numberOfWingedColoniesNeckPlant18.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant18).toString();
      singlePlant18BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant18.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant18)
              .toString();
      singlePlant18BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant18.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant18)
              .toString();
      singlePlant18BananaController.selectedOptionCMVPlant18.value =
          singleSurveyBanana.selectedOptionCMVPlant18;
      singlePlant18BananaController.selectedOptionBSVPlant18.value =
          singleSurveyBanana.selectedOptionBSVPlant18;
      singlePlant18BananaController.selectedOptionBXWPlant18.value =
          singleSurveyBanana.selectedOptionBXWPlant18;
      singlePlant18BananaController.selectedOptionSigatokaPlant18.value =
          singleSurveyBanana.selectedOptionSigatokaPlant18;
      singlePlant18BananaController.selectedOptionFusariumWiltPlant18.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant18;
      singlePlant18BananaController.sampleCollectedPlant18Controller.text =
          singleSurveyBanana.sampleCollectedPlant18Controller;

      //Plant 19
      singlePlant19BananaController.totalSuckerNumberPlant19Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant19Controller).toString();
      singlePlant19BananaController.surveyedSuckerPlant19Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant19Controller).toString();
      singlePlant19BananaController.selectedOptionDiseaseStatePlant19.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant19;
      singlePlant19BananaController.no_symptomsPlant19.value =
          singleSurveyBanana.no_symptomsPlant19 == 'true' ? true : false;
      singlePlant19BananaController.bunchingPlant19.value =
          singleSurveyBanana.bunchingPlant19 == 'true' ? true : false;
      singlePlant19BananaController.dotDashSymptomsOnLeavesPlant19.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant19 == 'true'
              ? true
              : false;
      singlePlant19BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked ==
              'true'
          ? true
          : false;
      singlePlant19BananaController.selectedOptionSeverityScorePlant19.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant19;
      singlePlant19BananaController.selectedOptionVarietyPlant19.value =
          singleSurveyBanana.selectedOptionVarietyPlant19;
      singlePlant19BananaController.localVarietyOtherPlant19Controller.text =
          singleSurveyBanana.localVarietyOtherPlant19Controller;

      singlePlant19BananaController.selectedImagePlant19Path.value =
          singleSurveyBanana.selectedImagePlant19Path;
      print(
          '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant19Path}');
      singlePlant19BananaController.selectedImagePlant19Size.value =
          singleSurveyBanana.selectedImagePlant19Size;
      ;
      print(
          '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant19Size}');

      singlePlant19BananaController
              .numberOfWinglessColoniesLeafSheathPlant19.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant19)
              .toString();
      singlePlant19BananaController
              .numberOfWingedColoniesLeafSheathPlant19.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant19)
              .toString();
      singlePlant19BananaController.numberOfWinglessColoniesNeckPlant19.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant19).toString();
      singlePlant19BananaController.numberOfWingedColoniesNeckPlant19.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant19).toString();
      singlePlant19BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant19.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant19)
              .toString();
      singlePlant19BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant19.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant19)
              .toString();
      singlePlant19BananaController.selectedOptionCMVPlant19.value =
          singleSurveyBanana.selectedOptionCMVPlant19;
      singlePlant19BananaController.selectedOptionBSVPlant19.value =
          singleSurveyBanana.selectedOptionBSVPlant19;
      singlePlant19BananaController.selectedOptionBXWPlant19.value =
          singleSurveyBanana.selectedOptionBXWPlant19;
      singlePlant19BananaController.selectedOptionSigatokaPlant19.value =
          singleSurveyBanana.selectedOptionSigatokaPlant19;
      singlePlant19BananaController.selectedOptionFusariumWiltPlant19.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant19;
      singlePlant19BananaController.sampleCollectedPlant19Controller.text =
          singleSurveyBanana.sampleCollectedPlant19Controller;

      //Plant 20
      singlePlant20BananaController.totalSuckerNumberPlant20Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant20Controller).toString();
      singlePlant20BananaController.surveyedSuckerPlant20Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant20Controller).toString();
      singlePlant20BananaController.selectedOptionDiseaseStatePlant20.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant20;
      singlePlant20BananaController.no_symptomsPlant20.value =
          singleSurveyBanana.no_symptomsPlant20 == 'true' ? true : false;
      singlePlant20BananaController.bunchingPlant20.value =
          singleSurveyBanana.bunchingPlant20 == 'true' ? true : false;
      singlePlant20BananaController.dotDashSymptomsOnLeavesPlant20.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant20 == 'true'
              ? true
              : false;
      singlePlant20BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked ==
              'true'
          ? true
          : false;
      singlePlant20BananaController.selectedOptionSeverityScorePlant20.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant20;
      singlePlant20BananaController.selectedOptionVarietyPlant20.value =
          singleSurveyBanana.selectedOptionVarietyPlant20;
      singlePlant20BananaController.localVarietyOtherPlant20Controller.text =
          singleSurveyBanana.localVarietyOtherPlant20Controller;

      singlePlant20BananaController.selectedImagePlant20Path.value =
          singleSurveyBanana.selectedImagePlant20Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant20Path}');
      singlePlant20BananaController.selectedImagePlant20Size.value =
          singleSurveyBanana.selectedImagePlant20Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant20Size}');

      singlePlant20BananaController
              .numberOfWinglessColoniesLeafSheathPlant20.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant20)
              .toString();
      singlePlant20BananaController
              .numberOfWingedColoniesLeafSheathPlant20.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant20)
              .toString();
      singlePlant20BananaController.numberOfWinglessColoniesNeckPlant20.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant20).toString();
      singlePlant20BananaController.numberOfWingedColoniesNeckPlant20.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant20).toString();
      singlePlant20BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant20.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant20)
              .toString();
      singlePlant20BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant20.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant20)
              .toString();
      singlePlant20BananaController.selectedOptionCMVPlant20.value =
          singleSurveyBanana.selectedOptionCMVPlant20;
      singlePlant20BananaController.selectedOptionBSVPlant20.value =
          singleSurveyBanana.selectedOptionBSVPlant20;
      singlePlant20BananaController.selectedOptionBXWPlant20.value =
          singleSurveyBanana.selectedOptionBXWPlant20;
      singlePlant20BananaController.selectedOptionSigatokaPlant20.value =
          singleSurveyBanana.selectedOptionSigatokaPlant20;
      singlePlant20BananaController.selectedOptionFusariumWiltPlant20.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant20;
      singlePlant20BananaController.sampleCollectedPlant20Controller.text =
          singleSurveyBanana.sampleCollectedPlant20Controller;

      //Plant 21
      singlePlant21BananaController.totalSuckerNumberPlant21Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant21Controller).toString();
      singlePlant21BananaController.surveyedSuckerPlant21Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant21Controller).toString();
      singlePlant21BananaController.selectedOptionDiseaseStatePlant21.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant21;
      singlePlant21BananaController.no_symptomsPlant21.value =
          singleSurveyBanana.no_symptomsPlant21 == 'true' ? true : false;
      singlePlant21BananaController.bunchingPlant21.value =
          singleSurveyBanana.bunchingPlant21 == 'true' ? true : false;
      singlePlant21BananaController.dotDashSymptomsOnLeavesPlant21.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant21 == 'true'
              ? true
              : false;
      singlePlant21BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked ==
              'true'
          ? true
          : false;
      singlePlant21BananaController.selectedOptionSeverityScorePlant21.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant21;
      singlePlant21BananaController.selectedOptionVarietyPlant21.value =
          singleSurveyBanana.selectedOptionVarietyPlant21;
      singlePlant21BananaController.localVarietyOtherPlant21Controller.text =
          singleSurveyBanana.localVarietyOtherPlant21Controller;

      singlePlant21BananaController.selectedImagePlant21Path.value =
          singleSurveyBanana.selectedImagePlant21Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant21Path}');
      singlePlant21BananaController.selectedImagePlant21Size.value =
          singleSurveyBanana.selectedImagePlant21Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant21Size}');

      singlePlant21BananaController
              .numberOfWinglessColoniesLeafSheathPlant21.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant21)
              .toString();
      singlePlant21BananaController
              .numberOfWingedColoniesLeafSheathPlant21.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant21)
              .toString();
      singlePlant21BananaController.numberOfWinglessColoniesNeckPlant21.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant21).toString();
      singlePlant21BananaController.numberOfWingedColoniesNeckPlant21.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant21).toString();
      singlePlant21BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant21.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant21)
              .toString();
      singlePlant21BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant21.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant21)
              .toString();
      singlePlant21BananaController.selectedOptionCMVPlant21.value =
          singleSurveyBanana.selectedOptionCMVPlant21;
      singlePlant21BananaController.selectedOptionBSVPlant21.value =
          singleSurveyBanana.selectedOptionBSVPlant21;
      singlePlant21BananaController.selectedOptionBXWPlant21.value =
          singleSurveyBanana.selectedOptionBXWPlant21;
      singlePlant21BananaController.selectedOptionSigatokaPlant21.value =
          singleSurveyBanana.selectedOptionSigatokaPlant21;
      singlePlant21BananaController.selectedOptionFusariumWiltPlant21.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant21;
      singlePlant21BananaController.sampleCollectedPlant21Controller.text =
          singleSurveyBanana.sampleCollectedPlant21Controller;

      //Plant 22
      singlePlant22BananaController.totalSuckerNumberPlant22Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant22Controller).toString();
      singlePlant22BananaController.surveyedSuckerPlant22Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant22Controller).toString();
      singlePlant22BananaController.selectedOptionDiseaseStatePlant22.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant22;
      singlePlant22BananaController.no_symptomsPlant22.value =
          singleSurveyBanana.no_symptomsPlant22 == 'true' ? true : false;
      singlePlant22BananaController.bunchingPlant22.value =
          singleSurveyBanana.bunchingPlant22 == 'true' ? true : false;
      singlePlant22BananaController.dotDashSymptomsOnLeavesPlant22.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant22 == 'true'
              ? true
              : false;
      singlePlant22BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked ==
              'true'
          ? true
          : false;
      singlePlant22BananaController.selectedOptionSeverityScorePlant22.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant22;
      singlePlant22BananaController.selectedOptionVarietyPlant22.value =
          singleSurveyBanana.selectedOptionVarietyPlant22;
      singlePlant22BananaController.localVarietyOtherPlant22Controller.text =
          singleSurveyBanana.localVarietyOtherPlant22Controller;

      singlePlant22BananaController.selectedImagePlant22Path.value =
          singleSurveyBanana.selectedImagePlant22Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant22Path}');
      singlePlant22BananaController.selectedImagePlant22Size.value =
          singleSurveyBanana.selectedImagePlant22Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant22Size}');

      singlePlant22BananaController
              .numberOfWinglessColoniesLeafSheathPlant22.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant22)
              .toString();
      singlePlant22BananaController
              .numberOfWingedColoniesLeafSheathPlant22.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant22)
              .toString();
      singlePlant22BananaController.numberOfWinglessColoniesNeckPlant22.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant22).toString();
      singlePlant22BananaController.numberOfWingedColoniesNeckPlant22.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant22).toString();
      singlePlant22BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant22.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant22)
              .toString();
      singlePlant22BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant22.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant22)
              .toString();
      singlePlant22BananaController.selectedOptionCMVPlant22.value =
          singleSurveyBanana.selectedOptionCMVPlant22;
      singlePlant22BananaController.selectedOptionBSVPlant22.value =
          singleSurveyBanana.selectedOptionBSVPlant22;
      singlePlant22BananaController.selectedOptionBXWPlant22.value =
          singleSurveyBanana.selectedOptionBXWPlant22;
      singlePlant22BananaController.selectedOptionSigatokaPlant22.value =
          singleSurveyBanana.selectedOptionSigatokaPlant22;
      singlePlant22BananaController.selectedOptionFusariumWiltPlant22.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant22;
      singlePlant22BananaController.sampleCollectedPlant22Controller.text =
          singleSurveyBanana.sampleCollectedPlant22Controller;

      //Plant 23
      singlePlant23BananaController.totalSuckerNumberPlant23Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant23Controller).toString();
      singlePlant23BananaController.surveyedSuckerPlant23Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant23Controller).toString();
      singlePlant23BananaController.selectedOptionDiseaseStatePlant23.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant23;
      singlePlant23BananaController.no_symptomsPlant23.value =
          singleSurveyBanana.no_symptomsPlant23 == 'true' ? true : false;
      singlePlant23BananaController.bunchingPlant23.value =
          singleSurveyBanana.bunchingPlant23 == 'true' ? true : false;
      singlePlant23BananaController.dotDashSymptomsOnLeavesPlant23.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant23 == 'true'
              ? true
              : false;
      singlePlant23BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked ==
              'true'
          ? true
          : false;
      singlePlant23BananaController.selectedOptionSeverityScorePlant23.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant23;
      singlePlant23BananaController.selectedOptionVarietyPlant23.value =
          singleSurveyBanana.selectedOptionVarietyPlant23;
      singlePlant23BananaController.localVarietyOtherPlant23Controller.text =
          singleSurveyBanana.localVarietyOtherPlant23Controller;

      singlePlant23BananaController.selectedImagePlant23Path.value =
          singleSurveyBanana.selectedImagePlant23Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant23Path}');
      singlePlant23BananaController.selectedImagePlant23Size.value =
          singleSurveyBanana.selectedImagePlant23Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant23Size}');

      singlePlant23BananaController
              .numberOfWinglessColoniesLeafSheathPlant23.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant23)
              .toString();
      singlePlant23BananaController
              .numberOfWingedColoniesLeafSheathPlant23.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant23)
              .toString();
      singlePlant23BananaController.numberOfWinglessColoniesNeckPlant23.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant23).toString();
      singlePlant23BananaController.numberOfWingedColoniesNeckPlant23.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant23).toString();
      singlePlant23BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant23.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant23)
              .toString();
      singlePlant23BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant23.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant23)
              .toString();
      singlePlant23BananaController.selectedOptionCMVPlant23.value =
          singleSurveyBanana.selectedOptionCMVPlant23;
      singlePlant23BananaController.selectedOptionBSVPlant23.value =
          singleSurveyBanana.selectedOptionBSVPlant23;
      singlePlant23BananaController.selectedOptionBXWPlant23.value =
          singleSurveyBanana.selectedOptionBXWPlant23;
      singlePlant23BananaController.selectedOptionSigatokaPlant23.value =
          singleSurveyBanana.selectedOptionSigatokaPlant23;
      singlePlant23BananaController.selectedOptionFusariumWiltPlant23.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant23;
      singlePlant23BananaController.sampleCollectedPlant23Controller.text =
          singleSurveyBanana.sampleCollectedPlant23Controller;

      //Plant 24
      singlePlant24BananaController.totalSuckerNumberPlant24Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant24Controller).toString();
      singlePlant24BananaController.surveyedSuckerPlant24Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant24Controller).toString();
      singlePlant24BananaController.selectedOptionDiseaseStatePlant24.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant24;
      singlePlant24BananaController.no_symptomsPlant24.value =
          singleSurveyBanana.no_symptomsPlant24 == 'true' ? true : false;
      singlePlant24BananaController.bunchingPlant24.value =
          singleSurveyBanana.bunchingPlant24 == 'true' ? true : false;
      singlePlant24BananaController.dotDashSymptomsOnLeavesPlant24.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant24 == 'true'
              ? true
              : false;
      singlePlant24BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked ==
              'true'
          ? true
          : false;
      singlePlant24BananaController.selectedOptionSeverityScorePlant24.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant24;
      singlePlant24BananaController.selectedOptionVarietyPlant24.value =
          singleSurveyBanana.selectedOptionVarietyPlant24;
      singlePlant24BananaController.localVarietyOtherPlant24Controller.text =
          singleSurveyBanana.localVarietyOtherPlant24Controller;

      singlePlant24BananaController.selectedImagePlant24Path.value =
          singleSurveyBanana.selectedImagePlant24Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant24Path}');
      singlePlant24BananaController.selectedImagePlant24Size.value =
          singleSurveyBanana.selectedImagePlant24Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant24Size}');

      singlePlant24BananaController
              .numberOfWinglessColoniesLeafSheathPlant24.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant24)
              .toString();
      singlePlant24BananaController
              .numberOfWingedColoniesLeafSheathPlant24.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant24)
              .toString();
      singlePlant24BananaController.numberOfWinglessColoniesNeckPlant24.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant24).toString();
      singlePlant24BananaController.numberOfWingedColoniesNeckPlant24.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant24).toString();
      singlePlant24BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant24.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant24)
              .toString();
      singlePlant24BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant24.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant24)
              .toString();
      singlePlant24BananaController.selectedOptionCMVPlant24.value =
          singleSurveyBanana.selectedOptionCMVPlant24;
      singlePlant24BananaController.selectedOptionBSVPlant24.value =
          singleSurveyBanana.selectedOptionBSVPlant24;
      singlePlant24BananaController.selectedOptionBXWPlant24.value =
          singleSurveyBanana.selectedOptionBXWPlant24;
      singlePlant24BananaController.selectedOptionSigatokaPlant24.value =
          singleSurveyBanana.selectedOptionSigatokaPlant24;
      singlePlant24BananaController.selectedOptionFusariumWiltPlant24.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant24;
      singlePlant24BananaController.sampleCollectedPlant24Controller.text =
          singleSurveyBanana.sampleCollectedPlant24Controller;

      //Plant 25
      singlePlant25BananaController.totalSuckerNumberPlant25Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant25Controller).toString();
      singlePlant25BananaController.surveyedSuckerPlant25Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant25Controller).toString();
      singlePlant25BananaController.selectedOptionDiseaseStatePlant25.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant25;
      singlePlant25BananaController.no_symptomsPlant25.value =
          singleSurveyBanana.no_symptomsPlant25 == 'true' ? true : false;
      singlePlant25BananaController.bunchingPlant25.value =
          singleSurveyBanana.bunchingPlant25 == 'true' ? true : false;
      singlePlant25BananaController.dotDashSymptomsOnLeavesPlant25.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant25 == 'true'
              ? true
              : false;
      singlePlant25BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked ==
              'true'
          ? true
          : false;
      singlePlant25BananaController.selectedOptionSeverityScorePlant25.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant25;
      singlePlant25BananaController.selectedOptionVarietyPlant25.value =
          singleSurveyBanana.selectedOptionVarietyPlant25;
      singlePlant25BananaController.localVarietyOtherPlant25Controller.text =
          singleSurveyBanana.localVarietyOtherPlant25Controller;

      singlePlant25BananaController.selectedImagePlant25Path.value =
          singleSurveyBanana.selectedImagePlant25Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant25Path}');
      singlePlant25BananaController.selectedImagePlant25Size.value =
          singleSurveyBanana.selectedImagePlant25Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant25Size}');

      singlePlant25BananaController
              .numberOfWinglessColoniesLeafSheathPlant25.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant25)
              .toString();
      singlePlant25BananaController
              .numberOfWingedColoniesLeafSheathPlant25.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant25)
              .toString();
      singlePlant25BananaController.numberOfWinglessColoniesNeckPlant25.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant25).toString();
      singlePlant25BananaController.numberOfWingedColoniesNeckPlant25.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant25).toString();
      singlePlant25BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant25.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant25)
              .toString();
      singlePlant25BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant25.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant25)
              .toString();
      singlePlant25BananaController.selectedOptionCMVPlant25.value =
          singleSurveyBanana.selectedOptionCMVPlant25;
      singlePlant25BananaController.selectedOptionBSVPlant25.value =
          singleSurveyBanana.selectedOptionBSVPlant25;
      singlePlant25BananaController.selectedOptionBXWPlant25.value =
          singleSurveyBanana.selectedOptionBXWPlant25;
      singlePlant25BananaController.selectedOptionSigatokaPlant25.value =
          singleSurveyBanana.selectedOptionSigatokaPlant25;
      singlePlant25BananaController.selectedOptionFusariumWiltPlant25.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant25;
      singlePlant25BananaController.sampleCollectedPlant25Controller.text =
          singleSurveyBanana.sampleCollectedPlant25Controller;

      //Plant 26
      singlePlant26BananaController.totalSuckerNumberPlant26Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant26Controller).toString();
      singlePlant26BananaController.surveyedSuckerPlant26Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant26Controller).toString();
      singlePlant26BananaController.selectedOptionDiseaseStatePlant26.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant26;
      singlePlant26BananaController.no_symptomsPlant26.value =
          singleSurveyBanana.no_symptomsPlant26 == 'true' ? true : false;
      singlePlant26BananaController.bunchingPlant26.value =
          singleSurveyBanana.bunchingPlant26 == 'true' ? true : false;
      singlePlant26BananaController.dotDashSymptomsOnLeavesPlant26.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant26 == 'true'
              ? true
              : false;
      singlePlant26BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked ==
              'true'
          ? true
          : false;
      singlePlant26BananaController.selectedOptionSeverityScorePlant26.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant26;
      singlePlant26BananaController.selectedOptionVarietyPlant26.value =
          singleSurveyBanana.selectedOptionVarietyPlant26;
      singlePlant26BananaController.localVarietyOtherPlant26Controller.text =
          singleSurveyBanana.localVarietyOtherPlant26Controller;

      singlePlant26BananaController.selectedImagePlant26Path.value =
          singleSurveyBanana.selectedImagePlant26Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant26Path}');
      singlePlant26BananaController.selectedImagePlant26Size.value =
          singleSurveyBanana.selectedImagePlant26Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant26Size}');

      singlePlant26BananaController
              .numberOfWinglessColoniesLeafSheathPlant26.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant26)
              .toString();
      singlePlant26BananaController
              .numberOfWingedColoniesLeafSheathPlant26.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant26)
              .toString();
      singlePlant26BananaController.numberOfWinglessColoniesNeckPlant26.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant26).toString();
      singlePlant26BananaController.numberOfWingedColoniesNeckPlant26.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant26).toString();
      singlePlant26BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant26.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant26)
              .toString();
      singlePlant26BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant26.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant26)
              .toString();
      singlePlant26BananaController.selectedOptionCMVPlant26.value =
          singleSurveyBanana.selectedOptionCMVPlant26;
      singlePlant26BananaController.selectedOptionBSVPlant26.value =
          singleSurveyBanana.selectedOptionBSVPlant26;
      singlePlant26BananaController.selectedOptionBXWPlant26.value =
          singleSurveyBanana.selectedOptionBXWPlant26;
      singlePlant26BananaController.selectedOptionSigatokaPlant26.value =
          singleSurveyBanana.selectedOptionSigatokaPlant26;
      singlePlant26BananaController.selectedOptionFusariumWiltPlant26.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant26;
      singlePlant26BananaController.sampleCollectedPlant26Controller.text =
          singleSurveyBanana.sampleCollectedPlant26Controller;

      //Plant 27
      singlePlant27BananaController.totalSuckerNumberPlant27Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant27Controller).toString();
      singlePlant27BananaController.surveyedSuckerPlant27Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant27Controller).toString();
      singlePlant27BananaController.selectedOptionDiseaseStatePlant27.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant27;
      singlePlant27BananaController.no_symptomsPlant27.value =
          singleSurveyBanana.no_symptomsPlant27 == 'true' ? true : false;
      singlePlant27BananaController.bunchingPlant27.value =
          singleSurveyBanana.bunchingPlant27 == 'true' ? true : false;
      singlePlant27BananaController.dotDashSymptomsOnLeavesPlant27.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant27 == 'true'
              ? true
              : false;
      singlePlant27BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked ==
              'true'
          ? true
          : false;
      singlePlant27BananaController.selectedOptionSeverityScorePlant27.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant27;
      singlePlant27BananaController.selectedOptionVarietyPlant27.value =
          singleSurveyBanana.selectedOptionVarietyPlant27;
      singlePlant27BananaController.localVarietyOtherPlant27Controller.text =
          singleSurveyBanana.localVarietyOtherPlant27Controller;

      singlePlant27BananaController.selectedImagePlant27Path.value =
          singleSurveyBanana.selectedImagePlant27Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant27Path}');
      singlePlant27BananaController.selectedImagePlant27Size.value =
          singleSurveyBanana.selectedImagePlant27Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant27Size}');

      singlePlant27BananaController
              .numberOfWinglessColoniesLeafSheathPlant27.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant27)
              .toString();
      singlePlant27BananaController
              .numberOfWingedColoniesLeafSheathPlant27.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant27)
              .toString();
      singlePlant27BananaController.numberOfWinglessColoniesNeckPlant27.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant27).toString();
      singlePlant27BananaController.numberOfWingedColoniesNeckPlant27.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant27).toString();
      singlePlant27BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant27.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant27)
              .toString();
      singlePlant27BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant27.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant27)
              .toString();
      singlePlant27BananaController.selectedOptionCMVPlant27.value =
          singleSurveyBanana.selectedOptionCMVPlant27;
      singlePlant27BananaController.selectedOptionBSVPlant27.value =
          singleSurveyBanana.selectedOptionBSVPlant27;
      singlePlant27BananaController.selectedOptionBXWPlant27.value =
          singleSurveyBanana.selectedOptionBXWPlant27;
      singlePlant27BananaController.selectedOptionSigatokaPlant27.value =
          singleSurveyBanana.selectedOptionSigatokaPlant27;
      singlePlant27BananaController.selectedOptionFusariumWiltPlant27.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant27;
      singlePlant27BananaController.sampleCollectedPlant27Controller.text =
          singleSurveyBanana.sampleCollectedPlant27Controller;

      //Plant 28
      singlePlant28BananaController.totalSuckerNumberPlant28Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant28Controller).toString();
      singlePlant28BananaController.surveyedSuckerPlant28Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant28Controller).toString();
      singlePlant28BananaController.selectedOptionDiseaseStatePlant28.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant28;
      singlePlant28BananaController.no_symptomsPlant28.value =
          singleSurveyBanana.no_symptomsPlant28 == 'true' ? true : false;
      singlePlant28BananaController.bunchingPlant28.value =
          singleSurveyBanana.bunchingPlant28 == 'true' ? true : false;
      singlePlant28BananaController.dotDashSymptomsOnLeavesPlant28.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant28 == 'true'
              ? true
              : false;
      singlePlant28BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked ==
              'true'
          ? true
          : false;
      singlePlant28BananaController.selectedOptionSeverityScorePlant28.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant28;
      singlePlant28BananaController.selectedOptionVarietyPlant28.value =
          singleSurveyBanana.selectedOptionVarietyPlant28;
      singlePlant28BananaController.localVarietyOtherPlant28Controller.text =
          singleSurveyBanana.localVarietyOtherPlant28Controller;

      singlePlant28BananaController.selectedImagePlant28Path.value =
          singleSurveyBanana.selectedImagePlant28Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant28Path}');
      singlePlant28BananaController.selectedImagePlant28Size.value =
          singleSurveyBanana.selectedImagePlant28Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant28Size}');

      singlePlant28BananaController
              .numberOfWinglessColoniesLeafSheathPlant28.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant28)
              .toString();
      singlePlant28BananaController
              .numberOfWingedColoniesLeafSheathPlant28.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant28)
              .toString();
      singlePlant28BananaController.numberOfWinglessColoniesNeckPlant28.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant28).toString();
      singlePlant28BananaController.numberOfWingedColoniesNeckPlant28.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant28).toString();
      singlePlant28BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant28.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant28)
              .toString();
      singlePlant28BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant28.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant28)
              .toString();
      singlePlant28BananaController.selectedOptionCMVPlant28.value =
          singleSurveyBanana.selectedOptionCMVPlant28;
      singlePlant28BananaController.selectedOptionBSVPlant28.value =
          singleSurveyBanana.selectedOptionBSVPlant28;
      singlePlant28BananaController.selectedOptionBXWPlant28.value =
          singleSurveyBanana.selectedOptionBXWPlant28;
      singlePlant28BananaController.selectedOptionSigatokaPlant28.value =
          singleSurveyBanana.selectedOptionSigatokaPlant28;
      singlePlant28BananaController.selectedOptionFusariumWiltPlant28.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant28;
      singlePlant28BananaController.sampleCollectedPlant28Controller.text =
          singleSurveyBanana.sampleCollectedPlant28Controller;

      //Plant 29
      singlePlant29BananaController.totalSuckerNumberPlant29Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant29Controller).toString();
      singlePlant29BananaController.surveyedSuckerPlant29Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant29Controller).toString();
      singlePlant29BananaController.selectedOptionDiseaseStatePlant29.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant29;
      singlePlant29BananaController.no_symptomsPlant29.value =
          singleSurveyBanana.no_symptomsPlant29 == 'true' ? true : false;
      singlePlant29BananaController.bunchingPlant29.value =
          singleSurveyBanana.bunchingPlant29 == 'true' ? true : false;
      singlePlant29BananaController.dotDashSymptomsOnLeavesPlant29.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant29 == 'true'
              ? true
              : false;
      singlePlant29BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked ==
              'true'
          ? true
          : false;
      singlePlant29BananaController.selectedOptionSeverityScorePlant29.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant29;
      singlePlant29BananaController.selectedOptionVarietyPlant29.value =
          singleSurveyBanana.selectedOptionVarietyPlant29;
      singlePlant29BananaController.localVarietyOtherPlant29Controller.text =
          singleSurveyBanana.localVarietyOtherPlant29Controller;

      singlePlant29BananaController.selectedImagePlant29Path.value =
          singleSurveyBanana.selectedImagePlant29Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant29Path}');
      singlePlant29BananaController.selectedImagePlant29Size.value =
          singleSurveyBanana.selectedImagePlant29Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant29Size}');

      singlePlant29BananaController
              .numberOfWinglessColoniesLeafSheathPlant29.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant29)
              .toString();
      singlePlant29BananaController
              .numberOfWingedColoniesLeafSheathPlant29.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant29)
              .toString();
      singlePlant29BananaController.numberOfWinglessColoniesNeckPlant29.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant29).toString();
      singlePlant29BananaController.numberOfWingedColoniesNeckPlant29.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant29).toString();
      singlePlant29BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant29.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant29)
              .toString();
      singlePlant29BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant29.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant29)
              .toString();
      singlePlant29BananaController.selectedOptionCMVPlant29.value =
          singleSurveyBanana.selectedOptionCMVPlant29;
      singlePlant29BananaController.selectedOptionBSVPlant29.value =
          singleSurveyBanana.selectedOptionBSVPlant29;
      singlePlant29BananaController.selectedOptionBXWPlant29.value =
          singleSurveyBanana.selectedOptionBXWPlant29;
      singlePlant29BananaController.selectedOptionSigatokaPlant29.value =
          singleSurveyBanana.selectedOptionSigatokaPlant29;
      singlePlant29BananaController.selectedOptionFusariumWiltPlant29.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant29;
      singlePlant29BananaController.sampleCollectedPlant29Controller.text =
          singleSurveyBanana.sampleCollectedPlant29Controller;

      //Plant 30
      singlePlant30BananaController.totalSuckerNumberPlant30Controller.text =
          (singleSurveyBanana.totalSuckerNumberPlant30Controller).toString();
      singlePlant30BananaController.surveyedSuckerPlant30Controller.text =
          (singleSurveyBanana.surveyedSuckerPlant30Controller).toString();
      singlePlant30BananaController.selectedOptionDiseaseStatePlant30.value =
          singleSurveyBanana.selectedOptionDiseaseStatePlant30;
      singlePlant30BananaController.no_symptomsPlant30.value =
          singleSurveyBanana.no_symptomsPlant30 == 'true' ? true : false;
      singlePlant30BananaController.bunchingPlant30.value =
          singleSurveyBanana.bunchingPlant30 == 'true' ? true : false;
      singlePlant30BananaController.dotDashSymptomsOnLeavesPlant30.value =
          singleSurveyBanana.dotDashSymptomsOnLeavesPlant30 == 'true'
              ? true
              : false;
      singlePlant30BananaController
          .dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked
          .value = singleSurveyBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked ==
              'true'
          ? true
          : false;
      singlePlant30BananaController.selectedOptionSeverityScorePlant30.value =
          singleSurveyBanana.selectedOptionSeverityScorePlant30;
      singlePlant30BananaController.selectedOptionVarietyPlant30.value =
          singleSurveyBanana.selectedOptionVarietyPlant30;
      singlePlant30BananaController.localVarietyOtherPlant30Controller.text =
          singleSurveyBanana.localVarietyOtherPlant30Controller;

      singlePlant30BananaController.selectedImagePlant30Path.value =
          singleSurveyBanana.selectedImagePlant30Path;
      // print(
      //     '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant30Path}');
      singlePlant30BananaController.selectedImagePlant30Size.value =
          singleSurveyBanana.selectedImagePlant30Size;
      ;
      // print(
      //     '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant30Size}');

      singlePlant30BananaController
              .numberOfWinglessColoniesLeafSheathPlant30.text =
          (singleSurveyBanana.numberOfWinglessColoniesLeafSheathPlant30)
              .toString();
      singlePlant30BananaController
              .numberOfWingedColoniesLeafSheathPlant30.text =
          (singleSurveyBanana.numberOfWingedColoniesLeafSheathPlant30)
              .toString();
      singlePlant30BananaController.numberOfWinglessColoniesNeckPlant30.text =
          (singleSurveyBanana.numberOfWinglessColoniesNeckPlant30).toString();
      singlePlant30BananaController.numberOfWingedColoniesNeckPlant30.text =
          (singleSurveyBanana.numberOfWingedColoniesNeckPlant30).toString();
      singlePlant30BananaController
              .numberOfWinglessColoniesBaseOfPseudostemPlant30.text =
          (singleSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant30)
              .toString();
      singlePlant30BananaController
              .numberOfWingedColoniesBaseOfPseudostemPlant30.text =
          (singleSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant30)
              .toString();
      singlePlant30BananaController.selectedOptionCMVPlant30.value =
          singleSurveyBanana.selectedOptionCMVPlant30;
      singlePlant30BananaController.selectedOptionBSVPlant30.value =
          singleSurveyBanana.selectedOptionBSVPlant30;
      singlePlant30BananaController.selectedOptionBXWPlant30.value =
          singleSurveyBanana.selectedOptionBXWPlant30;
      singlePlant30BananaController.selectedOptionSigatokaPlant30.value =
          singleSurveyBanana.selectedOptionSigatokaPlant30;
      singlePlant30BananaController.selectedOptionFusariumWiltPlant30.value =
          singleSurveyBanana.selectedOptionFusariumWiltPlant30;
      singlePlant30BananaController.sampleCollectedPlant30Controller.text =
          singleSurveyBanana.sampleCollectedPlant30Controller;
      return surveyBanana;
    } else {
      print("❌ Aucune enquête trouvée avec l'ID : $id");
      return null;
    }
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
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
}

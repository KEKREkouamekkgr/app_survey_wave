import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../data/databases/db_local_banana.dart';
import '../../../../data/models/banana/survey_banana_model.dart';
import 'single_general_information_banana_controller.dart';
import 'single_plant10_banana_controller.dart';
import 'single_plant1_banana_controller.dart';
import 'single_plant2_banana_controller.dart';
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

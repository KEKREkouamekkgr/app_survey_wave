import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/db_local_banana.dart';
import '../../../../data/models/banana/survey_banana_model.dart';
import '../../../../routes/app_pages.dart';
import 'general_information_banana_controller.dart';
import 'survey_general_plant10_banana_controller.dart';
import 'survey_general_plant1_banana_controller.dart';
import 'survey_general_plant2_banana_controller.dart';
import 'survey_general_plant3_banana_controller.dart';
import 'survey_general_plant4_banana_controller.dart';
import 'survey_general_plant5_banana_controller.dart';
import 'survey_general_plant6_banana_controller.dart';
import 'survey_general_plant7_banana_controller.dart';
import 'survey_general_plant8_banana_controller.dart';
import 'survey_general_plant9_banana_controller.dart';

class AddSurveyControllerBanana extends GetxController {
  //TODO: Implement AddSurveysBananaController
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GeneralInformationControllerBanana generalInformationControllerBanana =
      Get.put(GeneralInformationControllerBanana());
  final Plant1ControllerBanana plant1ControllerBanana =
      Get.put(Plant1ControllerBanana());
  final Plant2ControllerBanana plant2ControllerBanana =
      Get.put(Plant2ControllerBanana());
  final Plant3ControllerBanana plant3ControllerBanana =
      Get.put(Plant3ControllerBanana());
  final Plant4ControllerBanana plant4ControllerBanana =
      Get.put(Plant4ControllerBanana());
  final Plant5ControllerBanana plant5ControllerBanana =
      Get.put(Plant5ControllerBanana());
  final Plant6ControllerBanana plant6ControllerBanana =
      Get.put(Plant6ControllerBanana());
  final Plant7ControllerBanana plant7ControllerBanana =
      Get.put(Plant7ControllerBanana());
  final Plant8ControllerBanana plant8ControllerBanana =
      Get.put(Plant8ControllerBanana());
  final Plant9ControllerBanana plant9ControllerBanana =
      Get.put(Plant9ControllerBanana());
  final Plant10ControllerBanana plant10ControllerBanana =
      Get.put(Plant10ControllerBanana());

  @override
  void onInit() {
    super.onInit();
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

  var surveys = <SurveyBananaModel>[].obs;
  final DatabaseLocalBanana dbLocalBanana = DatabaseLocalBanana();

  Future<void> fetchedSurveys() async {
    try {
      final fetchedSurveys = await dbLocalBanana.getSurveys();

      if (fetchedSurveys.isEmpty) {
        // Base vide => ne rien faire ou afficher un message si tu veux
        surveys.clear(); // Vide la liste affichée
        print('Aucun survey disponible pour le moment.');
      } else {
        surveys.assignAll(fetchedSurveys);
      }
    } catch (e) {
      // Ici c'est SEULEMENT en cas de vraie erreur : ex. problème SQLite ou autre
      Future.microtask(() {
        if (Get.isSnackbarOpen == false && Get.context != null) {
          Get.snackbar('Erreur', 'Impossible de récupérer les données');
        }
      });
    }
  }

  Future<void> addSurvey(SurveyBananaModel survey) async {
    await dbLocalBanana.insertSurvey(survey);
    fetchedSurveys();
  }

  Future<void> deleteSurvey(int id) async {
    await dbLocalBanana.deleteSurvey(id);
    fetchedSurveys();
  }

// Mes fonctions
  final PageController pageController = PageController();
  var currentPage = 0.obs;
  var pageTotal = 10.obs;
  // var pageTotal = 30.obs;
  var isSubmitting = false.obs;

  void nextPage() {
    if (currentPage.value < pageTotal.value) {
      print("Avant La page courant $currentPage");
      pageController.nextPage(
        duration: Duration(milliseconds: 1000),
        curve: Curves.ease,
      );
      currentPage.value++;
      print("Après La page courant $currentPage");
    }
  }

  void previousPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: Duration(milliseconds: 1000),
        curve: Curves.ease,
      );
      currentPage.value--;
    }
  }

  final List<GlobalKey<FormState>> pageFormKeys =
      List.generate(11, (_) => GlobalKey<FormState>());

  Future<void> submitForm() async {
    // Simulate a network request or form submission delay
    await Future.delayed(Duration(seconds: 2));
    // print("**************************************** selectedImageFarmPath: " +
    //     generalInformationControllerBanana
    //         .imagePickerFarmController.selectedImageFarmPath.value);
    // print("**************************************** selectedImageFarmSize:" +
    //     generalInformationControllerBanana
    //         .imagePickerFarmController.selectedImageFarmSize.value);
    SurveyBananaModel newSurveyBanana = SurveyBananaModel(
      // InfoGeneral
      user_id: int.tryParse(
              generalInformationControllerBanana.userIdController.text) ??
          0,
      crop_id: 2,
      disease_id: 2,
      isSynced: false,
      tmController: generalInformationControllerBanana.tmController.text,
      lfssController: generalInformationControllerBanana.lfssController.text,
      lfsfController: generalInformationControllerBanana.lfsfController.text,
      dciController: generalInformationControllerBanana.dciController.text,
      fnController: generalInformationControllerBanana.fnController.text,
      formattedDatePage1: generalInformationControllerBanana.formattedDatePage1,
      formattedTime: generalInformationControllerBanana.formattedTime,
      spaGPSAutoController:
          generalInformationControllerBanana.spaGPSAutoController.value,
      latGPSAutoController:
          generalInformationControllerBanana.latGPSAutoController.value,
      longGPSAutoController:
          generalInformationControllerBanana.longGPSAutoController.value,
      altGPSAutoController:
          generalInformationControllerBanana.altGPSAutoController.value,
      accGPSAutoController:
          generalInformationControllerBanana.accGPSAutoController.value,
      selectedOptionNorthSouth:
          generalInformationControllerBanana.selectedOptionNorthSouth.value,
      dlaController: generalInformationControllerBanana.dlaController.text,
      selectedOptionEastWest:
          generalInformationControllerBanana.selectedOptionEastWest.value,
      dloController: generalInformationControllerBanana.dloController.text,
      selectedInstitution:
          generalInformationControllerBanana.selectedInstitution.value,
      selectedCountry: generalInformationControllerBanana.selectedCountry.value,
      selectedRegion: generalInformationControllerBanana.selectedRegion.value,
      selectedDistrict:
          generalInformationControllerBanana.selectedDistrict.value,
      locationVillageController:
          generalInformationControllerBanana.locationVillageController.text,
      agroZone: generalInformationControllerBanana.agroZone.value ?? 0,
      falGPSController:
          generalInformationControllerBanana.falGPSController.text,
      dtslfsController:
          generalInformationControllerBanana.dtslfsController.text,
      ncfpslfsController:
          generalInformationControllerBanana.ncfpslfsController.text,
      cropAgeController:
          generalInformationControllerBanana.cropAgeController.text,
      interWithinFieldController:
          generalInformationControllerBanana.interWithinFieldController.text,
      cropAroundFieldController:
          generalInformationControllerBanana.cropAroundFieldController.text,
      managedUnmanaged:
          generalInformationControllerBanana.managedUnmanaged.value ?? 0,
      weediness: generalInformationControllerBanana.weediness.value ?? 0,
      productionType: generalInformationControllerBanana.productionType.value,
      otherProductionTypeController:
          generalInformationControllerBanana.otherProductionTypeController.text,
      afsController: generalInformationControllerBanana.afsController.text,
      selectedFieldAreaUnit:
          generalInformationControllerBanana.selectedFieldAreaUnit.value,
      imageFarmPath: generalInformationControllerBanana
          .imagePickerFarmController.selectedImageFarmPath.value,
      imageFarmSize: generalInformationControllerBanana
          .imagePickerFarmController.selectedImageFarmSize.value,

      //Plant 01
      totalSuckerNumberPlant1Controller: double.tryParse(plant1ControllerBanana
                  .totalSuckerNumberPlant1Controller.text
                  .replaceAll(',', '.')
                  .trim())
              ?.toInt() ??
          0,
      surveyedSuckerPlant1Controller: double.tryParse(plant1ControllerBanana
                  .surveyedSuckerPlant1Controller.text
                  .replaceAll(',', '.')
                  .trim())
              ?.toInt() ??
          0,

      selectedOptionDiseaseStatePlant1:
          plant1ControllerBanana.selectedOptionDiseaseStatePlant1.value ?? '',
      no_symptomsPlant1:
          (plant1ControllerBanana.no_symptomsPlant1.value).toString(),
      bunchingPlant1: (plant1ControllerBanana.bunchingPlant1.value).toString(),
      dotDashSymptomsOnLeavesPlant1:
          (plant1ControllerBanana.dotDashSymptomsOnLeavesPlant1.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked:
          (plant1ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant1:
          plant1ControllerBanana.selectedOptionSeverityScorePlant1.value ?? '',
      selectedOptionVarietyPlant1:
          plant1ControllerBanana.selectedOptionVarietyPlant1.value ?? '',
      localVarietyOtherPlant1Controller:
          plant1ControllerBanana.localVarietyOtherPlant1Controller.text,
      selectedImagePlant1Path: plant1ControllerBanana
          .imagePickerPlant1Controller.selectedImagePlant1Path.value,
      selectedImagePlant1Size: plant1ControllerBanana
          .imagePickerPlant1Controller.selectedImagePlant1Size.value,
      numberOfWinglessColoniesLeafSheathPlant1: int.tryParse(
              plant1ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant1.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant1: int.tryParse(
              plant1ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant1.text) ??
          0,
      numberOfWinglessColoniesNeckPlant1: int.tryParse(
              plant1ControllerBanana.numberOfWinglessColoniesNeckPlant1.text) ??
          0,
      numberOfWingedColoniesNeckPlant1: int.tryParse(
              plant1ControllerBanana.numberOfWingedColoniesNeckPlant1.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant1: int.tryParse(
              plant1ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant1.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant1: int.tryParse(
              plant1ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant1.text) ??
          0,
      selectedOptionCMVPlant1:
          plant1ControllerBanana.selectedOptionCMVPlant1.value ?? "",
      selectedOptionBSVPlant1:
          plant1ControllerBanana.selectedOptionBSVPlant1.value ?? "",
      selectedOptionBXWPlant1:
          plant1ControllerBanana.selectedOptionBXWPlant1.value ?? "",
      selectedOptionSigatokaPlant1:
          plant1ControllerBanana.selectedOptionSigatokaPlant1.value ?? "",
      selectedOptionFusariumWiltPlant1:
          plant1ControllerBanana.selectedOptionFusariumWiltPlant1.value ?? "",
      sampleCollectedPlant1Controller:
          plant1ControllerBanana.sampleCollectedPlant1Controller.text,

      //Plant 02
      totalSuckerNumberPlant2Controller: int.tryParse(
              plant2ControllerBanana.totalSuckerNumberPlant2Controller.text) ??
          0,
      surveyedSuckerPlant2Controller: int.tryParse(
              plant2ControllerBanana.surveyedSuckerPlant2Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant2:
          plant2ControllerBanana.selectedOptionDiseaseStatePlant2.value ?? '',
      no_symptomsPlant2:
          (plant2ControllerBanana.no_symptomsPlant2.value).toString(),
      bunchingPlant2: (plant2ControllerBanana.bunchingPlant2.value).toString(),
      dotDashSymptomsOnLeavesPlant2:
          (plant2ControllerBanana.dotDashSymptomsOnLeavesPlant2.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked:
          (plant2ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant2:
          plant2ControllerBanana.selectedOptionSeverityScorePlant2.value ?? '',
      selectedOptionVarietyPlant2:
          plant2ControllerBanana.selectedOptionVarietyPlant2.value ?? '',
      localVarietyOtherPlant2Controller:
          plant2ControllerBanana.localVarietyOtherPlant2Controller.text,
      selectedImagePlant2Path: plant2ControllerBanana
          .imagePickerPlant2Controller.selectedImagePlant2Path.value,
      selectedImagePlant2Size: plant2ControllerBanana
          .imagePickerPlant2Controller.selectedImagePlant2Size.value,
      numberOfWinglessColoniesLeafSheathPlant2: int.tryParse(
              plant2ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant2.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant2: int.tryParse(
              plant2ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant2.text) ??
          0,
      numberOfWinglessColoniesNeckPlant2: int.tryParse(
              plant2ControllerBanana.numberOfWinglessColoniesNeckPlant2.text) ??
          0,
      numberOfWingedColoniesNeckPlant2: int.tryParse(
              plant2ControllerBanana.numberOfWingedColoniesNeckPlant2.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant2: int.tryParse(
              plant2ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant2.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant2: int.tryParse(
              plant2ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant2.text) ??
          0,
      selectedOptionCMVPlant2:
          plant2ControllerBanana.selectedOptionCMVPlant2.value ?? "",
      selectedOptionBSVPlant2:
          plant2ControllerBanana.selectedOptionBSVPlant2.value ?? "",
      selectedOptionBXWPlant2:
          plant2ControllerBanana.selectedOptionBXWPlant2.value ?? "",
      selectedOptionSigatokaPlant2:
          plant2ControllerBanana.selectedOptionSigatokaPlant2.value ?? "",
      selectedOptionFusariumWiltPlant2:
          plant2ControllerBanana.selectedOptionFusariumWiltPlant2.value ?? "",
      sampleCollectedPlant2Controller:
          plant2ControllerBanana.sampleCollectedPlant2Controller.text,

      //Plant 03
      totalSuckerNumberPlant3Controller: int.tryParse(
              plant3ControllerBanana.totalSuckerNumberPlant3Controller.text) ??
          0,
      surveyedSuckerPlant3Controller: int.tryParse(
              plant3ControllerBanana.surveyedSuckerPlant3Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant3:
          plant3ControllerBanana.selectedOptionDiseaseStatePlant3.value ?? '',
      no_symptomsPlant3:
          (plant3ControllerBanana.no_symptomsPlant3.value).toString(),
      bunchingPlant3: (plant3ControllerBanana.bunchingPlant3.value).toString(),
      dotDashSymptomsOnLeavesPlant3:
          (plant3ControllerBanana.dotDashSymptomsOnLeavesPlant3.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked:
          (plant3ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant3:
          plant3ControllerBanana.selectedOptionSeverityScorePlant3.value ?? '',
      selectedOptionVarietyPlant3:
          plant3ControllerBanana.selectedOptionVarietyPlant3.value ?? '',
      localVarietyOtherPlant3Controller:
          plant3ControllerBanana.localVarietyOtherPlant3Controller.text,
      selectedImagePlant3Path: plant3ControllerBanana
          .imagePickerPlant3Controller.selectedImagePlant3Path.value,
      selectedImagePlant3Size: plant3ControllerBanana
          .imagePickerPlant3Controller.selectedImagePlant3Size.value,
      numberOfWinglessColoniesLeafSheathPlant3: int.tryParse(
              plant3ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant3.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant3: int.tryParse(
              plant3ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant3.text) ??
          0,
      numberOfWinglessColoniesNeckPlant3: int.tryParse(
              plant3ControllerBanana.numberOfWinglessColoniesNeckPlant3.text) ??
          0,
      numberOfWingedColoniesNeckPlant3: int.tryParse(
              plant3ControllerBanana.numberOfWingedColoniesNeckPlant3.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant3: int.tryParse(
              plant3ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant3.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant3: int.tryParse(
              plant3ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant3.text) ??
          0,
      selectedOptionCMVPlant3:
          plant3ControllerBanana.selectedOptionCMVPlant3.value ?? "",
      selectedOptionBSVPlant3:
          plant3ControllerBanana.selectedOptionBSVPlant3.value ?? "",
      selectedOptionBXWPlant3:
          plant3ControllerBanana.selectedOptionBXWPlant3.value ?? "",
      selectedOptionSigatokaPlant3:
          plant3ControllerBanana.selectedOptionSigatokaPlant3.value ?? "",
      selectedOptionFusariumWiltPlant3:
          plant3ControllerBanana.selectedOptionFusariumWiltPlant3.value ?? "",
      sampleCollectedPlant3Controller:
          plant3ControllerBanana.sampleCollectedPlant3Controller.text,

      //Plant 04
      totalSuckerNumberPlant4Controller: int.tryParse(
              plant4ControllerBanana.totalSuckerNumberPlant4Controller.text) ??
          0,
      surveyedSuckerPlant4Controller: int.tryParse(
              plant4ControllerBanana.surveyedSuckerPlant4Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant4:
          plant4ControllerBanana.selectedOptionDiseaseStatePlant4.value ?? '',
      no_symptomsPlant4:
          (plant4ControllerBanana.no_symptomsPlant4.value).toString(),
      bunchingPlant4: (plant4ControllerBanana.bunchingPlant4.value).toString(),
      dotDashSymptomsOnLeavesPlant4:
          (plant4ControllerBanana.dotDashSymptomsOnLeavesPlant4.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked:
          (plant4ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant4:
          plant4ControllerBanana.selectedOptionSeverityScorePlant4.value ?? '',
      selectedOptionVarietyPlant4:
          plant4ControllerBanana.selectedOptionVarietyPlant4.value ?? '',
      localVarietyOtherPlant4Controller:
          plant4ControllerBanana.localVarietyOtherPlant4Controller.text,
      selectedImagePlant4Path: plant4ControllerBanana
          .imagePickerPlant4Controller.selectedImagePlant4Path.value,
      selectedImagePlant4Size: plant4ControllerBanana
          .imagePickerPlant4Controller.selectedImagePlant4Size.value,
      numberOfWinglessColoniesLeafSheathPlant4: int.tryParse(
              plant4ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant4.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant4: int.tryParse(
              plant4ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant4.text) ??
          0,
      numberOfWinglessColoniesNeckPlant4: int.tryParse(
              plant4ControllerBanana.numberOfWinglessColoniesNeckPlant4.text) ??
          0,
      numberOfWingedColoniesNeckPlant4: int.tryParse(
              plant4ControllerBanana.numberOfWingedColoniesNeckPlant4.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant4: int.tryParse(
              plant4ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant4.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant4: int.tryParse(
              plant4ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant4.text) ??
          0,
      selectedOptionCMVPlant4:
          plant4ControllerBanana.selectedOptionCMVPlant4.value ?? "",
      selectedOptionBSVPlant4:
          plant4ControllerBanana.selectedOptionBSVPlant4.value ?? "",
      selectedOptionBXWPlant4:
          plant4ControllerBanana.selectedOptionBXWPlant4.value ?? "",
      selectedOptionSigatokaPlant4:
          plant4ControllerBanana.selectedOptionSigatokaPlant4.value ?? "",
      selectedOptionFusariumWiltPlant4:
          plant4ControllerBanana.selectedOptionFusariumWiltPlant4.value ?? "",
      sampleCollectedPlant4Controller:
          plant4ControllerBanana.sampleCollectedPlant4Controller.text,

      //Plant 05
      totalSuckerNumberPlant5Controller: int.tryParse(
              plant5ControllerBanana.totalSuckerNumberPlant5Controller.text) ??
          0,
      surveyedSuckerPlant5Controller: int.tryParse(
              plant5ControllerBanana.surveyedSuckerPlant5Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant5:
          plant5ControllerBanana.selectedOptionDiseaseStatePlant5.value ?? '',
      no_symptomsPlant5:
          (plant5ControllerBanana.no_symptomsPlant5.value).toString(),
      bunchingPlant5: (plant5ControllerBanana.bunchingPlant5.value).toString(),
      dotDashSymptomsOnLeavesPlant5:
          (plant5ControllerBanana.dotDashSymptomsOnLeavesPlant5.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked:
          (plant5ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant5:
          plant5ControllerBanana.selectedOptionSeverityScorePlant5.value ?? '',
      selectedOptionVarietyPlant5:
          plant5ControllerBanana.selectedOptionVarietyPlant5.value ?? '',
      localVarietyOtherPlant5Controller:
          plant5ControllerBanana.localVarietyOtherPlant5Controller.text,
      selectedImagePlant5Path: plant5ControllerBanana
          .imagePickerPlant5Controller.selectedImagePlant5Path.value,
      selectedImagePlant5Size: plant5ControllerBanana
          .imagePickerPlant5Controller.selectedImagePlant5Size.value,
      numberOfWinglessColoniesLeafSheathPlant5: int.tryParse(
              plant5ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant5.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant5: int.tryParse(
              plant5ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant5.text) ??
          0,
      numberOfWinglessColoniesNeckPlant5: int.tryParse(
              plant5ControllerBanana.numberOfWinglessColoniesNeckPlant5.text) ??
          0,
      numberOfWingedColoniesNeckPlant5: int.tryParse(
              plant5ControllerBanana.numberOfWingedColoniesNeckPlant5.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant5: int.tryParse(
              plant5ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant5.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant5: int.tryParse(
              plant5ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant5.text) ??
          0,
      selectedOptionCMVPlant5:
          plant5ControllerBanana.selectedOptionCMVPlant5.value ?? "",
      selectedOptionBSVPlant5:
          plant5ControllerBanana.selectedOptionBSVPlant5.value ?? "",
      selectedOptionBXWPlant5:
          plant5ControllerBanana.selectedOptionBXWPlant5.value ?? "",
      selectedOptionSigatokaPlant5:
          plant5ControllerBanana.selectedOptionSigatokaPlant5.value ?? "",
      selectedOptionFusariumWiltPlant5:
          plant5ControllerBanana.selectedOptionFusariumWiltPlant5.value ?? "",
      sampleCollectedPlant5Controller:
          plant5ControllerBanana.sampleCollectedPlant5Controller.text,

      //Plant 06
      totalSuckerNumberPlant6Controller: int.tryParse(
              plant6ControllerBanana.totalSuckerNumberPlant6Controller.text) ??
          0,
      surveyedSuckerPlant6Controller: int.tryParse(
              plant6ControllerBanana.surveyedSuckerPlant6Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant6:
          plant6ControllerBanana.selectedOptionDiseaseStatePlant6.value ?? '',
      no_symptomsPlant6:
          (plant6ControllerBanana.no_symptomsPlant6.value).toString(),
      bunchingPlant6: (plant6ControllerBanana.bunchingPlant6.value).toString(),
      dotDashSymptomsOnLeavesPlant6:
          (plant6ControllerBanana.dotDashSymptomsOnLeavesPlant6.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked:
          (plant6ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant6:
          plant6ControllerBanana.selectedOptionSeverityScorePlant6.value ?? '',
      selectedOptionVarietyPlant6:
          plant6ControllerBanana.selectedOptionVarietyPlant6.value ?? '',
      localVarietyOtherPlant6Controller:
          plant6ControllerBanana.localVarietyOtherPlant6Controller.text,
      selectedImagePlant6Path: plant6ControllerBanana
          .imagePickerPlant6Controller.selectedImagePlant6Path.value,
      selectedImagePlant6Size: plant6ControllerBanana
          .imagePickerPlant6Controller.selectedImagePlant6Size.value,
      numberOfWinglessColoniesLeafSheathPlant6: int.tryParse(
              plant6ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant6.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant6: int.tryParse(
              plant6ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant6.text) ??
          0,
      numberOfWinglessColoniesNeckPlant6: int.tryParse(
              plant6ControllerBanana.numberOfWinglessColoniesNeckPlant6.text) ??
          0,
      numberOfWingedColoniesNeckPlant6: int.tryParse(
              plant6ControllerBanana.numberOfWingedColoniesNeckPlant6.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant6: int.tryParse(
              plant6ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant6.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant6: int.tryParse(
              plant6ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant6.text) ??
          0,
      selectedOptionCMVPlant6:
          plant6ControllerBanana.selectedOptionCMVPlant6.value ?? "",
      selectedOptionBSVPlant6:
          plant6ControllerBanana.selectedOptionBSVPlant6.value ?? "",
      selectedOptionBXWPlant6:
          plant6ControllerBanana.selectedOptionBXWPlant6.value ?? "",
      selectedOptionSigatokaPlant6:
          plant6ControllerBanana.selectedOptionSigatokaPlant6.value ?? "",
      selectedOptionFusariumWiltPlant6:
          plant6ControllerBanana.selectedOptionFusariumWiltPlant6.value ?? "",
      sampleCollectedPlant6Controller:
          plant6ControllerBanana.sampleCollectedPlant6Controller.text,

      //Plant 07
      totalSuckerNumberPlant7Controller: int.tryParse(
              plant7ControllerBanana.totalSuckerNumberPlant7Controller.text) ??
          0,
      surveyedSuckerPlant7Controller: int.tryParse(
              plant7ControllerBanana.surveyedSuckerPlant7Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant7:
          plant7ControllerBanana.selectedOptionDiseaseStatePlant7.value ?? '',
      no_symptomsPlant7:
          (plant7ControllerBanana.no_symptomsPlant7.value).toString(),
      bunchingPlant7: (plant7ControllerBanana.bunchingPlant7.value).toString(),
      dotDashSymptomsOnLeavesPlant7:
          (plant7ControllerBanana.dotDashSymptomsOnLeavesPlant7.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked:
          (plant7ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant7:
          plant7ControllerBanana.selectedOptionSeverityScorePlant7.value ?? '',
      selectedOptionVarietyPlant7:
          plant7ControllerBanana.selectedOptionVarietyPlant7.value ?? '',
      localVarietyOtherPlant7Controller:
          plant7ControllerBanana.localVarietyOtherPlant7Controller.text,
      selectedImagePlant7Path: plant7ControllerBanana
          .imagePickerPlant7Controller.selectedImagePlant7Path.value,
      selectedImagePlant7Size: plant7ControllerBanana
          .imagePickerPlant7Controller.selectedImagePlant7Size.value,
      numberOfWinglessColoniesLeafSheathPlant7: int.tryParse(
              plant7ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant7.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant7: int.tryParse(
              plant7ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant7.text) ??
          0,
      numberOfWinglessColoniesNeckPlant7: int.tryParse(
              plant7ControllerBanana.numberOfWinglessColoniesNeckPlant7.text) ??
          0,
      numberOfWingedColoniesNeckPlant7: int.tryParse(
              plant7ControllerBanana.numberOfWingedColoniesNeckPlant7.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant7: int.tryParse(
              plant7ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant7.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant7: int.tryParse(
              plant7ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant7.text) ??
          0,
      selectedOptionCMVPlant7:
          plant7ControllerBanana.selectedOptionCMVPlant7.value ?? "",
      selectedOptionBSVPlant7:
          plant7ControllerBanana.selectedOptionBSVPlant7.value ?? "",
      selectedOptionBXWPlant7:
          plant7ControllerBanana.selectedOptionBXWPlant7.value ?? "",
      selectedOptionSigatokaPlant7:
          plant7ControllerBanana.selectedOptionSigatokaPlant7.value ?? "",
      selectedOptionFusariumWiltPlant7:
          plant7ControllerBanana.selectedOptionFusariumWiltPlant7.value ?? "",
      sampleCollectedPlant7Controller:
          plant7ControllerBanana.sampleCollectedPlant7Controller.text,

      //Plant 08
      totalSuckerNumberPlant8Controller: int.tryParse(
              plant8ControllerBanana.totalSuckerNumberPlant8Controller.text) ??
          0,
      surveyedSuckerPlant8Controller: int.tryParse(
              plant8ControllerBanana.surveyedSuckerPlant8Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant8:
          plant8ControllerBanana.selectedOptionDiseaseStatePlant8.value ?? '',
      no_symptomsPlant8:
          (plant8ControllerBanana.no_symptomsPlant8.value).toString(),
      bunchingPlant8: (plant8ControllerBanana.bunchingPlant8.value).toString(),
      dotDashSymptomsOnLeavesPlant8:
          (plant8ControllerBanana.dotDashSymptomsOnLeavesPlant8.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked:
          (plant8ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant8:
          plant8ControllerBanana.selectedOptionSeverityScorePlant8.value ?? '',
      selectedOptionVarietyPlant8:
          plant8ControllerBanana.selectedOptionVarietyPlant8.value ?? '',
      localVarietyOtherPlant8Controller:
          plant8ControllerBanana.localVarietyOtherPlant8Controller.text,
      selectedImagePlant8Path: plant8ControllerBanana
          .imagePickerPlant8Controller.selectedImagePlant8Path.value,
      selectedImagePlant8Size: plant8ControllerBanana
          .imagePickerPlant8Controller.selectedImagePlant8Size.value,
      numberOfWinglessColoniesLeafSheathPlant8: int.tryParse(
              plant8ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant8.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant8: int.tryParse(
              plant8ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant8.text) ??
          0,
      numberOfWinglessColoniesNeckPlant8: int.tryParse(
              plant8ControllerBanana.numberOfWinglessColoniesNeckPlant8.text) ??
          0,
      numberOfWingedColoniesNeckPlant8: int.tryParse(
              plant8ControllerBanana.numberOfWingedColoniesNeckPlant8.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant8: int.tryParse(
              plant8ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant8.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant8: int.tryParse(
              plant8ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant8.text) ??
          0,
      selectedOptionCMVPlant8:
          plant8ControllerBanana.selectedOptionCMVPlant8.value ?? "",
      selectedOptionBSVPlant8:
          plant8ControllerBanana.selectedOptionBSVPlant8.value ?? "",
      selectedOptionBXWPlant8:
          plant8ControllerBanana.selectedOptionBXWPlant8.value ?? "",
      selectedOptionSigatokaPlant8:
          plant8ControllerBanana.selectedOptionSigatokaPlant8.value ?? "",
      selectedOptionFusariumWiltPlant8:
          plant8ControllerBanana.selectedOptionFusariumWiltPlant8.value ?? "",
      sampleCollectedPlant8Controller:
          plant8ControllerBanana.sampleCollectedPlant8Controller.text,

      //Plant 09
      totalSuckerNumberPlant9Controller: int.tryParse(
              plant9ControllerBanana.totalSuckerNumberPlant9Controller.text) ??
          0,
      surveyedSuckerPlant9Controller: int.tryParse(
              plant9ControllerBanana.surveyedSuckerPlant9Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant9:
          plant9ControllerBanana.selectedOptionDiseaseStatePlant9.value ?? '',
      no_symptomsPlant9:
          (plant9ControllerBanana.no_symptomsPlant9.value).toString(),
      bunchingPlant9: (plant9ControllerBanana.bunchingPlant9.value).toString(),
      dotDashSymptomsOnLeavesPlant9:
          (plant9ControllerBanana.dotDashSymptomsOnLeavesPlant9.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked:
          (plant9ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant9:
          plant9ControllerBanana.selectedOptionSeverityScorePlant9.value ?? '',
      selectedOptionVarietyPlant9:
          plant9ControllerBanana.selectedOptionVarietyPlant9.value ?? '',
      localVarietyOtherPlant9Controller:
          plant9ControllerBanana.localVarietyOtherPlant9Controller.text,
      selectedImagePlant9Path: plant9ControllerBanana
          .imagePickerPlant9Controller.selectedImagePlant9Path.value,
      selectedImagePlant9Size: plant9ControllerBanana
          .imagePickerPlant9Controller.selectedImagePlant9Size.value,
      numberOfWinglessColoniesLeafSheathPlant9: int.tryParse(
              plant9ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant9.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant9: int.tryParse(
              plant9ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant9.text) ??
          0,
      numberOfWinglessColoniesNeckPlant9: int.tryParse(
              plant9ControllerBanana.numberOfWinglessColoniesNeckPlant9.text) ??
          0,
      numberOfWingedColoniesNeckPlant9: int.tryParse(
              plant9ControllerBanana.numberOfWingedColoniesNeckPlant9.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant9: int.tryParse(
              plant9ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant9.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant9: int.tryParse(
              plant9ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant9.text) ??
          0,
      selectedOptionCMVPlant9:
          plant9ControllerBanana.selectedOptionCMVPlant9.value ?? "",
      selectedOptionBSVPlant9:
          plant9ControllerBanana.selectedOptionBSVPlant9.value ?? "",
      selectedOptionBXWPlant9:
          plant9ControllerBanana.selectedOptionBXWPlant9.value ?? "",
      selectedOptionSigatokaPlant9:
          plant9ControllerBanana.selectedOptionSigatokaPlant9.value ?? "",
      selectedOptionFusariumWiltPlant9:
          plant9ControllerBanana.selectedOptionFusariumWiltPlant9.value ?? "",
      sampleCollectedPlant9Controller:
          plant9ControllerBanana.sampleCollectedPlant9Controller.text,

      //Plant 10
      totalSuckerNumberPlant10Controller: int.tryParse(plant10ControllerBanana
              .totalSuckerNumberPlant10Controller.text) ??
          0,
      surveyedSuckerPlant10Controller: int.tryParse(
              plant10ControllerBanana.surveyedSuckerPlant10Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant10:
          plant10ControllerBanana.selectedOptionDiseaseStatePlant10.value ?? '',
      no_symptomsPlant10:
          (plant10ControllerBanana.no_symptomsPlant10.value).toString(),
      bunchingPlant10:
          (plant10ControllerBanana.bunchingPlant10.value).toString(),
      dotDashSymptomsOnLeavesPlant10:
          (plant10ControllerBanana.dotDashSymptomsOnLeavesPlant10.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked:
          (plant10ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant10:
          plant10ControllerBanana.selectedOptionSeverityScorePlant10.value ??
              '',
      selectedOptionVarietyPlant10:
          plant10ControllerBanana.selectedOptionVarietyPlant10.value ?? '',
      localVarietyOtherPlant10Controller:
          plant10ControllerBanana.localVarietyOtherPlant10Controller.text,
      selectedImagePlant10Path: plant10ControllerBanana
          .imagePickerPlant10Controller.selectedImagePlant10Path.value,
      selectedImagePlant10Size: plant10ControllerBanana
          .imagePickerPlant10Controller.selectedImagePlant10Size.value,
      numberOfWinglessColoniesLeafSheathPlant10: int.tryParse(
              plant10ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant10.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant10: int.tryParse(
              plant10ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant10.text) ??
          0,
      numberOfWinglessColoniesNeckPlant10: int.tryParse(plant10ControllerBanana
              .numberOfWinglessColoniesNeckPlant10.text) ??
          0,
      numberOfWingedColoniesNeckPlant10: int.tryParse(
              plant10ControllerBanana.numberOfWingedColoniesNeckPlant10.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant10: int.tryParse(
              plant10ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant10.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant10: int.tryParse(
              plant10ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant10.text) ??
          0,
      selectedOptionCMVPlant10:
          plant10ControllerBanana.selectedOptionCMVPlant10.value ?? "",
      selectedOptionBSVPlant10:
          plant10ControllerBanana.selectedOptionBSVPlant10.value ?? "",
      selectedOptionBXWPlant10:
          plant10ControllerBanana.selectedOptionBXWPlant10.value ?? "",
      selectedOptionSigatokaPlant10:
          plant10ControllerBanana.selectedOptionSigatokaPlant10.value ?? "",
      selectedOptionFusariumWiltPlant10:
          plant10ControllerBanana.selectedOptionFusariumWiltPlant10.value ?? "",
      sampleCollectedPlant10Controller:
          plant10ControllerBanana.sampleCollectedPlant10Controller.text,
    );

    print('****************************************');
    print('pendant la creation de l\'objet');

    print('***** productionType: ' +
        generalInformationControllerBanana.productionType.value);
    print('***** otherProductionTypeController: ' +
        generalInformationControllerBanana.otherProductionTypeController.text);
    print('****************************************');
    // Ajouter à la base de données via le SurveyController
    addSurvey(newSurveyBanana).then((_) {
      Get.snackbar(
        'Succès',
        'Formulaire soumis avec succès !',
        snackPosition:
            SnackPosition.BOTTOM, // Optionnel : Afficher la notification en bas
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
      );

      // Réinitialiser les champs après soumission
      // clearAllFields();
      print('****************************************');
      print('Formulaire soumis avec succès !');
      print('****************************************');

      print("Redirection vers HOME...");
      // Get.toNamed(Routes.HOME);
      Get.delete<AddSurveyControllerBanana>();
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
    // Clear tous les champs liés à generalInformationControllerBanana
    generalInformationControllerBanana.lfssController.clear();
    generalInformationControllerBanana.lfsfController.clear();
    generalInformationControllerBanana.dciController.clear();
    generalInformationControllerBanana.fnController.clear();
    generalInformationControllerBanana.spaGPSAutoController.value = '';
    generalInformationControllerBanana.latGPSAutoController.value = '';
    generalInformationControllerBanana.longGPSAutoController.value = '';
    generalInformationControllerBanana.altGPSAutoController.value = '';
    generalInformationControllerBanana.accGPSAutoController.value = '';
    generalInformationControllerBanana.selectedOptionNorthSouth.value = null;
    generalInformationControllerBanana.dlaController.clear();
    generalInformationControllerBanana.selectedOptionEastWest.value = null;
    generalInformationControllerBanana.dloController.clear();
    generalInformationControllerBanana.selectedInstitution.value = '';
    generalInformationControllerBanana.selectedCountry.value = '';
    generalInformationControllerBanana.selectedRegion.value = '';
    generalInformationControllerBanana.selectedDistrict.value = '';
    generalInformationControllerBanana.locationVillageController.clear();
    generalInformationControllerBanana.agroZone.value = null;
    generalInformationControllerBanana.falGPSController.clear();
    generalInformationControllerBanana.dtslfsController.clear();
    generalInformationControllerBanana.ncfpslfsController.clear();
    generalInformationControllerBanana.cropAgeController.clear();
    generalInformationControllerBanana.interWithinFieldController.clear();
    generalInformationControllerBanana.cropAroundFieldController.clear();
    generalInformationControllerBanana.managedUnmanaged.value = null;
    generalInformationControllerBanana.weediness.value = null;
    generalInformationControllerBanana.productionType.value = '';
    generalInformationControllerBanana.otherProductionTypeController.clear();
    generalInformationControllerBanana.afsController.clear();
    generalInformationControllerBanana.selectedFieldAreaUnit.value = '';
    generalInformationControllerBanana
        .imagePickerFarmController.selectedImageFarmPath.value = '';
    // Clear tous les champs liés à plant1ControllerBanana
    plant1ControllerBanana.totalSuckerNumberPlant1Controller.clear();
    plant1ControllerBanana.surveyedSuckerPlant1Controller.clear();
    plant1ControllerBanana.selectedOptionDiseaseStatePlant1.value = null;
    plant1ControllerBanana.no_symptomsPlant1.value = false;
    plant1ControllerBanana.bunchingPlant1.value = false;
    plant1ControllerBanana.dotDashSymptomsOnLeavesPlant1.value = false;
    plant1ControllerBanana
        .dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value = false;
    plant1ControllerBanana.selectedOptionSeverityScorePlant1.value = null;
    plant1ControllerBanana.selectedOptionVarietyPlant1.value = null;
    plant1ControllerBanana.localVarietyOtherPlant1Controller.clear();
    plant1ControllerBanana.numberOfWinglessColoniesLeafSheathPlant1.clear();
    plant1ControllerBanana.numberOfWingedColoniesLeafSheathPlant1.clear();
    plant1ControllerBanana.numberOfWinglessColoniesNeckPlant1.clear();
    plant1ControllerBanana.numberOfWingedColoniesNeckPlant1.clear();
    plant1ControllerBanana.numberOfWinglessColoniesBaseOfPseudostemPlant1
        .clear();
    plant1ControllerBanana.numberOfWingedColoniesBaseOfPseudostemPlant1.clear();
    plant1ControllerBanana.selectedOptionCMVPlant1.value = null;
    plant1ControllerBanana.selectedOptionBSVPlant1.value = null;
    plant1ControllerBanana.selectedOptionBXWPlant1.value = null;
    plant1ControllerBanana.selectedOptionSigatokaPlant1.value = null;
    plant1ControllerBanana.selectedOptionFusariumWiltPlant1.value = null;
    plant1ControllerBanana.sampleCollectedPlant1Controller.clear();
    plant1ControllerBanana
        .imagePickerPlant1Controller.selectedImagePlant1Path.value = '';
    plant1ControllerBanana
        .imagePickerPlant1Controller.selectedImagePlant1Size.value = '';
  }
}

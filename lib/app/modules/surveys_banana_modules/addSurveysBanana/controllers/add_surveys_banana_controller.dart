import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/db_local_banana.dart';
import '../../../../data/models/banana/survey_banana_model.dart';
import '../../../../routes/app_pages.dart';
import 'general_information_banana_controller.dart';
import 'survey_general_plant10_banana_controller.dart';
import 'survey_general_plant11_banana_controller.dart';
import 'survey_general_plant12_banana_controller.dart';
import 'survey_general_plant13_banana_controller.dart';
import 'survey_general_plant14_banana_controller.dart';
import 'survey_general_plant15_banana_controller.dart';
import 'survey_general_plant16_banana_controller.dart';
import 'survey_general_plant17_banana_controller.dart';
import 'survey_general_plant18_banana_controller.dart';
import 'survey_general_plant19_banana_controller.dart';
import 'survey_general_plant1_banana_controller.dart';
import 'survey_general_plant20_banana_controller.dart';
import 'survey_general_plant21_banana_controller.dart';
import 'survey_general_plant22_banana_controller.dart';
import 'survey_general_plant23_banana_controller.dart';
import 'survey_general_plant24_banana_controller.dart';
import 'survey_general_plant25_banana_controller.dart';
import 'survey_general_plant26_banana_controller.dart';
import 'survey_general_plant27_banana_controller.dart';
import 'survey_general_plant28_banana_controller.dart';
import 'survey_general_plant29_banana_controller.dart';
import 'survey_general_plant2_banana_controller.dart';
import 'survey_general_plant30_banana_controller.dart';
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
  final Plant11ControllerBanana plant11ControllerBanana =
      Get.put(Plant11ControllerBanana());
  final Plant12ControllerBanana plant12ControllerBanana =
      Get.put(Plant12ControllerBanana());
  final Plant13ControllerBanana plant13ControllerBanana =
      Get.put(Plant13ControllerBanana());
  final Plant14ControllerBanana plant14ControllerBanana =
      Get.put(Plant14ControllerBanana());
  final Plant15ControllerBanana plant15ControllerBanana =
      Get.put(Plant15ControllerBanana());
  final Plant16ControllerBanana plant16ControllerBanana =
      Get.put(Plant16ControllerBanana());
  final Plant17ControllerBanana plant17ControllerBanana =
      Get.put(Plant17ControllerBanana());
  final Plant18ControllerBanana plant18ControllerBanana =
      Get.put(Plant18ControllerBanana());
  final Plant19ControllerBanana plant19ControllerBanana =
      Get.put(Plant19ControllerBanana());
  final Plant20ControllerBanana plant20ControllerBanana =
      Get.put(Plant20ControllerBanana());
  final Plant21ControllerBanana plant21ControllerBanana =
      Get.put(Plant21ControllerBanana());
  final Plant22ControllerBanana plant22ControllerBanana =
      Get.put(Plant22ControllerBanana());
  final Plant23ControllerBanana plant23ControllerBanana =
      Get.put(Plant23ControllerBanana());
  final Plant24ControllerBanana plant24ControllerBanana =
      Get.put(Plant24ControllerBanana());
  final Plant25ControllerBanana plant25ControllerBanana =
      Get.put(Plant25ControllerBanana());
  final Plant26ControllerBanana plant26ControllerBanana =
      Get.put(Plant26ControllerBanana());
  final Plant27ControllerBanana plant27ControllerBanana =
      Get.put(Plant27ControllerBanana());
  final Plant28ControllerBanana plant28ControllerBanana =
      Get.put(Plant28ControllerBanana());
  final Plant29ControllerBanana plant29ControllerBanana =
      Get.put(Plant29ControllerBanana());
  final Plant30ControllerBanana plant30ControllerBanana =
      Get.put(Plant30ControllerBanana());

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
  var pageTotal = 30.obs;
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
      List.generate(31, (_) => GlobalKey<FormState>());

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

      //Plant 11
      totalSuckerNumberPlant11Controller: int.tryParse(plant11ControllerBanana
              .totalSuckerNumberPlant11Controller.text) ??
          0,
      surveyedSuckerPlant11Controller: int.tryParse(
              plant11ControllerBanana.surveyedSuckerPlant11Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant11:
          plant11ControllerBanana.selectedOptionDiseaseStatePlant11.value ?? '',
      no_symptomsPlant11:
          (plant11ControllerBanana.no_symptomsPlant11.value).toString(),
      bunchingPlant11:
          (plant11ControllerBanana.bunchingPlant11.value).toString(),
      dotDashSymptomsOnLeavesPlant11:
          (plant11ControllerBanana.dotDashSymptomsOnLeavesPlant11.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked:
          (plant11ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant11:
          plant11ControllerBanana.selectedOptionSeverityScorePlant11.value ??
              '',
      selectedOptionVarietyPlant11:
          plant11ControllerBanana.selectedOptionVarietyPlant11.value ?? '',
      localVarietyOtherPlant11Controller:
          plant11ControllerBanana.localVarietyOtherPlant11Controller.text,
      selectedImagePlant11Path: plant11ControllerBanana
          .imagePickerPlant11Controller.selectedImagePlant11Path.value,
      selectedImagePlant11Size: plant11ControllerBanana
          .imagePickerPlant11Controller.selectedImagePlant11Size.value,
      numberOfWinglessColoniesLeafSheathPlant11: int.tryParse(
              plant11ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant11.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant11: int.tryParse(
              plant11ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant11.text) ??
          0,
      numberOfWinglessColoniesNeckPlant11: int.tryParse(plant11ControllerBanana
              .numberOfWinglessColoniesNeckPlant11.text) ??
          0,
      numberOfWingedColoniesNeckPlant11: int.tryParse(
              plant11ControllerBanana.numberOfWingedColoniesNeckPlant11.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant11: int.tryParse(
              plant11ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant11.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant11: int.tryParse(
              plant11ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant11.text) ??
          0,
      selectedOptionCMVPlant11:
          plant11ControllerBanana.selectedOptionCMVPlant11.value ?? "",
      selectedOptionBSVPlant11:
          plant11ControllerBanana.selectedOptionBSVPlant11.value ?? "",
      selectedOptionBXWPlant11:
          plant11ControllerBanana.selectedOptionBXWPlant11.value ?? "",
      selectedOptionSigatokaPlant11:
          plant11ControllerBanana.selectedOptionSigatokaPlant11.value ?? "",
      selectedOptionFusariumWiltPlant11:
          plant11ControllerBanana.selectedOptionFusariumWiltPlant11.value ?? "",
      sampleCollectedPlant11Controller:
          plant11ControllerBanana.sampleCollectedPlant11Controller.text,

      //Plant12
      totalSuckerNumberPlant12Controller: int.tryParse(plant12ControllerBanana
              .totalSuckerNumberPlant12Controller.text) ??
          0,
      surveyedSuckerPlant12Controller: int.tryParse(
              plant12ControllerBanana.surveyedSuckerPlant12Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant12:
          plant12ControllerBanana.selectedOptionDiseaseStatePlant12.value ?? '',
      no_symptomsPlant12:
          (plant12ControllerBanana.no_symptomsPlant12.value).toString(),
      bunchingPlant12:
          (plant12ControllerBanana.bunchingPlant12.value).toString(),
      dotDashSymptomsOnLeavesPlant12:
          (plant12ControllerBanana.dotDashSymptomsOnLeavesPlant12.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked:
          (plant12ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant12:
          plant12ControllerBanana.selectedOptionSeverityScorePlant12.value ??
              '',
      selectedOptionVarietyPlant12:
          plant12ControllerBanana.selectedOptionVarietyPlant12.value ?? '',
      localVarietyOtherPlant12Controller:
          plant12ControllerBanana.localVarietyOtherPlant12Controller.text,
      selectedImagePlant12Path: plant12ControllerBanana
          .imagePickerPlant12Controller.selectedImagePlant12Path.value,
      selectedImagePlant12Size: plant12ControllerBanana
          .imagePickerPlant12Controller.selectedImagePlant12Size.value,
      numberOfWinglessColoniesLeafSheathPlant12: int.tryParse(
              plant12ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant12.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant12: int.tryParse(
              plant12ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant12.text) ??
          0,
      numberOfWinglessColoniesNeckPlant12: int.tryParse(plant12ControllerBanana
              .numberOfWinglessColoniesNeckPlant12.text) ??
          0,
      numberOfWingedColoniesNeckPlant12: int.tryParse(
              plant12ControllerBanana.numberOfWingedColoniesNeckPlant12.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant12: int.tryParse(
              plant12ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant12.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant12: int.tryParse(
              plant12ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant12.text) ??
          0,
      selectedOptionCMVPlant12:
          plant12ControllerBanana.selectedOptionCMVPlant12.value ?? "",
      selectedOptionBSVPlant12:
          plant12ControllerBanana.selectedOptionBSVPlant12.value ?? "",
      selectedOptionBXWPlant12:
          plant12ControllerBanana.selectedOptionBXWPlant12.value ?? "",
      selectedOptionSigatokaPlant12:
          plant12ControllerBanana.selectedOptionSigatokaPlant12.value ?? "",
      selectedOptionFusariumWiltPlant12:
          plant12ControllerBanana.selectedOptionFusariumWiltPlant12.value ?? "",
      sampleCollectedPlant12Controller:
          plant12ControllerBanana.sampleCollectedPlant12Controller.text,

      //Plant13
      totalSuckerNumberPlant13Controller: int.tryParse(plant13ControllerBanana
              .totalSuckerNumberPlant13Controller.text) ??
          0,
      surveyedSuckerPlant13Controller: int.tryParse(
              plant13ControllerBanana.surveyedSuckerPlant13Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant13:
          plant13ControllerBanana.selectedOptionDiseaseStatePlant13.value ?? '',
      no_symptomsPlant13:
          (plant13ControllerBanana.no_symptomsPlant13.value).toString(),
      bunchingPlant13:
          (plant13ControllerBanana.bunchingPlant13.value).toString(),
      dotDashSymptomsOnLeavesPlant13:
          (plant13ControllerBanana.dotDashSymptomsOnLeavesPlant13.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked:
          (plant13ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant13:
          plant13ControllerBanana.selectedOptionSeverityScorePlant13.value ??
              '',
      selectedOptionVarietyPlant13:
          plant13ControllerBanana.selectedOptionVarietyPlant13.value ?? '',
      localVarietyOtherPlant13Controller:
          plant13ControllerBanana.localVarietyOtherPlant13Controller.text,
      selectedImagePlant13Path: plant13ControllerBanana
          .imagePickerPlant13Controller.selectedImagePlant13Path.value,
      selectedImagePlant13Size: plant13ControllerBanana
          .imagePickerPlant13Controller.selectedImagePlant13Size.value,
      numberOfWinglessColoniesLeafSheathPlant13: int.tryParse(
              plant13ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant13.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant13: int.tryParse(
              plant13ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant13.text) ??
          0,
      numberOfWinglessColoniesNeckPlant13: int.tryParse(plant13ControllerBanana
              .numberOfWinglessColoniesNeckPlant13.text) ??
          0,
      numberOfWingedColoniesNeckPlant13: int.tryParse(
              plant13ControllerBanana.numberOfWingedColoniesNeckPlant13.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant13: int.tryParse(
              plant13ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant13.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant13: int.tryParse(
              plant13ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant13.text) ??
          0,
      selectedOptionCMVPlant13:
          plant13ControllerBanana.selectedOptionCMVPlant13.value ?? "",
      selectedOptionBSVPlant13:
          plant13ControllerBanana.selectedOptionBSVPlant13.value ?? "",
      selectedOptionBXWPlant13:
          plant13ControllerBanana.selectedOptionBXWPlant13.value ?? "",
      selectedOptionSigatokaPlant13:
          plant13ControllerBanana.selectedOptionSigatokaPlant13.value ?? "",
      selectedOptionFusariumWiltPlant13:
          plant13ControllerBanana.selectedOptionFusariumWiltPlant13.value ?? "",
      sampleCollectedPlant13Controller:
          plant13ControllerBanana.sampleCollectedPlant13Controller.text,

      //Plant 14
      totalSuckerNumberPlant14Controller: int.tryParse(plant14ControllerBanana
              .totalSuckerNumberPlant14Controller.text) ??
          0,
      surveyedSuckerPlant14Controller: int.tryParse(
              plant14ControllerBanana.surveyedSuckerPlant14Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant14:
          plant14ControllerBanana.selectedOptionDiseaseStatePlant14.value ?? '',
      no_symptomsPlant14:
          (plant14ControllerBanana.no_symptomsPlant14.value).toString(),
      bunchingPlant14:
          (plant14ControllerBanana.bunchingPlant14.value).toString(),
      dotDashSymptomsOnLeavesPlant14:
          (plant14ControllerBanana.dotDashSymptomsOnLeavesPlant14.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked:
          (plant14ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant14:
          plant14ControllerBanana.selectedOptionSeverityScorePlant14.value ??
              '',
      selectedOptionVarietyPlant14:
          plant14ControllerBanana.selectedOptionVarietyPlant14.value ?? '',
      localVarietyOtherPlant14Controller:
          plant14ControllerBanana.localVarietyOtherPlant14Controller.text,
      selectedImagePlant14Path: plant14ControllerBanana
          .imagePickerPlant14Controller.selectedImagePlant14Path.value,
      selectedImagePlant14Size: plant14ControllerBanana
          .imagePickerPlant14Controller.selectedImagePlant14Size.value,
      numberOfWinglessColoniesLeafSheathPlant14: int.tryParse(
              plant14ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant14.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant14: int.tryParse(
              plant14ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant14.text) ??
          0,
      numberOfWinglessColoniesNeckPlant14: int.tryParse(plant14ControllerBanana
              .numberOfWinglessColoniesNeckPlant14.text) ??
          0,
      numberOfWingedColoniesNeckPlant14: int.tryParse(
              plant14ControllerBanana.numberOfWingedColoniesNeckPlant14.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant14: int.tryParse(
              plant14ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant14.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant14: int.tryParse(
              plant14ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant14.text) ??
          0,
      selectedOptionCMVPlant14:
          plant14ControllerBanana.selectedOptionCMVPlant14.value ?? "",
      selectedOptionBSVPlant14:
          plant14ControllerBanana.selectedOptionBSVPlant14.value ?? "",
      selectedOptionBXWPlant14:
          plant14ControllerBanana.selectedOptionBXWPlant14.value ?? "",
      selectedOptionSigatokaPlant14:
          plant14ControllerBanana.selectedOptionSigatokaPlant14.value ?? "",
      selectedOptionFusariumWiltPlant14:
          plant14ControllerBanana.selectedOptionFusariumWiltPlant14.value ?? "",
      sampleCollectedPlant14Controller:
          plant14ControllerBanana.sampleCollectedPlant14Controller.text,

      //Plant15
      totalSuckerNumberPlant15Controller: int.tryParse(plant15ControllerBanana
              .totalSuckerNumberPlant15Controller.text) ??
          0,
      surveyedSuckerPlant15Controller: int.tryParse(
              plant15ControllerBanana.surveyedSuckerPlant15Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant15:
          plant15ControllerBanana.selectedOptionDiseaseStatePlant15.value ?? '',
      no_symptomsPlant15:
          (plant15ControllerBanana.no_symptomsPlant15.value).toString(),
      bunchingPlant15:
          (plant15ControllerBanana.bunchingPlant15.value).toString(),
      dotDashSymptomsOnLeavesPlant15:
          (plant15ControllerBanana.dotDashSymptomsOnLeavesPlant15.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked:
          (plant15ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant15:
          plant15ControllerBanana.selectedOptionSeverityScorePlant15.value ??
              '',
      selectedOptionVarietyPlant15:
          plant15ControllerBanana.selectedOptionVarietyPlant15.value ?? '',
      localVarietyOtherPlant15Controller:
          plant15ControllerBanana.localVarietyOtherPlant15Controller.text,
      selectedImagePlant15Path: plant15ControllerBanana
          .imagePickerPlant15Controller.selectedImagePlant15Path.value,
      selectedImagePlant15Size: plant15ControllerBanana
          .imagePickerPlant15Controller.selectedImagePlant15Size.value,
      numberOfWinglessColoniesLeafSheathPlant15: int.tryParse(
              plant15ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant15.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant15: int.tryParse(
              plant15ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant15.text) ??
          0,
      numberOfWinglessColoniesNeckPlant15: int.tryParse(plant15ControllerBanana
              .numberOfWinglessColoniesNeckPlant15.text) ??
          0,
      numberOfWingedColoniesNeckPlant15: int.tryParse(
              plant15ControllerBanana.numberOfWingedColoniesNeckPlant15.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant15: int.tryParse(
              plant15ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant15.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant15: int.tryParse(
              plant15ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant15.text) ??
          0,
      selectedOptionCMVPlant15:
          plant15ControllerBanana.selectedOptionCMVPlant15.value ?? "",
      selectedOptionBSVPlant15:
          plant15ControllerBanana.selectedOptionBSVPlant15.value ?? "",
      selectedOptionBXWPlant15:
          plant15ControllerBanana.selectedOptionBXWPlant15.value ?? "",
      selectedOptionSigatokaPlant15:
          plant15ControllerBanana.selectedOptionSigatokaPlant15.value ?? "",
      selectedOptionFusariumWiltPlant15:
          plant15ControllerBanana.selectedOptionFusariumWiltPlant15.value ?? "",
      sampleCollectedPlant15Controller:
          plant15ControllerBanana.sampleCollectedPlant15Controller.text,

      //Plant16
      totalSuckerNumberPlant16Controller: int.tryParse(plant16ControllerBanana
              .totalSuckerNumberPlant16Controller.text) ??
          0,
      surveyedSuckerPlant16Controller: int.tryParse(
              plant16ControllerBanana.surveyedSuckerPlant16Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant16:
          plant16ControllerBanana.selectedOptionDiseaseStatePlant16.value ?? '',
      no_symptomsPlant16:
          (plant16ControllerBanana.no_symptomsPlant16.value).toString(),
      bunchingPlant16:
          (plant16ControllerBanana.bunchingPlant16.value).toString(),
      dotDashSymptomsOnLeavesPlant16:
          (plant16ControllerBanana.dotDashSymptomsOnLeavesPlant16.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked:
          (plant16ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant16:
          plant16ControllerBanana.selectedOptionSeverityScorePlant16.value ??
              '',
      selectedOptionVarietyPlant16:
          plant16ControllerBanana.selectedOptionVarietyPlant16.value ?? '',
      localVarietyOtherPlant16Controller:
          plant16ControllerBanana.localVarietyOtherPlant16Controller.text,
      selectedImagePlant16Path: plant16ControllerBanana
          .imagePickerPlant16Controller.selectedImagePlant16Path.value,
      selectedImagePlant16Size: plant16ControllerBanana
          .imagePickerPlant16Controller.selectedImagePlant16Size.value,
      numberOfWinglessColoniesLeafSheathPlant16: int.tryParse(
              plant16ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant16.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant16: int.tryParse(
              plant16ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant16.text) ??
          0,
      numberOfWinglessColoniesNeckPlant16: int.tryParse(plant16ControllerBanana
              .numberOfWinglessColoniesNeckPlant16.text) ??
          0,
      numberOfWingedColoniesNeckPlant16: int.tryParse(
              plant16ControllerBanana.numberOfWingedColoniesNeckPlant16.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant16: int.tryParse(
              plant16ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant16.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant16: int.tryParse(
              plant16ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant16.text) ??
          0,
      selectedOptionCMVPlant16:
          plant16ControllerBanana.selectedOptionCMVPlant16.value ?? "",
      selectedOptionBSVPlant16:
          plant16ControllerBanana.selectedOptionBSVPlant16.value ?? "",
      selectedOptionBXWPlant16:
          plant16ControllerBanana.selectedOptionBXWPlant16.value ?? "",
      selectedOptionSigatokaPlant16:
          plant16ControllerBanana.selectedOptionSigatokaPlant16.value ?? "",
      selectedOptionFusariumWiltPlant16:
          plant16ControllerBanana.selectedOptionFusariumWiltPlant16.value ?? "",
      sampleCollectedPlant16Controller:
          plant16ControllerBanana.sampleCollectedPlant16Controller.text,

      //Plant17
      totalSuckerNumberPlant17Controller: int.tryParse(plant17ControllerBanana
              .totalSuckerNumberPlant17Controller.text) ??
          0,
      surveyedSuckerPlant17Controller: int.tryParse(
              plant17ControllerBanana.surveyedSuckerPlant17Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant17:
          plant17ControllerBanana.selectedOptionDiseaseStatePlant17.value ?? '',
      no_symptomsPlant17:
          (plant17ControllerBanana.no_symptomsPlant17.value).toString(),
      bunchingPlant17:
          (plant17ControllerBanana.bunchingPlant17.value).toString(),
      dotDashSymptomsOnLeavesPlant17:
          (plant17ControllerBanana.dotDashSymptomsOnLeavesPlant17.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked:
          (plant17ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant17:
          plant17ControllerBanana.selectedOptionSeverityScorePlant17.value ??
              '',
      selectedOptionVarietyPlant17:
          plant17ControllerBanana.selectedOptionVarietyPlant17.value ?? '',
      localVarietyOtherPlant17Controller:
          plant17ControllerBanana.localVarietyOtherPlant17Controller.text,
      selectedImagePlant17Path: plant17ControllerBanana
          .imagePickerPlant17Controller.selectedImagePlant17Path.value,
      selectedImagePlant17Size: plant17ControllerBanana
          .imagePickerPlant17Controller.selectedImagePlant17Size.value,
      numberOfWinglessColoniesLeafSheathPlant17: int.tryParse(
              plant17ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant17.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant17: int.tryParse(
              plant17ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant17.text) ??
          0,
      numberOfWinglessColoniesNeckPlant17: int.tryParse(plant17ControllerBanana
              .numberOfWinglessColoniesNeckPlant17.text) ??
          0,
      numberOfWingedColoniesNeckPlant17: int.tryParse(
              plant17ControllerBanana.numberOfWingedColoniesNeckPlant17.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant17: int.tryParse(
              plant17ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant17.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant17: int.tryParse(
              plant17ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant17.text) ??
          0,
      selectedOptionCMVPlant17:
          plant17ControllerBanana.selectedOptionCMVPlant17.value ?? "",
      selectedOptionBSVPlant17:
          plant17ControllerBanana.selectedOptionBSVPlant17.value ?? "",
      selectedOptionBXWPlant17:
          plant17ControllerBanana.selectedOptionBXWPlant17.value ?? "",
      selectedOptionSigatokaPlant17:
          plant17ControllerBanana.selectedOptionSigatokaPlant17.value ?? "",
      selectedOptionFusariumWiltPlant17:
          plant17ControllerBanana.selectedOptionFusariumWiltPlant17.value ?? "",
      sampleCollectedPlant17Controller:
          plant17ControllerBanana.sampleCollectedPlant17Controller.text,

      //Plant18
      totalSuckerNumberPlant18Controller: int.tryParse(plant18ControllerBanana
              .totalSuckerNumberPlant18Controller.text) ??
          0,
      surveyedSuckerPlant18Controller: int.tryParse(
              plant18ControllerBanana.surveyedSuckerPlant18Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant18:
          plant18ControllerBanana.selectedOptionDiseaseStatePlant18.value ?? '',
      no_symptomsPlant18:
          (plant18ControllerBanana.no_symptomsPlant18.value).toString(),
      bunchingPlant18:
          (plant18ControllerBanana.bunchingPlant18.value).toString(),
      dotDashSymptomsOnLeavesPlant18:
          (plant18ControllerBanana.dotDashSymptomsOnLeavesPlant18.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked:
          (plant18ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant18:
          plant18ControllerBanana.selectedOptionSeverityScorePlant18.value ??
              '',
      selectedOptionVarietyPlant18:
          plant18ControllerBanana.selectedOptionVarietyPlant18.value ?? '',
      localVarietyOtherPlant18Controller:
          plant18ControllerBanana.localVarietyOtherPlant18Controller.text,
      selectedImagePlant18Path: plant18ControllerBanana
          .imagePickerPlant18Controller.selectedImagePlant18Path.value,
      selectedImagePlant18Size: plant18ControllerBanana
          .imagePickerPlant18Controller.selectedImagePlant18Size.value,
      numberOfWinglessColoniesLeafSheathPlant18: int.tryParse(
              plant18ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant18.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant18: int.tryParse(
              plant18ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant18.text) ??
          0,
      numberOfWinglessColoniesNeckPlant18: int.tryParse(plant18ControllerBanana
              .numberOfWinglessColoniesNeckPlant18.text) ??
          0,
      numberOfWingedColoniesNeckPlant18: int.tryParse(
              plant18ControllerBanana.numberOfWingedColoniesNeckPlant18.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant18: int.tryParse(
              plant18ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant18.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant18: int.tryParse(
              plant18ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant18.text) ??
          0,
      selectedOptionCMVPlant18:
          plant18ControllerBanana.selectedOptionCMVPlant18.value ?? "",
      selectedOptionBSVPlant18:
          plant18ControllerBanana.selectedOptionBSVPlant18.value ?? "",
      selectedOptionBXWPlant18:
          plant18ControllerBanana.selectedOptionBXWPlant18.value ?? "",
      selectedOptionSigatokaPlant18:
          plant18ControllerBanana.selectedOptionSigatokaPlant18.value ?? "",
      selectedOptionFusariumWiltPlant18:
          plant18ControllerBanana.selectedOptionFusariumWiltPlant18.value ?? "",
      sampleCollectedPlant18Controller:
          plant18ControllerBanana.sampleCollectedPlant18Controller.text,

      //Plant19
      totalSuckerNumberPlant19Controller: int.tryParse(plant19ControllerBanana
              .totalSuckerNumberPlant19Controller.text) ??
          0,
      surveyedSuckerPlant19Controller: int.tryParse(
              plant19ControllerBanana.surveyedSuckerPlant19Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant19:
          plant19ControllerBanana.selectedOptionDiseaseStatePlant19.value ?? '',
      no_symptomsPlant19:
          (plant19ControllerBanana.no_symptomsPlant19.value).toString(),
      bunchingPlant19:
          (plant19ControllerBanana.bunchingPlant19.value).toString(),
      dotDashSymptomsOnLeavesPlant19:
          (plant19ControllerBanana.dotDashSymptomsOnLeavesPlant19.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked:
          (plant19ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant19:
          plant19ControllerBanana.selectedOptionSeverityScorePlant19.value ??
              '',
      selectedOptionVarietyPlant19:
          plant19ControllerBanana.selectedOptionVarietyPlant19.value ?? '',
      localVarietyOtherPlant19Controller:
          plant19ControllerBanana.localVarietyOtherPlant19Controller.text,
      selectedImagePlant19Path: plant19ControllerBanana
          .imagePickerPlant19Controller.selectedImagePlant19Path.value,
      selectedImagePlant19Size: plant19ControllerBanana
          .imagePickerPlant19Controller.selectedImagePlant19Size.value,
      numberOfWinglessColoniesLeafSheathPlant19: int.tryParse(
              plant19ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant19.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant19: int.tryParse(
              plant19ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant19.text) ??
          0,
      numberOfWinglessColoniesNeckPlant19: int.tryParse(plant19ControllerBanana
              .numberOfWinglessColoniesNeckPlant19.text) ??
          0,
      numberOfWingedColoniesNeckPlant19: int.tryParse(
              plant19ControllerBanana.numberOfWingedColoniesNeckPlant19.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant19: int.tryParse(
              plant19ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant19.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant19: int.tryParse(
              plant19ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant19.text) ??
          0,
      selectedOptionCMVPlant19:
          plant19ControllerBanana.selectedOptionCMVPlant19.value ?? "",
      selectedOptionBSVPlant19:
          plant19ControllerBanana.selectedOptionBSVPlant19.value ?? "",
      selectedOptionBXWPlant19:
          plant19ControllerBanana.selectedOptionBXWPlant19.value ?? "",
      selectedOptionSigatokaPlant19:
          plant19ControllerBanana.selectedOptionSigatokaPlant19.value ?? "",
      selectedOptionFusariumWiltPlant19:
          plant19ControllerBanana.selectedOptionFusariumWiltPlant19.value ?? "",
      sampleCollectedPlant19Controller:
          plant19ControllerBanana.sampleCollectedPlant19Controller.text,

      //Plant20
      totalSuckerNumberPlant20Controller: int.tryParse(plant20ControllerBanana
              .totalSuckerNumberPlant20Controller.text) ??
          0,
      surveyedSuckerPlant20Controller: int.tryParse(
              plant20ControllerBanana.surveyedSuckerPlant20Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant20:
          plant20ControllerBanana.selectedOptionDiseaseStatePlant20.value ?? '',
      no_symptomsPlant20:
          (plant20ControllerBanana.no_symptomsPlant20.value).toString(),
      bunchingPlant20:
          (plant20ControllerBanana.bunchingPlant20.value).toString(),
      dotDashSymptomsOnLeavesPlant20:
          (plant20ControllerBanana.dotDashSymptomsOnLeavesPlant20.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked:
          (plant20ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant20:
          plant20ControllerBanana.selectedOptionSeverityScorePlant20.value ??
              '',
      selectedOptionVarietyPlant20:
          plant20ControllerBanana.selectedOptionVarietyPlant20.value ?? '',
      localVarietyOtherPlant20Controller:
          plant20ControllerBanana.localVarietyOtherPlant20Controller.text,
      selectedImagePlant20Path: plant20ControllerBanana
          .imagePickerPlant20Controller.selectedImagePlant20Path.value,
      selectedImagePlant20Size: plant20ControllerBanana
          .imagePickerPlant20Controller.selectedImagePlant20Size.value,
      numberOfWinglessColoniesLeafSheathPlant20: int.tryParse(
              plant20ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant20.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant20: int.tryParse(
              plant20ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant20.text) ??
          0,
      numberOfWinglessColoniesNeckPlant20: int.tryParse(plant20ControllerBanana
              .numberOfWinglessColoniesNeckPlant20.text) ??
          0,
      numberOfWingedColoniesNeckPlant20: int.tryParse(
              plant20ControllerBanana.numberOfWingedColoniesNeckPlant20.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant20: int.tryParse(
              plant20ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant20.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant20: int.tryParse(
              plant20ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant20.text) ??
          0,
      selectedOptionCMVPlant20:
          plant20ControllerBanana.selectedOptionCMVPlant20.value ?? "",
      selectedOptionBSVPlant20:
          plant20ControllerBanana.selectedOptionBSVPlant20.value ?? "",
      selectedOptionBXWPlant20:
          plant20ControllerBanana.selectedOptionBXWPlant20.value ?? "",
      selectedOptionSigatokaPlant20:
          plant20ControllerBanana.selectedOptionSigatokaPlant20.value ?? "",
      selectedOptionFusariumWiltPlant20:
          plant20ControllerBanana.selectedOptionFusariumWiltPlant20.value ?? "",
      sampleCollectedPlant20Controller:
          plant20ControllerBanana.sampleCollectedPlant20Controller.text,

      //Plant21
      totalSuckerNumberPlant21Controller: int.tryParse(plant21ControllerBanana
              .totalSuckerNumberPlant21Controller.text) ??
          0,
      surveyedSuckerPlant21Controller: int.tryParse(
              plant21ControllerBanana.surveyedSuckerPlant21Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant21:
          plant21ControllerBanana.selectedOptionDiseaseStatePlant21.value ?? '',
      no_symptomsPlant21:
          (plant21ControllerBanana.no_symptomsPlant21.value).toString(),
      bunchingPlant21:
          (plant21ControllerBanana.bunchingPlant21.value).toString(),
      dotDashSymptomsOnLeavesPlant21:
          (plant21ControllerBanana.dotDashSymptomsOnLeavesPlant21.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked:
          (plant21ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant21:
          plant21ControllerBanana.selectedOptionSeverityScorePlant21.value ??
              '',
      selectedOptionVarietyPlant21:
          plant21ControllerBanana.selectedOptionVarietyPlant21.value ?? '',
      localVarietyOtherPlant21Controller:
          plant21ControllerBanana.localVarietyOtherPlant21Controller.text,
      selectedImagePlant21Path: plant21ControllerBanana
          .imagePickerPlant21Controller.selectedImagePlant21Path.value,
      selectedImagePlant21Size: plant21ControllerBanana
          .imagePickerPlant21Controller.selectedImagePlant21Size.value,
      numberOfWinglessColoniesLeafSheathPlant21: int.tryParse(
              plant21ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant21.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant21: int.tryParse(
              plant21ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant21.text) ??
          0,
      numberOfWinglessColoniesNeckPlant21: int.tryParse(plant21ControllerBanana
              .numberOfWinglessColoniesNeckPlant21.text) ??
          0,
      numberOfWingedColoniesNeckPlant21: int.tryParse(
              plant21ControllerBanana.numberOfWingedColoniesNeckPlant21.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant21: int.tryParse(
              plant21ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant21.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant21: int.tryParse(
              plant21ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant21.text) ??
          0,
      selectedOptionCMVPlant21:
          plant21ControllerBanana.selectedOptionCMVPlant21.value ?? "",
      selectedOptionBSVPlant21:
          plant21ControllerBanana.selectedOptionBSVPlant21.value ?? "",
      selectedOptionBXWPlant21:
          plant21ControllerBanana.selectedOptionBXWPlant21.value ?? "",
      selectedOptionSigatokaPlant21:
          plant21ControllerBanana.selectedOptionSigatokaPlant21.value ?? "",
      selectedOptionFusariumWiltPlant21:
          plant21ControllerBanana.selectedOptionFusariumWiltPlant21.value ?? "",
      sampleCollectedPlant21Controller:
          plant21ControllerBanana.sampleCollectedPlant21Controller.text,

      //Plant22
      totalSuckerNumberPlant22Controller: int.tryParse(plant22ControllerBanana
              .totalSuckerNumberPlant22Controller.text) ??
          0,
      surveyedSuckerPlant22Controller: int.tryParse(
              plant22ControllerBanana.surveyedSuckerPlant22Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant22:
          plant22ControllerBanana.selectedOptionDiseaseStatePlant22.value ?? '',
      no_symptomsPlant22:
          (plant22ControllerBanana.no_symptomsPlant22.value).toString(),
      bunchingPlant22:
          (plant22ControllerBanana.bunchingPlant22.value).toString(),
      dotDashSymptomsOnLeavesPlant22:
          (plant22ControllerBanana.dotDashSymptomsOnLeavesPlant22.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked:
          (plant22ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant22:
          plant22ControllerBanana.selectedOptionSeverityScorePlant22.value ??
              '',
      selectedOptionVarietyPlant22:
          plant22ControllerBanana.selectedOptionVarietyPlant22.value ?? '',
      localVarietyOtherPlant22Controller:
          plant22ControllerBanana.localVarietyOtherPlant22Controller.text,
      selectedImagePlant22Path: plant22ControllerBanana
          .imagePickerPlant22Controller.selectedImagePlant22Path.value,
      selectedImagePlant22Size: plant22ControllerBanana
          .imagePickerPlant22Controller.selectedImagePlant22Size.value,
      numberOfWinglessColoniesLeafSheathPlant22: int.tryParse(
              plant22ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant22.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant22: int.tryParse(
              plant22ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant22.text) ??
          0,
      numberOfWinglessColoniesNeckPlant22: int.tryParse(plant22ControllerBanana
              .numberOfWinglessColoniesNeckPlant22.text) ??
          0,
      numberOfWingedColoniesNeckPlant22: int.tryParse(
              plant22ControllerBanana.numberOfWingedColoniesNeckPlant22.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant22: int.tryParse(
              plant22ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant22.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant22: int.tryParse(
              plant22ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant22.text) ??
          0,
      selectedOptionCMVPlant22:
          plant22ControllerBanana.selectedOptionCMVPlant22.value ?? "",
      selectedOptionBSVPlant22:
          plant22ControllerBanana.selectedOptionBSVPlant22.value ?? "",
      selectedOptionBXWPlant22:
          plant22ControllerBanana.selectedOptionBXWPlant22.value ?? "",
      selectedOptionSigatokaPlant22:
          plant22ControllerBanana.selectedOptionSigatokaPlant22.value ?? "",
      selectedOptionFusariumWiltPlant22:
          plant22ControllerBanana.selectedOptionFusariumWiltPlant22.value ?? "",
      sampleCollectedPlant22Controller:
          plant22ControllerBanana.sampleCollectedPlant22Controller.text,

      //Plant23
      totalSuckerNumberPlant23Controller: int.tryParse(plant23ControllerBanana
              .totalSuckerNumberPlant23Controller.text) ??
          0,
      surveyedSuckerPlant23Controller: int.tryParse(
              plant23ControllerBanana.surveyedSuckerPlant23Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant23:
          plant23ControllerBanana.selectedOptionDiseaseStatePlant23.value ?? '',
      no_symptomsPlant23:
          (plant23ControllerBanana.no_symptomsPlant23.value).toString(),
      bunchingPlant23:
          (plant23ControllerBanana.bunchingPlant23.value).toString(),
      dotDashSymptomsOnLeavesPlant23:
          (plant23ControllerBanana.dotDashSymptomsOnLeavesPlant23.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked:
          (plant23ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant23:
          plant23ControllerBanana.selectedOptionSeverityScorePlant23.value ??
              '',
      selectedOptionVarietyPlant23:
          plant23ControllerBanana.selectedOptionVarietyPlant23.value ?? '',
      localVarietyOtherPlant23Controller:
          plant23ControllerBanana.localVarietyOtherPlant23Controller.text,
      selectedImagePlant23Path: plant23ControllerBanana
          .imagePickerPlant23Controller.selectedImagePlant23Path.value,
      selectedImagePlant23Size: plant23ControllerBanana
          .imagePickerPlant23Controller.selectedImagePlant23Size.value,
      numberOfWinglessColoniesLeafSheathPlant23: int.tryParse(
              plant23ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant23.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant23: int.tryParse(
              plant23ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant23.text) ??
          0,
      numberOfWinglessColoniesNeckPlant23: int.tryParse(plant23ControllerBanana
              .numberOfWinglessColoniesNeckPlant23.text) ??
          0,
      numberOfWingedColoniesNeckPlant23: int.tryParse(
              plant23ControllerBanana.numberOfWingedColoniesNeckPlant23.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant23: int.tryParse(
              plant23ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant23.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant23: int.tryParse(
              plant23ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant23.text) ??
          0,
      selectedOptionCMVPlant23:
          plant23ControllerBanana.selectedOptionCMVPlant23.value ?? "",
      selectedOptionBSVPlant23:
          plant23ControllerBanana.selectedOptionBSVPlant23.value ?? "",
      selectedOptionBXWPlant23:
          plant23ControllerBanana.selectedOptionBXWPlant23.value ?? "",
      selectedOptionSigatokaPlant23:
          plant23ControllerBanana.selectedOptionSigatokaPlant23.value ?? "",
      selectedOptionFusariumWiltPlant23:
          plant23ControllerBanana.selectedOptionFusariumWiltPlant23.value ?? "",
      sampleCollectedPlant23Controller:
          plant23ControllerBanana.sampleCollectedPlant23Controller.text,

      //Plant24
      totalSuckerNumberPlant24Controller: int.tryParse(plant24ControllerBanana
              .totalSuckerNumberPlant24Controller.text) ??
          0,
      surveyedSuckerPlant24Controller: int.tryParse(
              plant24ControllerBanana.surveyedSuckerPlant24Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant24:
          plant24ControllerBanana.selectedOptionDiseaseStatePlant24.value ?? '',
      no_symptomsPlant24:
          (plant24ControllerBanana.no_symptomsPlant24.value).toString(),
      bunchingPlant24:
          (plant24ControllerBanana.bunchingPlant24.value).toString(),
      dotDashSymptomsOnLeavesPlant24:
          (plant24ControllerBanana.dotDashSymptomsOnLeavesPlant24.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked:
          (plant24ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant24:
          plant24ControllerBanana.selectedOptionSeverityScorePlant24.value ??
              '',
      selectedOptionVarietyPlant24:
          plant24ControllerBanana.selectedOptionVarietyPlant24.value ?? '',
      localVarietyOtherPlant24Controller:
          plant24ControllerBanana.localVarietyOtherPlant24Controller.text,
      selectedImagePlant24Path: plant24ControllerBanana
          .imagePickerPlant24Controller.selectedImagePlant24Path.value,
      selectedImagePlant24Size: plant24ControllerBanana
          .imagePickerPlant24Controller.selectedImagePlant24Size.value,
      numberOfWinglessColoniesLeafSheathPlant24: int.tryParse(
              plant24ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant24.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant24: int.tryParse(
              plant24ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant24.text) ??
          0,
      numberOfWinglessColoniesNeckPlant24: int.tryParse(plant24ControllerBanana
              .numberOfWinglessColoniesNeckPlant24.text) ??
          0,
      numberOfWingedColoniesNeckPlant24: int.tryParse(
              plant24ControllerBanana.numberOfWingedColoniesNeckPlant24.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant24: int.tryParse(
              plant24ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant24.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant24: int.tryParse(
              plant24ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant24.text) ??
          0,
      selectedOptionCMVPlant24:
          plant24ControllerBanana.selectedOptionCMVPlant24.value ?? "",
      selectedOptionBSVPlant24:
          plant24ControllerBanana.selectedOptionBSVPlant24.value ?? "",
      selectedOptionBXWPlant24:
          plant24ControllerBanana.selectedOptionBXWPlant24.value ?? "",
      selectedOptionSigatokaPlant24:
          plant24ControllerBanana.selectedOptionSigatokaPlant24.value ?? "",
      selectedOptionFusariumWiltPlant24:
          plant24ControllerBanana.selectedOptionFusariumWiltPlant24.value ?? "",
      sampleCollectedPlant24Controller:
          plant24ControllerBanana.sampleCollectedPlant24Controller.text,

      //Plant25
      totalSuckerNumberPlant25Controller: int.tryParse(plant25ControllerBanana
              .totalSuckerNumberPlant25Controller.text) ??
          0,
      surveyedSuckerPlant25Controller: int.tryParse(
              plant25ControllerBanana.surveyedSuckerPlant25Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant25:
          plant25ControllerBanana.selectedOptionDiseaseStatePlant25.value ?? '',
      no_symptomsPlant25:
          (plant25ControllerBanana.no_symptomsPlant25.value).toString(),
      bunchingPlant25:
          (plant25ControllerBanana.bunchingPlant25.value).toString(),
      dotDashSymptomsOnLeavesPlant25:
          (plant25ControllerBanana.dotDashSymptomsOnLeavesPlant25.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked:
          (plant25ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant25:
          plant25ControllerBanana.selectedOptionSeverityScorePlant25.value ??
              '',
      selectedOptionVarietyPlant25:
          plant25ControllerBanana.selectedOptionVarietyPlant25.value ?? '',
      localVarietyOtherPlant25Controller:
          plant25ControllerBanana.localVarietyOtherPlant25Controller.text,
      selectedImagePlant25Path: plant25ControllerBanana
          .imagePickerPlant25Controller.selectedImagePlant25Path.value,
      selectedImagePlant25Size: plant25ControllerBanana
          .imagePickerPlant25Controller.selectedImagePlant25Size.value,
      numberOfWinglessColoniesLeafSheathPlant25: int.tryParse(
              plant25ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant25.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant25: int.tryParse(
              plant25ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant25.text) ??
          0,
      numberOfWinglessColoniesNeckPlant25: int.tryParse(plant25ControllerBanana
              .numberOfWinglessColoniesNeckPlant25.text) ??
          0,
      numberOfWingedColoniesNeckPlant25: int.tryParse(
              plant25ControllerBanana.numberOfWingedColoniesNeckPlant25.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant25: int.tryParse(
              plant25ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant25.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant25: int.tryParse(
              plant25ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant25.text) ??
          0,
      selectedOptionCMVPlant25:
          plant25ControllerBanana.selectedOptionCMVPlant25.value ?? "",
      selectedOptionBSVPlant25:
          plant25ControllerBanana.selectedOptionBSVPlant25.value ?? "",
      selectedOptionBXWPlant25:
          plant25ControllerBanana.selectedOptionBXWPlant25.value ?? "",
      selectedOptionSigatokaPlant25:
          plant25ControllerBanana.selectedOptionSigatokaPlant25.value ?? "",
      selectedOptionFusariumWiltPlant25:
          plant25ControllerBanana.selectedOptionFusariumWiltPlant25.value ?? "",
      sampleCollectedPlant25Controller:
          plant25ControllerBanana.sampleCollectedPlant25Controller.text,

      //Plant26
      totalSuckerNumberPlant26Controller: int.tryParse(plant26ControllerBanana
              .totalSuckerNumberPlant26Controller.text) ??
          0,
      surveyedSuckerPlant26Controller: int.tryParse(
              plant26ControllerBanana.surveyedSuckerPlant26Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant26:
          plant26ControllerBanana.selectedOptionDiseaseStatePlant26.value ?? '',
      no_symptomsPlant26:
          (plant26ControllerBanana.no_symptomsPlant26.value).toString(),
      bunchingPlant26:
          (plant26ControllerBanana.bunchingPlant26.value).toString(),
      dotDashSymptomsOnLeavesPlant26:
          (plant26ControllerBanana.dotDashSymptomsOnLeavesPlant26.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked:
          (plant26ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant26:
          plant26ControllerBanana.selectedOptionSeverityScorePlant26.value ??
              '',
      selectedOptionVarietyPlant26:
          plant26ControllerBanana.selectedOptionVarietyPlant26.value ?? '',
      localVarietyOtherPlant26Controller:
          plant26ControllerBanana.localVarietyOtherPlant26Controller.text,
      selectedImagePlant26Path: plant26ControllerBanana
          .imagePickerPlant26Controller.selectedImagePlant26Path.value,
      selectedImagePlant26Size: plant26ControllerBanana
          .imagePickerPlant26Controller.selectedImagePlant26Size.value,
      numberOfWinglessColoniesLeafSheathPlant26: int.tryParse(
              plant26ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant26.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant26: int.tryParse(
              plant26ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant26.text) ??
          0,
      numberOfWinglessColoniesNeckPlant26: int.tryParse(plant26ControllerBanana
              .numberOfWinglessColoniesNeckPlant26.text) ??
          0,
      numberOfWingedColoniesNeckPlant26: int.tryParse(
              plant26ControllerBanana.numberOfWingedColoniesNeckPlant26.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant26: int.tryParse(
              plant26ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant26.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant26: int.tryParse(
              plant26ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant26.text) ??
          0,
      selectedOptionCMVPlant26:
          plant26ControllerBanana.selectedOptionCMVPlant26.value ?? "",
      selectedOptionBSVPlant26:
          plant26ControllerBanana.selectedOptionBSVPlant26.value ?? "",
      selectedOptionBXWPlant26:
          plant26ControllerBanana.selectedOptionBXWPlant26.value ?? "",
      selectedOptionSigatokaPlant26:
          plant26ControllerBanana.selectedOptionSigatokaPlant26.value ?? "",
      selectedOptionFusariumWiltPlant26:
          plant26ControllerBanana.selectedOptionFusariumWiltPlant26.value ?? "",
      sampleCollectedPlant26Controller:
          plant26ControllerBanana.sampleCollectedPlant26Controller.text,

      //Plant27
      totalSuckerNumberPlant27Controller: int.tryParse(plant27ControllerBanana
              .totalSuckerNumberPlant27Controller.text) ??
          0,
      surveyedSuckerPlant27Controller: int.tryParse(
              plant27ControllerBanana.surveyedSuckerPlant27Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant27:
          plant27ControllerBanana.selectedOptionDiseaseStatePlant27.value ?? '',
      no_symptomsPlant27:
          (plant27ControllerBanana.no_symptomsPlant27.value).toString(),
      bunchingPlant27:
          (plant27ControllerBanana.bunchingPlant27.value).toString(),
      dotDashSymptomsOnLeavesPlant27:
          (plant27ControllerBanana.dotDashSymptomsOnLeavesPlant27.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked:
          (plant27ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant27:
          plant27ControllerBanana.selectedOptionSeverityScorePlant27.value ??
              '',
      selectedOptionVarietyPlant27:
          plant27ControllerBanana.selectedOptionVarietyPlant27.value ?? '',
      localVarietyOtherPlant27Controller:
          plant27ControllerBanana.localVarietyOtherPlant27Controller.text,
      selectedImagePlant27Path: plant27ControllerBanana
          .imagePickerPlant27Controller.selectedImagePlant27Path.value,
      selectedImagePlant27Size: plant27ControllerBanana
          .imagePickerPlant27Controller.selectedImagePlant27Size.value,
      numberOfWinglessColoniesLeafSheathPlant27: int.tryParse(
              plant27ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant27.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant27: int.tryParse(
              plant27ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant27.text) ??
          0,
      numberOfWinglessColoniesNeckPlant27: int.tryParse(plant27ControllerBanana
              .numberOfWinglessColoniesNeckPlant27.text) ??
          0,
      numberOfWingedColoniesNeckPlant27: int.tryParse(
              plant27ControllerBanana.numberOfWingedColoniesNeckPlant27.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant27: int.tryParse(
              plant27ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant27.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant27: int.tryParse(
              plant27ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant27.text) ??
          0,
      selectedOptionCMVPlant27:
          plant27ControllerBanana.selectedOptionCMVPlant27.value ?? "",
      selectedOptionBSVPlant27:
          plant27ControllerBanana.selectedOptionBSVPlant27.value ?? "",
      selectedOptionBXWPlant27:
          plant27ControllerBanana.selectedOptionBXWPlant27.value ?? "",
      selectedOptionSigatokaPlant27:
          plant27ControllerBanana.selectedOptionSigatokaPlant27.value ?? "",
      selectedOptionFusariumWiltPlant27:
          plant27ControllerBanana.selectedOptionFusariumWiltPlant27.value ?? "",
      sampleCollectedPlant27Controller:
          plant27ControllerBanana.sampleCollectedPlant27Controller.text,

      //Plant28
      totalSuckerNumberPlant28Controller: int.tryParse(plant28ControllerBanana
              .totalSuckerNumberPlant28Controller.text) ??
          0,
      surveyedSuckerPlant28Controller: int.tryParse(
              plant28ControllerBanana.surveyedSuckerPlant28Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant28:
          plant28ControllerBanana.selectedOptionDiseaseStatePlant28.value ?? '',
      no_symptomsPlant28:
          (plant28ControllerBanana.no_symptomsPlant28.value).toString(),
      bunchingPlant28:
          (plant28ControllerBanana.bunchingPlant28.value).toString(),
      dotDashSymptomsOnLeavesPlant28:
          (plant28ControllerBanana.dotDashSymptomsOnLeavesPlant28.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked:
          (plant28ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant28:
          plant28ControllerBanana.selectedOptionSeverityScorePlant28.value ??
              '',
      selectedOptionVarietyPlant28:
          plant28ControllerBanana.selectedOptionVarietyPlant28.value ?? '',
      localVarietyOtherPlant28Controller:
          plant28ControllerBanana.localVarietyOtherPlant28Controller.text,
      selectedImagePlant28Path: plant28ControllerBanana
          .imagePickerPlant28Controller.selectedImagePlant28Path.value,
      selectedImagePlant28Size: plant28ControllerBanana
          .imagePickerPlant28Controller.selectedImagePlant28Size.value,
      numberOfWinglessColoniesLeafSheathPlant28: int.tryParse(
              plant28ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant28.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant28: int.tryParse(
              plant28ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant28.text) ??
          0,
      numberOfWinglessColoniesNeckPlant28: int.tryParse(plant28ControllerBanana
              .numberOfWinglessColoniesNeckPlant28.text) ??
          0,
      numberOfWingedColoniesNeckPlant28: int.tryParse(
              plant28ControllerBanana.numberOfWingedColoniesNeckPlant28.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant28: int.tryParse(
              plant28ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant28.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant28: int.tryParse(
              plant28ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant28.text) ??
          0,
      selectedOptionCMVPlant28:
          plant28ControllerBanana.selectedOptionCMVPlant28.value ?? "",
      selectedOptionBSVPlant28:
          plant28ControllerBanana.selectedOptionBSVPlant28.value ?? "",
      selectedOptionBXWPlant28:
          plant28ControllerBanana.selectedOptionBXWPlant28.value ?? "",
      selectedOptionSigatokaPlant28:
          plant28ControllerBanana.selectedOptionSigatokaPlant28.value ?? "",
      selectedOptionFusariumWiltPlant28:
          plant28ControllerBanana.selectedOptionFusariumWiltPlant28.value ?? "",
      sampleCollectedPlant28Controller:
          plant28ControllerBanana.sampleCollectedPlant28Controller.text,

      //Plant29
      totalSuckerNumberPlant29Controller: int.tryParse(plant29ControllerBanana
              .totalSuckerNumberPlant29Controller.text) ??
          0,
      surveyedSuckerPlant29Controller: int.tryParse(
              plant29ControllerBanana.surveyedSuckerPlant29Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant29:
          plant29ControllerBanana.selectedOptionDiseaseStatePlant29.value ?? '',
      no_symptomsPlant29:
          (plant29ControllerBanana.no_symptomsPlant29.value).toString(),
      bunchingPlant29:
          (plant29ControllerBanana.bunchingPlant29.value).toString(),
      dotDashSymptomsOnLeavesPlant29:
          (plant29ControllerBanana.dotDashSymptomsOnLeavesPlant29.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked:
          (plant29ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant29:
          plant29ControllerBanana.selectedOptionSeverityScorePlant29.value ??
              '',
      selectedOptionVarietyPlant29:
          plant29ControllerBanana.selectedOptionVarietyPlant29.value ?? '',
      localVarietyOtherPlant29Controller:
          plant29ControllerBanana.localVarietyOtherPlant29Controller.text,
      selectedImagePlant29Path: plant29ControllerBanana
          .imagePickerPlant29Controller.selectedImagePlant29Path.value,
      selectedImagePlant29Size: plant29ControllerBanana
          .imagePickerPlant29Controller.selectedImagePlant29Size.value,
      numberOfWinglessColoniesLeafSheathPlant29: int.tryParse(
              plant29ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant29.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant29: int.tryParse(
              plant29ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant29.text) ??
          0,
      numberOfWinglessColoniesNeckPlant29: int.tryParse(plant29ControllerBanana
              .numberOfWinglessColoniesNeckPlant29.text) ??
          0,
      numberOfWingedColoniesNeckPlant29: int.tryParse(
              plant29ControllerBanana.numberOfWingedColoniesNeckPlant29.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant29: int.tryParse(
              plant29ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant29.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant29: int.tryParse(
              plant29ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant29.text) ??
          0,
      selectedOptionCMVPlant29:
          plant29ControllerBanana.selectedOptionCMVPlant29.value ?? "",
      selectedOptionBSVPlant29:
          plant29ControllerBanana.selectedOptionBSVPlant29.value ?? "",
      selectedOptionBXWPlant29:
          plant29ControllerBanana.selectedOptionBXWPlant29.value ?? "",
      selectedOptionSigatokaPlant29:
          plant29ControllerBanana.selectedOptionSigatokaPlant29.value ?? "",
      selectedOptionFusariumWiltPlant29:
          plant29ControllerBanana.selectedOptionFusariumWiltPlant29.value ?? "",
      sampleCollectedPlant29Controller:
          plant29ControllerBanana.sampleCollectedPlant29Controller.text,

      //Plant30
      totalSuckerNumberPlant30Controller: int.tryParse(plant30ControllerBanana
              .totalSuckerNumberPlant30Controller.text) ??
          0,
      surveyedSuckerPlant30Controller: int.tryParse(
              plant30ControllerBanana.surveyedSuckerPlant30Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant30:
          plant30ControllerBanana.selectedOptionDiseaseStatePlant30.value ?? '',
      no_symptomsPlant30:
          (plant30ControllerBanana.no_symptomsPlant30.value).toString(),
      bunchingPlant30:
          (plant30ControllerBanana.bunchingPlant30.value).toString(),
      dotDashSymptomsOnLeavesPlant30:
          (plant30ControllerBanana.dotDashSymptomsOnLeavesPlant30.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked:
          (plant30ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant30:
          plant30ControllerBanana.selectedOptionSeverityScorePlant30.value ??
              '',
      selectedOptionVarietyPlant30:
          plant30ControllerBanana.selectedOptionVarietyPlant30.value ?? '',
      localVarietyOtherPlant30Controller:
          plant30ControllerBanana.localVarietyOtherPlant30Controller.text,
      selectedImagePlant30Path: plant30ControllerBanana
          .imagePickerPlant30Controller.selectedImagePlant30Path.value,
      selectedImagePlant30Size: plant30ControllerBanana
          .imagePickerPlant30Controller.selectedImagePlant30Size.value,
      numberOfWinglessColoniesLeafSheathPlant30: int.tryParse(
              plant30ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant30.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant30: int.tryParse(
              plant30ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant30.text) ??
          0,
      numberOfWinglessColoniesNeckPlant30: int.tryParse(plant30ControllerBanana
              .numberOfWinglessColoniesNeckPlant30.text) ??
          0,
      numberOfWingedColoniesNeckPlant30: int.tryParse(
              plant30ControllerBanana.numberOfWingedColoniesNeckPlant30.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant30: int.tryParse(
              plant30ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant30.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant30: int.tryParse(
              plant30ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant30.text) ??
          0,
      selectedOptionCMVPlant30:
          plant30ControllerBanana.selectedOptionCMVPlant30.value ?? "",
      selectedOptionBSVPlant30:
          plant30ControllerBanana.selectedOptionBSVPlant30.value ?? "",
      selectedOptionBXWPlant30:
          plant30ControllerBanana.selectedOptionBXWPlant30.value ?? "",
      selectedOptionSigatokaPlant30:
          plant30ControllerBanana.selectedOptionSigatokaPlant30.value ?? "",
      selectedOptionFusariumWiltPlant30:
          plant30ControllerBanana.selectedOptionFusariumWiltPlant30.value ?? "",
      sampleCollectedPlant30Controller:
          plant30ControllerBanana.sampleCollectedPlant30Controller.text,
    );

    print('****************************************');
    print('pendant la creation de l\'objet');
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

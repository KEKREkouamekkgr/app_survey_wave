import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../data/databases/db_local_banana.dart';
import '../../../../data/models/banana/survey_banana_model.dart';
import '../../../../routes/app_pages.dart';
import 'general_information_banana_controller.dart';
import 'survey_general_plant1_banana_controller.dart';
import 'survey_general_plant2_banana_controller.dart';
import 'survey_general_plant3_banana_controller.dart';
import 'survey_general_plant4_banana_controller.dart';
import 'survey_general_plant5_banana_controller.dart';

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
  var pageTotal = 1.obs;
  // var pageTotal = 30.obs;
  var isSubmitting = false.obs;

  // var pageTotal = 1.obs;
  void nextPage() {
    if (currentPage.value < pageTotal.value) {
      print("Avant La page courant $currentPage");
      pageController.nextPage(
        duration: Duration(milliseconds: 800),
        curve: Curves.ease,
      );
      currentPage.value++;
      print("Après La page courant $currentPage");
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

  Future<void> submitForm() async {
    // Simulate a network request or form submission delay
    await Future.delayed(Duration(seconds: 2));
    print("**************************************** selectedImageFarmPath: " +
        generalInformationControllerBanana
            .imagePickerFarmController.selectedImageFarmPath.value);
    print("**************************************** selectedImageFarmSize:" +
        generalInformationControllerBanana
            .imagePickerFarmController.selectedImageFarmSize.value);
    SurveyBananaModel newSurveyBanana = SurveyBananaModel(
      // InfoGeneral
      user_id:
          int.parse(generalInformationControllerBanana.userIdController.text),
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
      totalSuckerNumberPlant1Controller: int.parse(
          plant1ControllerBanana.totalSuckerNumberPlant1Controller.text),
      surveyedSuckerPlant1Controller:
          int.parse(plant1ControllerBanana.surveyedSuckerPlant1Controller.text),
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
      numberOfWinglessColoniesLeafSheathPlant1: int.parse(
          plant1ControllerBanana.numberOfWinglessColoniesLeafSheathPlant1.text),
      numberOfWingedColoniesLeafSheathPlant1: int.parse(
          plant1ControllerBanana.numberOfWingedColoniesLeafSheathPlant1.text),
      numberOfWinglessColoniesNeckPlant1: int.parse(
          plant1ControllerBanana.numberOfWinglessColoniesNeckPlant1.text),
      numberOfWingedColoniesNeckPlant1: int.parse(
          plant1ControllerBanana.numberOfWingedColoniesNeckPlant1.text),
      numberOfWinglessColoniesBaseOfPseudostemPlant1: int.parse(
          plant1ControllerBanana
              .numberOfWinglessColoniesBaseOfPseudostemPlant1.text),
      numberOfWingedColoniesBaseOfPseudostemPlant1: int.parse(
          plant1ControllerBanana
              .numberOfWingedColoniesBaseOfPseudostemPlant1.text),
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
      totalSuckerNumberPlant2Controller: int.parse(
          plant2ControllerBanana.totalSuckerNumberPlant2Controller.text),
      surveyedSuckerPlant2Controller:
          int.parse(plant2ControllerBanana.surveyedSuckerPlant2Controller.text),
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
      numberOfWinglessColoniesLeafSheathPlant2: int.parse(
          plant2ControllerBanana.numberOfWinglessColoniesLeafSheathPlant2.text),
      numberOfWingedColoniesLeafSheathPlant2: int.parse(
          plant2ControllerBanana.numberOfWingedColoniesLeafSheathPlant2.text),
      numberOfWinglessColoniesNeckPlant2: int.parse(
          plant2ControllerBanana.numberOfWinglessColoniesNeckPlant2.text),
      numberOfWingedColoniesNeckPlant2: int.parse(
          plant2ControllerBanana.numberOfWingedColoniesNeckPlant2.text),
      numberOfWinglessColoniesBaseOfPseudostemPlant2: int.parse(
          plant2ControllerBanana
              .numberOfWinglessColoniesBaseOfPseudostemPlant2.text),
      numberOfWingedColoniesBaseOfPseudostemPlant2: int.parse(
          plant2ControllerBanana
              .numberOfWingedColoniesBaseOfPseudostemPlant2.text),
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
      totalSuckerNumberPlant3Controller: int.parse(
          plant3ControllerBanana.totalSuckerNumberPlant3Controller.text),
      surveyedSuckerPlant3Controller:
          int.parse(plant3ControllerBanana.surveyedSuckerPlant3Controller.text),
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
      numberOfWinglessColoniesLeafSheathPlant3: int.parse(
          plant3ControllerBanana.numberOfWinglessColoniesLeafSheathPlant3.text),
      numberOfWingedColoniesLeafSheathPlant3: int.parse(
          plant3ControllerBanana.numberOfWingedColoniesLeafSheathPlant3.text),
      numberOfWinglessColoniesNeckPlant3: int.parse(
          plant3ControllerBanana.numberOfWinglessColoniesNeckPlant3.text),
      numberOfWingedColoniesNeckPlant3: int.parse(
          plant3ControllerBanana.numberOfWingedColoniesNeckPlant3.text),
      numberOfWinglessColoniesBaseOfPseudostemPlant3: int.parse(
          plant3ControllerBanana
              .numberOfWinglessColoniesBaseOfPseudostemPlant3.text),
      numberOfWingedColoniesBaseOfPseudostemPlant3: int.parse(
          plant3ControllerBanana
              .numberOfWingedColoniesBaseOfPseudostemPlant3.text),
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
      totalSuckerNumberPlant4Controller: int.parse(
          plant4ControllerBanana.totalSuckerNumberPlant4Controller.text),
      surveyedSuckerPlant4Controller:
          int.parse(plant4ControllerBanana.surveyedSuckerPlant4Controller.text),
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
      numberOfWinglessColoniesLeafSheathPlant4: int.parse(
          plant4ControllerBanana.numberOfWinglessColoniesLeafSheathPlant4.text),
      numberOfWingedColoniesLeafSheathPlant4: int.parse(
          plant4ControllerBanana.numberOfWingedColoniesLeafSheathPlant4.text),
      numberOfWinglessColoniesNeckPlant4: int.parse(
          plant4ControllerBanana.numberOfWinglessColoniesNeckPlant4.text),
      numberOfWingedColoniesNeckPlant4: int.parse(
          plant4ControllerBanana.numberOfWingedColoniesNeckPlant4.text),
      numberOfWinglessColoniesBaseOfPseudostemPlant4: int.parse(
          plant4ControllerBanana
              .numberOfWinglessColoniesBaseOfPseudostemPlant4.text),
      numberOfWingedColoniesBaseOfPseudostemPlant4: int.parse(
          plant4ControllerBanana
              .numberOfWingedColoniesBaseOfPseudostemPlant4.text),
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
      totalSuckerNumberPlant5Controller: int.parse(
          plant5ControllerBanana.totalSuckerNumberPlant5Controller.text),
      surveyedSuckerPlant5Controller:
          int.parse(plant5ControllerBanana.surveyedSuckerPlant5Controller.text),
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
      numberOfWinglessColoniesLeafSheathPlant5: int.parse(
          plant5ControllerBanana.numberOfWinglessColoniesLeafSheathPlant5.text),
      numberOfWingedColoniesLeafSheathPlant5: int.parse(
          plant5ControllerBanana.numberOfWingedColoniesLeafSheathPlant5.text),
      numberOfWinglessColoniesNeckPlant5: int.parse(
          plant5ControllerBanana.numberOfWinglessColoniesNeckPlant5.text),
      numberOfWingedColoniesNeckPlant5: int.parse(
          plant5ControllerBanana.numberOfWingedColoniesNeckPlant5.text),
      numberOfWinglessColoniesBaseOfPseudostemPlant5: int.parse(
          plant5ControllerBanana
              .numberOfWinglessColoniesBaseOfPseudostemPlant5.text),
      numberOfWingedColoniesBaseOfPseudostemPlant5: int.parse(
          plant5ControllerBanana
              .numberOfWingedColoniesBaseOfPseudostemPlant5.text),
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

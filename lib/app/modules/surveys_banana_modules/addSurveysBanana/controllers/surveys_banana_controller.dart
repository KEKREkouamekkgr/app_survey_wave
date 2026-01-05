import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/modules/surveys_banana_modules/addSurveysBanana/controllers/survey_general_plant1_banana_controller.dart';

import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_farm.dart';
import '../../../../data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant01.dart';
import '../../../../data/databases/db_local_banana.dart';
import '../../../../data/models/banana/survey_banana_model.dart';
import '../../../../routes/app_pages.dart';
import 'general_information_banana_controller.dart';

class SurveyControllerBanana extends GetxController {
  //TODO: Implement AddSurveysBananaController
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GeneralInformationControllerBanana generalInformationControllerBanana =
      Get.put(GeneralInformationControllerBanana());
  final ImagePickerFarmController imagePickerFarmController =
      Get.put(ImagePickerFarmController());
  final Plant1ControllerBanana plant1ControllerBanana =
      Get.put(Plant1ControllerBanana());
  final ImagePickerPlant1Controller imagePickerPlant1Controller =
      Get.put(ImagePickerPlant1Controller());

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
        formattedDatePage1:
            generalInformationControllerBanana.formattedDatePage1,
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
        selectedCountry:
            generalInformationControllerBanana.selectedCountry.value,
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
        otherProductionTypeController: generalInformationControllerBanana.otherProductionTypeController.text,
        afsController: generalInformationControllerBanana.afsController.text,
        selectedFieldAreaUnit: generalInformationControllerBanana.selectedFieldAreaUnit.value,
        imageFarmPath: imagePickerFarmController.selectedImageFarmPath.value,
        //Plant 01
        totalSuckerNumberPlant1Controller: int.parse(plant1ControllerBanana.totalSuckerNumberPlant1Controller.text),
        surveyedSuckerPlant1Controller: int.parse(plant1ControllerBanana.surveyedSuckerPlant1Controller.text),
        selectedOptionDiseaseStatePlant1: plant1ControllerBanana.selectedOptionDiseaseStatePlant1.value ?? '',
        no_symptomsPlant1: (plant1ControllerBanana.no_symptomsPlant1.value).toString(),
        bunchingPlant1: (plant1ControllerBanana.bunchingPlant1.value).toString(),
        dotDashSymptomsOnLeavesPlant1: (plant1ControllerBanana.dotDashSymptomsOnLeavesPlant1.value).toString(),
        dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked: (plant1ControllerBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value).toString(),
        selectedOptionSeverityScorePlant1: plant1ControllerBanana.selectedOptionSeverityScorePlant1.value ?? '',
        selectedOptionVarietyPlant1: plant1ControllerBanana.selectedOptionVarietyPlant1.value ?? '',
        localVarietyOtherPlant1Controller: plant1ControllerBanana.localVarietyOtherPlant1Controller.text,
        selectedImagePlant1Path: imagePickerPlant1Controller.selectedImagePlant1Path.value,
        selectedImagePlant1Size: imagePickerPlant1Controller.selectedImagePlant1Size.value,
        imagePath1: imagePickerPlant1Controller.selectedImagePlant1Path.value,
        numberOfWinglessColoniesLeafSheathPlant1: int.parse(plant1ControllerBanana.numberOfWinglessColoniesLeafSheathPlant1.text),
        numberOfWingedColoniesLeafSheathPlant1: int.parse(plant1ControllerBanana.numberOfWingedColoniesLeafSheathPlant1.text),
        numberOfWinglessColoniesNeckPlant1: int.parse(plant1ControllerBanana.numberOfWinglessColoniesNeckPlant1.text),
        numberOfWingedColoniesNeckPlant1: int.parse(plant1ControllerBanana.numberOfWingedColoniesNeckPlant1.text),
        numberOfWinglessColoniesBaseOfPseudostemPlant1: int.parse(plant1ControllerBanana.numberOfWinglessColoniesBaseOfPseudostemPlant1.text),
        numberOfWingedColoniesBaseOfPseudostemPlant1: int.parse(plant1ControllerBanana.numberOfWingedColoniesBaseOfPseudostemPlant1.text),
        selectedOptionCMVPlant1: plant1ControllerBanana.selectedOptionCMVPlant1.value ?? "",
        selectedOptionBSVPlant1: plant1ControllerBanana.selectedOptionBSVPlant1.value ?? "",
        selectedOptionBXWPlant1: plant1ControllerBanana.selectedOptionBXWPlant1.value ?? "",
        selectedOptionSigatokaPlant1: plant1ControllerBanana.selectedOptionSigatokaPlant1.value ?? "",
        selectedOptionFusariumWiltPlant1: plant1ControllerBanana.selectedOptionFusariumWiltPlant1.value ?? "",
        sampleCollectedPlant1Controller: plant1ControllerBanana.sampleCollectedPlant1Controller.text);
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
      Get.delete<SurveyControllerBanana>();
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
    imagePickerFarmController.selectedImageFarmPath.value = '';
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
  }
}

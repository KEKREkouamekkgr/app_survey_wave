import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wave_center/app/modules/surveys_banana_modules/singleViewGestionSurveysBanana/controllers/single_general_information_banana_controller.dart';
import 'package:wave_center/app/modules/surveys_banana_modules/singleViewGestionSurveysBanana/controllers/single_plant1_banana_controller.dart';
import '../../../../data/databases/db_local_banana.dart';
import '../../../../data/models/banana/survey_banana_model.dart';

class SingleGestionSurveysBananaController extends GetxController {
  //TODO: Implement SingleViewGestionSurveysBananaController

  SingleGeneralInformationBananaController
      singleGeneralInformationControllerBanana =
      Get.put(SingleGeneralInformationBananaController());

  final SinglePlant1BananaController singlePlant1BananaController =
      Get.put(SinglePlant1BananaController());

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
      print(
          '✅ Image Path loaded: ${singleSurveyBanana.selectedImagePlant1Path}');
      singlePlant1BananaController.selectedImagePlant1Size.value =
          singleSurveyBanana.selectedImagePlant1Size;
      ;
      print(
          '✅ Image Size loaded: ${singleSurveyBanana.selectedImagePlant1Size}');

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

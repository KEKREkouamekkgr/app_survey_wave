import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../data/databases/db_local_banana.dart';
import '../../../../data/models/banana/survey_banana_model.dart';

class EditSurveysBananaController extends GetxController {
  //TODO: Implement EditSurveysBananaController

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

  // SingleGeneralInformationBananaController
  //     singleGeneralInformationControllerBanana =
  //     Get.put(SingleGeneralInformationBananaController());

  var surveys = <SurveyBananaModel>[].obs;
  late var singleSurvey;
  final DatabaseLocalBanana dbLocal = DatabaseLocalBanana();
  int? currentSurveyId;
  Future<void> fetchedSurveys() async {
    try {
      final fetchedSurveys = await dbLocal.getSurveys();
      surveys.assignAll(fetchedSurveys);
    } catch (e) {
      Get.snackbar('Erreur', 'Impossible de récupérer les données');
    }
  }

  Future<void> updateSurvey(SurveyBananaModel survey) async {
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

  Future<SurveyBananaModel?> getSurveyById(int id) async {
    try {
      SurveyBananaModel? survey = await dbLocal.getSurveyById(id);
      if (survey != null) {
        print("✅ Survey récupéré avec succès : ID ${survey.id}");

        //  singleGeneralInformationControllerBanana.userIdController.text =survey.userId.toString();

        //   singleGeneralInformationControllerBanana.tmController.text,
        //  singleGeneralInformationControllerBanana.lfssController.text,
        //    singleGeneralInformationControllerBanana.lfsfController.text,
        //   singleGeneralInformationControllerBanana.dciController.text,
        //   singleGeneralInformationControllerBanana.fnController.text,

        //       singleGeneralInformationControllerBanana.formattedDatePage1,
        //   singleGeneralInformationControllerBanana.formattedTime,

        //       singleGeneralInformationControllerBanana.spaGPSAutoController.value,

        //       singleGeneralInformationControllerBanana.latGPSAutoController.value,

        //       singleGeneralInformationControllerBanana.longGPSAutoController.value,

        //       singleGeneralInformationControllerBanana.altGPSAutoController.value,

        //       singleGeneralInformationControllerBanana.accGPSAutoController.value,

        //       singleGeneralInformationControllerBanana.selectedOptionNorthSouth.value,
        //    singleGeneralInformationControllerBanana.dlaController.text,

        //       singleGeneralInformationControllerBanana.selectedOptionEastWest.value,
        //   singleGeneralInformationControllerBanana.dloController.text,

        //       singleGeneralInformationControllerBanana.selectedInstitution.value,

        //       singleGeneralInformationControllerBanana.selectedCountry.value,
        //   singleGeneralInformationControllerBanana.selectedRegion.value,

        //       singleGeneralInformationControllerBanana.selectedDistrict.value,

        //       singleGeneralInformationControllerBanana.locationVillageController.text,
        //   singleGeneralInformationControllerBanana.agroZone.value,

        //       singleGeneralInformationControllerBanana.falGPSController.text,

        //       singleGeneralInformationControllerBanana.dtslfsController.text,

        //       singleGeneralInformationControllerBanana.ncfpslfsController.text,

        //       singleGeneralInformationControllerBanana.cropAgeController.text,
        //   singleGeneralInformationControllerBanana.afsController.text,

        //       singleGeneralInformationControllerBanana.selectedFieldAreaUnit.value,
        //   singleGeneralInformationControllerBanana
        //       .otherProductionTypeController.text,
        //  imagePickerFarmController.selectedImageFarmPath.value,
        //   //Plant 01

        //    plant1ControllerBanana.totalSuckerNumberPlant1Controller.text,
        //   plant1ControllerBanana.surveyedSuckerPlant1Controller.text,
        //   plant1ControllerBanana.selectedOptionDiseaseStatePlant1.value,
        //   plant1ControllerBanana.no_symptomsPlant1.value,
        //   plant1ControllerBanana.bunchingPlant1.value,
        //   plant1ControllerBanana.dotDashSymptomsOnLeavesPlant1.value,
        //   plant1ControllerBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value,
        //   plant1ControllerBanana.selectedOptionSeverityScorePlant1.value,
        //   plant1ControllerBanana.selectedOptionVarietyPlant1.value,
        //   plant1ControllerBanana.localVarietyOtherPlant1Controller.text,
        //   imagePickerPlant1Controller.selectedImagePlant1Path.value,
        //   plant1ControllerBanana.numberOfWinglessColoniesLeafSheathPlant1.text,
        //   plant1ControllerBanana.numberOfWingedColoniesLeafSheathPlant1.text,
        //   plant1ControllerBanana.numberOfWinglessColoniesNeckPlant1.text,
        //   plant1ControllerBanana.numberOfWingedColoniesNeckPlant1.text,
        //   plant1ControllerBanana.numberOfWinglessColoniesBaseOfPseudostemPlant1.text,
        //   plant1ControllerBanana.numberOfWingedColoniesBaseOfPseudostemPlant1.text,
        //   plant1ControllerBanana.selectedOptionCMVPlant1.value,
        //   plant1ControllerBanana.selectedOptionBSVPlant1.value,
        //   plant1ControllerBanana.selectedOptionBXWPlant1.value,
        //   plant1ControllerBanana.selectedOptionSigatokaPlant1.value,
        //   plant1ControllerBanana.selectedOptionFusariumWiltPlant1.value,
        //   plant1ControllerBanana.sampleCollectedPlant1Controller.text;
      } else {
        print("⚠️ Aucun survey trouvé avec l'ID $id");
      }
      return survey;
    } catch (e) {
      print("❌ Erreur lors de la récupération du survey avec l'ID $id : $e");
      return null;
    }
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

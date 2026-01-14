import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/modules/surveys_banana_modules/editSurveysBanana/controllers/edit_general_information_banana_controller.dart';
import 'package:wave_center/app/modules/surveys_banana_modules/editSurveysBanana/controllers/edit_plant1_banana_controller.dart';
import 'package:intl/intl.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_farm.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant01.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant02.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant03.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant04.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant05.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant06.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant07.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant08.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant09.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant10.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant11.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant12.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant13.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant14.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant15.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant16.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant17.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant18.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant19.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant20.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant21.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant22.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant23.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant24.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant25.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant26.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant27.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant28.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant29.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant30.dart';
import '../../../../data/databases/db_local_banana.dart';
import '../../../../data/models/banana/survey_banana_model.dart';
import 'edit_plant10_banana_controller.dart';
import 'edit_plant2_banana_controller.dart';
import 'edit_plant3_banana_controller.dart';
import 'edit_plant4_banana_controller.dart';
import 'edit_plant5_banana_controller.dart';
import 'edit_plant6_banana_controller.dart';
import 'edit_plant7_banana_controller.dart';
import 'edit_plant8_banana_controller.dart';
import 'edit_plant9_banana_controller.dart';

class EditGestionSurveysBananaController extends GetxController {
  //TODO: Implement EditSurveysBananaController
  EditGeneralInformationBananaController
      editGeneralInformationBananaController =
      Get.put(EditGeneralInformationBananaController());

  final EditPlant1BananaController editPlant1BananaController =
      Get.put(EditPlant1BananaController());

  final EditPlant2BananaController editPlant2BananaController =
      Get.put(EditPlant2BananaController());

  final EditPlant3BananaController editPlant3BananaController =
      Get.put(EditPlant3BananaController());

  final EditPlant4BananaController editPlant4BananaController =
      Get.put(EditPlant4BananaController());

  final EditPlant5BananaController editPlant5BananaController =
      Get.put(EditPlant5BananaController());

  final EditPlant6BananaController editPlant6BananaController =
      Get.put(EditPlant6BananaController());

  final EditPlant7BananaController editPlant7BananaController =
      Get.put(EditPlant7BananaController());

  final EditPlant8BananaController editPlant8BananaController =
      Get.put(EditPlant8BananaController());

  final EditPlant9BananaController editPlant9BananaController =
      Get.put(EditPlant9BananaController());

  final EditPlant10BananaController editPlant10BananaController =
      Get.put(EditPlant10BananaController());

  final EditImagePickerFarmController editImagePickerFarmController = Get.put(
    EditImagePickerFarmController(),
  );

  final EditImagePickerPlant1Controller editImagePickerPlant1Controller =
      Get.put(
    EditImagePickerPlant1Controller(),
  );

  final EditImagePickerPlant2Controller editImagePickerPlant2Controller =
      Get.put(
    EditImagePickerPlant2Controller(),
  );

  final EditImagePickerPlant3Controller editImagePickerPlant3Controller =
      Get.put(
    EditImagePickerPlant3Controller(),
  );

  final EditImagePickerPlant4Controller editImagePickerPlant4Controller =
      Get.put(
    EditImagePickerPlant4Controller(),
  );

  final EditImagePickerPlant5Controller editImagePickerPlant5Controller =
      Get.put(
    EditImagePickerPlant5Controller(),
  );

  final EditImagePickerPlant6Controller editImagePickerPlant6Controller =
      Get.put(
    EditImagePickerPlant6Controller(),
  );

  final EditImagePickerPlant7Controller editImagePickerPlant7Controller =
      Get.put(
    EditImagePickerPlant7Controller(),
  );

  final EditImagePickerPlant8Controller editImagePickerPlant8Controller =
      Get.put(
    EditImagePickerPlant8Controller(),
  );

  final EditImagePickerPlant9Controller editImagePickerPlant9Controller =
      Get.put(
    EditImagePickerPlant9Controller(),
  );

  final EditImagePickerPlant10Controller editImagePickerPlant10Controller =
      Get.put(
    EditImagePickerPlant10Controller(),
  );

  final EditImagePickerPlant11Controller editImagePickerPlant11Controller =
      Get.put(
    EditImagePickerPlant11Controller(),
  );

  final EditImagePickerPlant12Controller editImagePickerPlant12Controller =
      Get.put(
    EditImagePickerPlant12Controller(),
  );

  final EditImagePickerPlant13Controller editImagePickerPlant13Controller =
      Get.put(
    EditImagePickerPlant13Controller(),
  );

  final EditImagePickerPlant14Controller editImagePickerPlant14Controller =
      Get.put(
    EditImagePickerPlant14Controller(),
  );

  final EditImagePickerPlant15Controller editImagePickerPlant15Controller =
      Get.put(
    EditImagePickerPlant15Controller(),
  );

  final EditImagePickerPlant16Controller editImagePickerPlant16Controller =
      Get.put(
    EditImagePickerPlant16Controller(),
  );

  final EditImagePickerPlant17Controller editImagePickerPlant17Controller =
      Get.put(
    EditImagePickerPlant17Controller(),
  );

  final EditImagePickerPlant18Controller editImagePickerPlant18Controller =
      Get.put(
    EditImagePickerPlant18Controller(),
  );

  final EditImagePickerPlant19Controller editImagePickerPlant19Controller =
      Get.put(
    EditImagePickerPlant19Controller(),
  );

  final EditImagePickerPlant20Controller editImagePickerPlant20Controller =
      Get.put(
    EditImagePickerPlant20Controller(),
  );

  final EditImagePickerPlant21Controller editImagePickerPlant21Controller =
      Get.put(
    EditImagePickerPlant21Controller(),
  );

  final EditImagePickerPlant22Controller editImagePickerPlant22Controller =
      Get.put(
    EditImagePickerPlant22Controller(),
  );

  final EditImagePickerPlant23Controller editImagePickerPlant23Controller =
      Get.put(
    EditImagePickerPlant23Controller(),
  );

  final EditImagePickerPlant24Controller editImagePickerPlant24Controller =
      Get.put(
    EditImagePickerPlant24Controller(),
  );

  final EditImagePickerPlant25Controller editImagePickerPlant25Controller =
      Get.put(
    EditImagePickerPlant25Controller(),
  );

  final EditImagePickerPlant26Controller editImagePickerPlant26Controller =
      Get.put(
    EditImagePickerPlant26Controller(),
  );

  final EditImagePickerPlant27Controller editImagePickerPlant27Controller =
      Get.put(
    EditImagePickerPlant27Controller(),
  );

  final EditImagePickerPlant28Controller editImagePickerPlant28Controller =
      Get.put(
    EditImagePickerPlant28Controller(),
  );

  final EditImagePickerPlant29Controller editImagePickerPlant29Controller =
      Get.put(
    EditImagePickerPlant29Controller(),
  );

  final EditImagePickerPlant30Controller editImagePickerPlant30Controller =
      Get.put(
    EditImagePickerPlant30Controller(),
  );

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
      SurveyBananaModel? surveyBanana = await dbLocal.getSurveyById(id);
      if (surveyBanana != null) {
        print("✅ Survey récupéré avec succès : ID ${surveyBanana.id}");
        var editSurveyBanana = surveyBanana;
        //  editGeneralInformationBananaController.userIdController.text =editSurveyBana.userId.toString();
        editGeneralInformationBananaController.tmController.text =
            editSurveyBanana.tmController;
        editGeneralInformationBananaController.lfssController.text =
            editSurveyBanana.lfssController;
        editGeneralInformationBananaController.lfsfController.text =
            editSurveyBanana.lfsfController;
        editGeneralInformationBananaController.dciController.text =
            editSurveyBanana.dciController;
        editGeneralInformationBananaController.fnController.text =
            editSurveyBanana.fnController;

        editGeneralInformationBananaController.selectedDatePage1.value =
            DateFormat('dd/MM/yyyy').parse(editSurveyBanana.formattedDatePage1);
        editGeneralInformationBananaController.selectedTimePage1.value =
            TimeOfDay.fromDateTime(
                DateFormat('HH:mm').parse(editSurveyBanana.formattedTime));

        editGeneralInformationBananaController.spaGPSAutoController.value =
            editSurveyBanana.spaGPSAutoController;

        editGeneralInformationBananaController.latGPSAutoController.value =
            editSurveyBanana.latGPSAutoController;

        editGeneralInformationBananaController.longGPSAutoController.value =
            editSurveyBanana.longGPSAutoController;

        editGeneralInformationBananaController.altGPSAutoController.value =
            editSurveyBanana.altGPSAutoController;

        editGeneralInformationBananaController.accGPSAutoController.value =
            editSurveyBanana.accGPSAutoController;

        editGeneralInformationBananaController.selectedOptionNorthSouth.value =
            editSurveyBanana.selectedOptionNorthSouth;
        editGeneralInformationBananaController.dlaController.text =
            editSurveyBanana.dlaController ?? "";

        editGeneralInformationBananaController.selectedOptionEastWest.value =
            editSurveyBanana.selectedOptionEastWest;
        editGeneralInformationBananaController.dloController.text =
            editSurveyBanana.dloController ?? "";

        editGeneralInformationBananaController.selectedInstitution.value =
            editSurveyBanana.selectedInstitution;

        editGeneralInformationBananaController.selectedCountry.value =
            editSurveyBanana.selectedCountry;
        editGeneralInformationBananaController.selectedRegion.value =
            editSurveyBanana.selectedRegion;

        editGeneralInformationBananaController.selectedDistrict.value =
            editSurveyBanana.selectedDistrict;

        editGeneralInformationBananaController.locationVillageController.text =
            editSurveyBanana.locationVillageController;
        editGeneralInformationBananaController.agroZone.value =
            editSurveyBanana.agroZone;

        editGeneralInformationBananaController.falGPSController.text =
            editSurveyBanana.falGPSController;

        editGeneralInformationBananaController.dtslfsController.text =
            editSurveyBanana.dtslfsController;

        editGeneralInformationBananaController.ncfpslfsController.text =
            editSurveyBanana.ncfpslfsController;
        editGeneralInformationBananaController.interWithinFieldController.text =
            editSurveyBanana.interWithinFieldController;
        editGeneralInformationBananaController.cropAroundFieldController.text =
            editSurveyBanana.cropAroundFieldController;
        editGeneralInformationBananaController.managedUnmanaged.value =
            editSurveyBanana.managedUnmanaged;
        editGeneralInformationBananaController.weediness.value =
            editSurveyBanana.weediness;
        editGeneralInformationBananaController.productionType.value =
            editSurveyBanana.productionType;

        editGeneralInformationBananaController.cropAgeController.text =
            editSurveyBanana.cropAgeController;
        editGeneralInformationBananaController.afsController.text =
            editSurveyBanana.afsController;

        editGeneralInformationBananaController.selectedFieldAreaUnit.value =
            editSurveyBanana.selectedFieldAreaUnit;
        editGeneralInformationBananaController.otherProductionTypeController
            .text = editSurveyBanana.otherProductionTypeController;

        editImagePickerFarmController.editSelectedImageFarmPath.value =
            editSurveyBanana.imageFarmPath;
        editImagePickerFarmController.editSelectedImageFarmSize.value =
            editSurveyBanana.imageFarmSize;

        //Plant 01
        editPlant1BananaController.totalSuckerNumberPlant1Controller.text =
            editSurveyBanana.totalSuckerNumberPlant1Controller.toString();
        editPlant1BananaController.surveyedSuckerPlant1Controller.text =
            editSurveyBanana.surveyedSuckerPlant1Controller.toString();
        editPlant1BananaController.selectedOptionDiseaseStatePlant1.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant1;
        editPlant1BananaController.no_symptomsPlant1.value =
            editSurveyBanana.no_symptomsPlant1.toLowerCase() == 'true';
        editPlant1BananaController.bunchingPlant1.value =
            editSurveyBanana.bunchingPlant1.toLowerCase() == 'true';
        editPlant1BananaController.dotDashSymptomsOnLeavesPlant1.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant1.toLowerCase() ==
                'true';
        editPlant1BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked
                    .toLowerCase() ==
                'true';
        editPlant1BananaController.selectedOptionSeverityScorePlant1.value =
            editSurveyBanana.selectedOptionSeverityScorePlant1;
        editPlant1BananaController.selectedOptionVarietyPlant1.value =
            editSurveyBanana.selectedOptionVarietyPlant1;
        editPlant1BananaController.localVarietyOtherPlant1Controller.text =
            editSurveyBanana.localVarietyOtherPlant1Controller;

        editPlant1BananaController
                .numberOfWinglessColoniesLeafSheathPlant1.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant1
                .toString();
        editPlant1BananaController.numberOfWingedColoniesLeafSheathPlant1.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant1.toString();
        editPlant1BananaController.numberOfWinglessColoniesNeckPlant1.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant1.toString();
        editPlant1BananaController.numberOfWingedColoniesNeckPlant1.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant1.toString();
        editPlant1BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant1.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant1
                .toString();
        editPlant1BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant1.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant1
                .toString();
        editPlant1BananaController.selectedOptionCMVPlant1.value =
            editSurveyBanana.selectedOptionCMVPlant1;
        editPlant1BananaController.selectedOptionBSVPlant1.value =
            editSurveyBanana.selectedOptionBSVPlant1;
        editPlant1BananaController.selectedOptionBXWPlant1.value =
            editSurveyBanana.selectedOptionBXWPlant1;
        editPlant1BananaController.selectedOptionSigatokaPlant1.value =
            editSurveyBanana.selectedOptionSigatokaPlant1;
        editPlant1BananaController.selectedOptionFusariumWiltPlant1.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant1;
        editPlant1BananaController.sampleCollectedPlant1Controller.text =
            editSurveyBanana.sampleCollectedPlant1Controller;

        editImagePickerPlant1Controller.editSelectedImagePlant1Path.value =
            editSurveyBanana.selectedImagePlant1Path;
        editImagePickerPlant1Controller.editSelectedImagePlant1Size.value =
            editSurveyBanana.selectedImagePlant1Size;

        //Plant 02
        editPlant2BananaController.totalSuckerNumberPlant2Controller.text =
            editSurveyBanana.totalSuckerNumberPlant2Controller.toString();
        editPlant2BananaController.surveyedSuckerPlant2Controller.text =
            editSurveyBanana.surveyedSuckerPlant2Controller.toString();
        editPlant2BananaController.selectedOptionDiseaseStatePlant2.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant2;
        editPlant2BananaController.no_symptomsPlant2.value =
            editSurveyBanana.no_symptomsPlant2.toLowerCase() == 'true';
        editPlant2BananaController.bunchingPlant2.value =
            editSurveyBanana.bunchingPlant2.toLowerCase() == 'true';
        editPlant2BananaController.dotDashSymptomsOnLeavesPlant2.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant2.toLowerCase() ==
                'true';
        editPlant2BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked
                    .toLowerCase() ==
                'true';
        editPlant2BananaController.selectedOptionSeverityScorePlant2.value =
            editSurveyBanana.selectedOptionSeverityScorePlant2;
        editPlant2BananaController.selectedOptionVarietyPlant2.value =
            editSurveyBanana.selectedOptionVarietyPlant2;
        editPlant2BananaController.localVarietyOtherPlant2Controller.text =
            editSurveyBanana.localVarietyOtherPlant2Controller;

        editPlant2BananaController
                .numberOfWinglessColoniesLeafSheathPlant2.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant2
                .toString();
        editPlant2BananaController.numberOfWingedColoniesLeafSheathPlant2.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant2.toString();
        editPlant2BananaController.numberOfWinglessColoniesNeckPlant2.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant2.toString();
        editPlant2BananaController.numberOfWingedColoniesNeckPlant2.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant2.toString();
        editPlant2BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant2.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant2
                .toString();
        editPlant2BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant2.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant2
                .toString();
        editPlant2BananaController.selectedOptionCMVPlant2.value =
            editSurveyBanana.selectedOptionCMVPlant2;
        editPlant2BananaController.selectedOptionBSVPlant2.value =
            editSurveyBanana.selectedOptionBSVPlant2;
        editPlant2BananaController.selectedOptionBXWPlant2.value =
            editSurveyBanana.selectedOptionBXWPlant2;
        editPlant2BananaController.selectedOptionSigatokaPlant2.value =
            editSurveyBanana.selectedOptionSigatokaPlant2;
        editPlant2BananaController.selectedOptionFusariumWiltPlant2.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant2;
        editPlant2BananaController.sampleCollectedPlant2Controller.text =
            editSurveyBanana.sampleCollectedPlant2Controller;
        editImagePickerPlant2Controller.editSelectedImagePlant2Path.value =
            editSurveyBanana.selectedImagePlant2Path;
        editImagePickerPlant2Controller.editSelectedImagePlant2Size.value =
            editSurveyBanana.selectedImagePlant2Size;
        //Plant 03
        editPlant3BananaController.totalSuckerNumberPlant3Controller.text =
            editSurveyBanana.totalSuckerNumberPlant3Controller.toString();
        editPlant3BananaController.surveyedSuckerPlant3Controller.text =
            editSurveyBanana.surveyedSuckerPlant3Controller.toString();
        editPlant3BananaController.selectedOptionDiseaseStatePlant3.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant3;
        editPlant3BananaController.no_symptomsPlant3.value =
            editSurveyBanana.no_symptomsPlant3.toLowerCase() == 'true';
        editPlant3BananaController.bunchingPlant3.value =
            editSurveyBanana.bunchingPlant3.toLowerCase() == 'true';
        editPlant3BananaController.dotDashSymptomsOnLeavesPlant3.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant3.toLowerCase() ==
                'true';
        editPlant3BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked
                    .toLowerCase() ==
                'true';
        editPlant3BananaController.selectedOptionSeverityScorePlant3.value =
            editSurveyBanana.selectedOptionSeverityScorePlant3;
        editPlant3BananaController.selectedOptionVarietyPlant3.value =
            editSurveyBanana.selectedOptionVarietyPlant3;
        editPlant3BananaController.localVarietyOtherPlant3Controller.text =
            editSurveyBanana.localVarietyOtherPlant3Controller;

        editPlant3BananaController
                .numberOfWinglessColoniesLeafSheathPlant3.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant3
                .toString();
        editPlant3BananaController.numberOfWingedColoniesLeafSheathPlant3.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant3.toString();
        editPlant3BananaController.numberOfWinglessColoniesNeckPlant3.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant3.toString();
        editPlant3BananaController.numberOfWingedColoniesNeckPlant3.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant3.toString();
        editPlant3BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant3.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant3
                .toString();
        editPlant3BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant3.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant3
                .toString();
        editPlant3BananaController.selectedOptionCMVPlant3.value =
            editSurveyBanana.selectedOptionCMVPlant3;
        editPlant3BananaController.selectedOptionBSVPlant3.value =
            editSurveyBanana.selectedOptionBSVPlant3;
        editPlant3BananaController.selectedOptionBXWPlant3.value =
            editSurveyBanana.selectedOptionBXWPlant3;
        editPlant3BananaController.selectedOptionSigatokaPlant3.value =
            editSurveyBanana.selectedOptionSigatokaPlant3;
        editPlant3BananaController.selectedOptionFusariumWiltPlant3.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant3;
        editPlant3BananaController.sampleCollectedPlant3Controller.text =
            editSurveyBanana.sampleCollectedPlant3Controller;
        editImagePickerPlant3Controller.editSelectedImagePlant3Path.value =
            editSurveyBanana.selectedImagePlant3Path;
        editImagePickerPlant3Controller.editSelectedImagePlant3Size.value =
            editSurveyBanana.selectedImagePlant3Size;
        //Plant 04
        editPlant4BananaController.totalSuckerNumberPlant4Controller.text =
            editSurveyBanana.totalSuckerNumberPlant4Controller.toString();
        editPlant4BananaController.surveyedSuckerPlant4Controller.text =
            editSurveyBanana.surveyedSuckerPlant4Controller.toString();
        editPlant4BananaController.selectedOptionDiseaseStatePlant4.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant4;
        editPlant4BananaController.no_symptomsPlant4.value =
            editSurveyBanana.no_symptomsPlant4.toLowerCase() == 'true';
        editPlant4BananaController.bunchingPlant4.value =
            editSurveyBanana.bunchingPlant4.toLowerCase() == 'true';
        editPlant4BananaController.dotDashSymptomsOnLeavesPlant4.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant4.toLowerCase() ==
                'true';
        editPlant4BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked
                    .toLowerCase() ==
                'true';
        editPlant4BananaController.selectedOptionSeverityScorePlant4.value =
            editSurveyBanana.selectedOptionSeverityScorePlant4;
        editPlant4BananaController.selectedOptionVarietyPlant4.value =
            editSurveyBanana.selectedOptionVarietyPlant4;
        editPlant4BananaController.localVarietyOtherPlant4Controller.text =
            editSurveyBanana.localVarietyOtherPlant4Controller;

        editPlant4BananaController
                .numberOfWinglessColoniesLeafSheathPlant4.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant4
                .toString();
        editPlant4BananaController.numberOfWingedColoniesLeafSheathPlant4.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant4.toString();
        editPlant4BananaController.numberOfWinglessColoniesNeckPlant4.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant4.toString();
        editPlant4BananaController.numberOfWingedColoniesNeckPlant4.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant4.toString();
        editPlant4BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant4.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant4
                .toString();
        editPlant4BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant4.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant4
                .toString();
        editPlant4BananaController.selectedOptionCMVPlant4.value =
            editSurveyBanana.selectedOptionCMVPlant4;
        editPlant4BananaController.selectedOptionBSVPlant4.value =
            editSurveyBanana.selectedOptionBSVPlant4;
        editPlant4BananaController.selectedOptionBXWPlant4.value =
            editSurveyBanana.selectedOptionBXWPlant4;
        editPlant4BananaController.selectedOptionSigatokaPlant4.value =
            editSurveyBanana.selectedOptionSigatokaPlant4;
        editPlant4BananaController.selectedOptionFusariumWiltPlant4.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant4;
        editPlant4BananaController.sampleCollectedPlant4Controller.text =
            editSurveyBanana.sampleCollectedPlant4Controller;
        editImagePickerPlant4Controller.editSelectedImagePlant4Path.value =
            editSurveyBanana.selectedImagePlant4Path;
        editImagePickerPlant4Controller.editSelectedImagePlant4Size.value =
            editSurveyBanana.selectedImagePlant4Size;
        //Plant 05
        editPlant5BananaController.totalSuckerNumberPlant5Controller.text =
            editSurveyBanana.totalSuckerNumberPlant5Controller.toString();
        editPlant5BananaController.surveyedSuckerPlant5Controller.text =
            editSurveyBanana.surveyedSuckerPlant5Controller.toString();
        editPlant5BananaController.selectedOptionDiseaseStatePlant5.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant5;
        editPlant5BananaController.no_symptomsPlant5.value =
            editSurveyBanana.no_symptomsPlant5.toLowerCase() == 'true';
        editPlant5BananaController.bunchingPlant5.value =
            editSurveyBanana.bunchingPlant5.toLowerCase() == 'true';
        editPlant5BananaController.dotDashSymptomsOnLeavesPlant5.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant5.toLowerCase() ==
                'true';
        editPlant5BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked
                    .toLowerCase() ==
                'true';
        editPlant5BananaController.selectedOptionSeverityScorePlant5.value =
            editSurveyBanana.selectedOptionSeverityScorePlant5;
        editPlant5BananaController.selectedOptionVarietyPlant5.value =
            editSurveyBanana.selectedOptionVarietyPlant5;
        editPlant5BananaController.localVarietyOtherPlant5Controller.text =
            editSurveyBanana.localVarietyOtherPlant5Controller;

        editPlant5BananaController
                .numberOfWinglessColoniesLeafSheathPlant5.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant5
                .toString();
        editPlant5BananaController.numberOfWingedColoniesLeafSheathPlant5.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant5.toString();
        editPlant5BananaController.numberOfWinglessColoniesNeckPlant5.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant5.toString();
        editPlant5BananaController.numberOfWingedColoniesNeckPlant5.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant5.toString();
        editPlant5BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant5.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant5
                .toString();
        editPlant5BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant5.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant5
                .toString();
        editPlant5BananaController.selectedOptionCMVPlant5.value =
            editSurveyBanana.selectedOptionCMVPlant5;
        editPlant5BananaController.selectedOptionBSVPlant5.value =
            editSurveyBanana.selectedOptionBSVPlant5;
        editPlant5BananaController.selectedOptionBXWPlant5.value =
            editSurveyBanana.selectedOptionBXWPlant5;
        editPlant5BananaController.selectedOptionSigatokaPlant5.value =
            editSurveyBanana.selectedOptionSigatokaPlant5;
        editPlant5BananaController.selectedOptionFusariumWiltPlant5.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant5;
        editPlant5BananaController.sampleCollectedPlant5Controller.text =
            editSurveyBanana.sampleCollectedPlant5Controller;
        editImagePickerPlant5Controller.editSelectedImagePlant5Path.value =
            editSurveyBanana.selectedImagePlant5Path;
        editImagePickerPlant5Controller.editSelectedImagePlant5Size.value =
            editSurveyBanana.selectedImagePlant5Size;
        //Plant 06
        editPlant6BananaController.totalSuckerNumberPlant6Controller.text =
            editSurveyBanana.totalSuckerNumberPlant6Controller.toString();
        editPlant6BananaController.surveyedSuckerPlant6Controller.text =
            editSurveyBanana.surveyedSuckerPlant6Controller.toString();
        editPlant6BananaController.selectedOptionDiseaseStatePlant6.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant6;
        editPlant6BananaController.no_symptomsPlant6.value =
            editSurveyBanana.no_symptomsPlant6.toLowerCase() == 'true';
        editPlant6BananaController.bunchingPlant6.value =
            editSurveyBanana.bunchingPlant6.toLowerCase() == 'true';
        editPlant6BananaController.dotDashSymptomsOnLeavesPlant6.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant6.toLowerCase() ==
                'true';
        editPlant6BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked
                    .toLowerCase() ==
                'true';
        editPlant6BananaController.selectedOptionSeverityScorePlant6.value =
            editSurveyBanana.selectedOptionSeverityScorePlant6;
        editPlant6BananaController.selectedOptionVarietyPlant6.value =
            editSurveyBanana.selectedOptionVarietyPlant6;
        editPlant6BananaController.localVarietyOtherPlant6Controller.text =
            editSurveyBanana.localVarietyOtherPlant6Controller;

        editPlant6BananaController
                .numberOfWinglessColoniesLeafSheathPlant6.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant6
                .toString();
        editPlant6BananaController.numberOfWingedColoniesLeafSheathPlant6.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant6.toString();
        editPlant6BananaController.numberOfWinglessColoniesNeckPlant6.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant6.toString();
        editPlant6BananaController.numberOfWingedColoniesNeckPlant6.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant6.toString();
        editPlant6BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant6.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant6
                .toString();
        editPlant6BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant6.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant6
                .toString();
        editPlant6BananaController.selectedOptionCMVPlant6.value =
            editSurveyBanana.selectedOptionCMVPlant6;
        editPlant6BananaController.selectedOptionBSVPlant6.value =
            editSurveyBanana.selectedOptionBSVPlant6;
        editPlant6BananaController.selectedOptionBXWPlant6.value =
            editSurveyBanana.selectedOptionBXWPlant6;
        editPlant6BananaController.selectedOptionSigatokaPlant6.value =
            editSurveyBanana.selectedOptionSigatokaPlant6;
        editPlant6BananaController.selectedOptionFusariumWiltPlant6.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant6;
        editPlant6BananaController.sampleCollectedPlant6Controller.text =
            editSurveyBanana.sampleCollectedPlant6Controller;
        editImagePickerPlant6Controller.editSelectedImagePlant6Path.value =
            editSurveyBanana.selectedImagePlant6Path;
        editImagePickerPlant6Controller.editSelectedImagePlant6Size.value =
            editSurveyBanana.selectedImagePlant6Size;
        //Plant 07
        editPlant7BananaController.totalSuckerNumberPlant7Controller.text =
            editSurveyBanana.totalSuckerNumberPlant7Controller.toString();
        editPlant7BananaController.surveyedSuckerPlant7Controller.text =
            editSurveyBanana.surveyedSuckerPlant7Controller.toString();
        editPlant7BananaController.selectedOptionDiseaseStatePlant7.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant7;
        editPlant7BananaController.no_symptomsPlant7.value =
            editSurveyBanana.no_symptomsPlant7.toLowerCase() == 'true';
        editPlant7BananaController.bunchingPlant7.value =
            editSurveyBanana.bunchingPlant7.toLowerCase() == 'true';
        editPlant7BananaController.dotDashSymptomsOnLeavesPlant7.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant7.toLowerCase() ==
                'true';
        editPlant7BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked
                    .toLowerCase() ==
                'true';
        editPlant7BananaController.selectedOptionSeverityScorePlant7.value =
            editSurveyBanana.selectedOptionSeverityScorePlant7;
        editPlant7BananaController.selectedOptionVarietyPlant7.value =
            editSurveyBanana.selectedOptionVarietyPlant7;
        editPlant7BananaController.localVarietyOtherPlant7Controller.text =
            editSurveyBanana.localVarietyOtherPlant7Controller;

        editPlant7BananaController
                .numberOfWinglessColoniesLeafSheathPlant7.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant7
                .toString();
        editPlant7BananaController.numberOfWingedColoniesLeafSheathPlant7.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant7.toString();
        editPlant7BananaController.numberOfWinglessColoniesNeckPlant7.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant7.toString();
        editPlant7BananaController.numberOfWingedColoniesNeckPlant7.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant7.toString();
        editPlant7BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant7.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant7
                .toString();
        editPlant7BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant7.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant7
                .toString();
        editPlant7BananaController.selectedOptionCMVPlant7.value =
            editSurveyBanana.selectedOptionCMVPlant7;
        editPlant7BananaController.selectedOptionBSVPlant7.value =
            editSurveyBanana.selectedOptionBSVPlant7;
        editPlant7BananaController.selectedOptionBXWPlant7.value =
            editSurveyBanana.selectedOptionBXWPlant7;
        editPlant7BananaController.selectedOptionSigatokaPlant7.value =
            editSurveyBanana.selectedOptionSigatokaPlant7;
        editPlant7BananaController.selectedOptionFusariumWiltPlant7.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant7;
        editPlant7BananaController.sampleCollectedPlant7Controller.text =
            editSurveyBanana.sampleCollectedPlant7Controller;
        editImagePickerPlant7Controller.editSelectedImagePlant7Path.value =
            editSurveyBanana.selectedImagePlant7Path;
        editImagePickerPlant7Controller.editSelectedImagePlant7Size.value =
            editSurveyBanana.selectedImagePlant7Size;
        //Plant 08
        editPlant8BananaController.totalSuckerNumberPlant8Controller.text =
            editSurveyBanana.totalSuckerNumberPlant8Controller.toString();
        editPlant8BananaController.surveyedSuckerPlant8Controller.text =
            editSurveyBanana.surveyedSuckerPlant8Controller.toString();
        editPlant8BananaController.selectedOptionDiseaseStatePlant8.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant8;
        editPlant8BananaController.no_symptomsPlant8.value =
            editSurveyBanana.no_symptomsPlant8.toLowerCase() == 'true';
        editPlant8BananaController.bunchingPlant8.value =
            editSurveyBanana.bunchingPlant8.toLowerCase() == 'true';
        editPlant8BananaController.dotDashSymptomsOnLeavesPlant8.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant8.toLowerCase() ==
                'true';
        editPlant8BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked
                    .toLowerCase() ==
                'true';
        editPlant8BananaController.selectedOptionSeverityScorePlant8.value =
            editSurveyBanana.selectedOptionSeverityScorePlant8;
        editPlant8BananaController.selectedOptionVarietyPlant8.value =
            editSurveyBanana.selectedOptionVarietyPlant8;
        editPlant8BananaController.localVarietyOtherPlant8Controller.text =
            editSurveyBanana.localVarietyOtherPlant8Controller;

        editPlant8BananaController
                .numberOfWinglessColoniesLeafSheathPlant8.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant8
                .toString();
        editPlant8BananaController.numberOfWingedColoniesLeafSheathPlant8.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant8.toString();
        editPlant8BananaController.numberOfWinglessColoniesNeckPlant8.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant8.toString();
        editPlant8BananaController.numberOfWingedColoniesNeckPlant8.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant8.toString();
        editPlant8BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant8.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant8
                .toString();
        editPlant8BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant8.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant8
                .toString();
        editPlant8BananaController.selectedOptionCMVPlant8.value =
            editSurveyBanana.selectedOptionCMVPlant8;
        editPlant8BananaController.selectedOptionBSVPlant8.value =
            editSurveyBanana.selectedOptionBSVPlant8;
        editPlant8BananaController.selectedOptionBXWPlant8.value =
            editSurveyBanana.selectedOptionBXWPlant8;
        editPlant8BananaController.selectedOptionSigatokaPlant8.value =
            editSurveyBanana.selectedOptionSigatokaPlant8;
        editPlant8BananaController.selectedOptionFusariumWiltPlant8.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant8;
        editPlant8BananaController.sampleCollectedPlant8Controller.text =
            editSurveyBanana.sampleCollectedPlant8Controller;
        editImagePickerPlant8Controller.editSelectedImagePlant8Path.value =
            editSurveyBanana.selectedImagePlant8Path;
        editImagePickerPlant8Controller.editSelectedImagePlant8Size.value =
            editSurveyBanana.selectedImagePlant8Size;
        //Plant 09
        editPlant9BananaController.totalSuckerNumberPlant9Controller.text =
            editSurveyBanana.totalSuckerNumberPlant9Controller.toString();
        editPlant9BananaController.surveyedSuckerPlant9Controller.text =
            editSurveyBanana.surveyedSuckerPlant9Controller.toString();
        editPlant9BananaController.selectedOptionDiseaseStatePlant9.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant9;
        editPlant9BananaController.no_symptomsPlant9.value =
            editSurveyBanana.no_symptomsPlant9.toLowerCase() == 'true';
        editPlant9BananaController.bunchingPlant9.value =
            editSurveyBanana.bunchingPlant9.toLowerCase() == 'true';
        editPlant9BananaController.dotDashSymptomsOnLeavesPlant9.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant9.toLowerCase() ==
                'true';
        editPlant9BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked
                    .toLowerCase() ==
                'true';
        editPlant9BananaController.selectedOptionSeverityScorePlant9.value =
            editSurveyBanana.selectedOptionSeverityScorePlant9;
        editPlant9BananaController.selectedOptionVarietyPlant9.value =
            editSurveyBanana.selectedOptionVarietyPlant9;
        editPlant9BananaController.localVarietyOtherPlant9Controller.text =
            editSurveyBanana.localVarietyOtherPlant9Controller;

        editPlant9BananaController
                .numberOfWinglessColoniesLeafSheathPlant9.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant9
                .toString();
        editPlant9BananaController.numberOfWingedColoniesLeafSheathPlant9.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant9.toString();
        editPlant9BananaController.numberOfWinglessColoniesNeckPlant9.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant9.toString();
        editPlant9BananaController.numberOfWingedColoniesNeckPlant9.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant9.toString();
        editPlant9BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant9.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant9
                .toString();
        editPlant9BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant9.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant9
                .toString();
        editPlant9BananaController.selectedOptionCMVPlant9.value =
            editSurveyBanana.selectedOptionCMVPlant9;
        editPlant9BananaController.selectedOptionBSVPlant9.value =
            editSurveyBanana.selectedOptionBSVPlant9;
        editPlant9BananaController.selectedOptionBXWPlant9.value =
            editSurveyBanana.selectedOptionBXWPlant9;
        editPlant9BananaController.selectedOptionSigatokaPlant9.value =
            editSurveyBanana.selectedOptionSigatokaPlant9;
        editPlant9BananaController.selectedOptionFusariumWiltPlant9.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant9;
        editPlant9BananaController.sampleCollectedPlant9Controller.text =
            editSurveyBanana.sampleCollectedPlant9Controller;
        editImagePickerPlant9Controller.editSelectedImagePlant9Path.value =
            editSurveyBanana.selectedImagePlant9Path;
        editImagePickerPlant9Controller.editSelectedImagePlant9Size.value =
            editSurveyBanana.selectedImagePlant9Size;
        //Plant 10
        editPlant10BananaController.totalSuckerNumberPlant10Controller.text =
            editSurveyBanana.totalSuckerNumberPlant10Controller.toString();
        editPlant10BananaController.surveyedSuckerPlant10Controller.text =
            editSurveyBanana.surveyedSuckerPlant10Controller.toString();
        editPlant10BananaController.selectedOptionDiseaseStatePlant10.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant10;
        editPlant10BananaController.no_symptomsPlant10.value =
            editSurveyBanana.no_symptomsPlant10.toLowerCase() == 'true';
        editPlant10BananaController.bunchingPlant10.value =
            editSurveyBanana.bunchingPlant10.toLowerCase() == 'true';
        editPlant10BananaController.dotDashSymptomsOnLeavesPlant10.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant10.toLowerCase() ==
                'true';
        editPlant10BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked
                    .toLowerCase() ==
                'true';
        editPlant10BananaController.selectedOptionSeverityScorePlant10.value =
            editSurveyBanana.selectedOptionSeverityScorePlant10;
        editPlant10BananaController.selectedOptionVarietyPlant10.value =
            editSurveyBanana.selectedOptionVarietyPlant10;
        editPlant10BananaController.localVarietyOtherPlant10Controller.text =
            editSurveyBanana.localVarietyOtherPlant10Controller;

        editPlant10BananaController
                .numberOfWinglessColoniesLeafSheathPlant10.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant10
                .toString();
        editPlant10BananaController
                .numberOfWingedColoniesLeafSheathPlant10.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant10.toString();
        editPlant10BananaController.numberOfWinglessColoniesNeckPlant10.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant10.toString();
        editPlant10BananaController.numberOfWingedColoniesNeckPlant10.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant10.toString();
        editPlant10BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant10.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant10
                .toString();
        editPlant10BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant10.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant10
                .toString();
        editPlant10BananaController.selectedOptionCMVPlant10.value =
            editSurveyBanana.selectedOptionCMVPlant10;
        editPlant10BananaController.selectedOptionBSVPlant10.value =
            editSurveyBanana.selectedOptionBSVPlant10;
        editPlant10BananaController.selectedOptionBXWPlant10.value =
            editSurveyBanana.selectedOptionBXWPlant10;
        editPlant10BananaController.selectedOptionSigatokaPlant10.value =
            editSurveyBanana.selectedOptionSigatokaPlant10;
        editPlant10BananaController.selectedOptionFusariumWiltPlant10.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant10;
        editPlant10BananaController.sampleCollectedPlant10Controller.text =
            editSurveyBanana.sampleCollectedPlant10Controller;
        editImagePickerPlant10Controller.editSelectedImagePlant10Path.value =
            editSurveyBanana.selectedImagePlant10Path;
        editImagePickerPlant10Controller.editSelectedImagePlant10Size.value =
            editSurveyBanana.selectedImagePlant10Size;
      } else {
        print("⚠️ Aucun survey trouvé avec l'ID $id");
      }
      return surveyBanana;
    } catch (e) {
      print("❌ Erreur lors de la récupération du survey avec l'ID $id : $e");
      return null;
    }
  }

  void editSubmitForm() async {
    //   // Simulate a network request or form submission delay
    //   await Future.delayed(Duration(seconds: 2));
    //   SurveyBananaModel newSurveyBanana = SurveyBananaModel(
    //       // InfoGeneral
    //       user_id:
    //           int.tryParse(editGeneralInformationBananaController.userIdController.text),
    //       crop_id: 2,
    //       disease_id: 2,
    //       isSynced: false,
    //       tmController: editGeneralInformationBananaController.tmController.text,
    //       lfssController: editGeneralInformationBananaController.lfssController.text,
    //       lfsfController: editGeneralInformationBananaController.lfsfController.text,
    //       dciController: editGeneralInformationBananaController.dciController.text,
    //       fnController: editGeneralInformationBananaController.fnController.text,
    //       formattedDatePage1:
    //           editGeneralInformationBananaController.formattedDatePage1,
    //       formattedTime: editGeneralInformationBananaController.formattedTime,
    //       spaGPSAutoController:
    //           editGeneralInformationBananaController.spaGPSAutoController.value,
    //       latGPSAutoController:
    //           editGeneralInformationBananaController.latGPSAutoController.value,
    //       longGPSAutoController:
    //           editGeneralInformationBananaController.longGPSAutoController.value,
    //       altGPSAutoController:
    //           editGeneralInformationBananaController.altGPSAutoController.value,
    //       accGPSAutoController:
    //           editGeneralInformationBananaController.accGPSAutoController.value,
    //       selectedOptionNorthSouth:
    //           editGeneralInformationBananaController.selectedOptionNorthSouth.value,
    //       dlaController: editGeneralInformationBananaController.dlaController.text,
    //       selectedOptionEastWest:
    //           editGeneralInformationBananaController.selectedOptionEastWest.value,
    //       dloController: editGeneralInformationBananaController.dloController.text,
    //       selectedInstitution:
    //           editGeneralInformationBananaController.selectedInstitution.value,
    //       selectedCountry:
    //           editGeneralInformationBananaController.selectedCountry.value,
    //       selectedRegion: editGeneralInformationBananaController.selectedRegion.value,
    //       selectedDistrict:
    //           editGeneralInformationBananaController.selectedDistrict.value,
    //       locationVillageController:
    //           editGeneralInformationBananaController.locationVillageController.text,
    //       agroZone: editGeneralInformationBananaController.agroZone.value,
    //       falGPSController:
    //           editGeneralInformationBananaController.falGPSController.text,
    //       dtslfsController:
    //           editGeneralInformationBananaController.dtslfsController.text,
    //       ncfpslfsController:
    //           editGeneralInformationBananaController.ncfpslfsController.text,
    //       cropAgeController:
    //           editGeneralInformationBananaController.cropAgeController.text,
    //       interWithinFieldController:
    //           editGeneralInformationBananaController.interWithinFieldController.text,
    //       cropAroundFieldController:
    //           editGeneralInformationBananaController.cropAroundFieldController.text,
    //       managedUnmanaged:
    //           editGeneralInformationBananaController.managedUnmanaged.value,
    //       weediness: editGeneralInformationBananaController.weediness.value,
    //       productionType: editGeneralInformationBananaController.productionType.value,
    //       otherProductionTypeController: editGeneralInformationBananaController.otherProductionTypeController.text,
    //       afsController: editGeneralInformationBananaController.afsController.text,
    //       selectedFieldAreaUnit: editGeneralInformationBananaController.selectedFieldAreaUnit.value,
    //       imageFarmPath: imagePickerFarmController.selectedImageFarmPath.value,
    //       //Plant 01
    //       totalSuckerNumberPlant1Controller: int.tryParse(editPlant1BananaController.totalSuckerNumberPlant1Controller.text),
    //       surveyedSuckerPlant1Controller: int.tryParse(editPlant1BananaController.surveyedSuckerPlant1Controller.text),
    //       selectedOptionDiseaseStatePlant1: editPlant1BananaController.selectedOptionDiseaseStatePlant1.value,
    //       no_symptomsPlant1: (editPlant1BananaController.no_symptomsPlant1.value).toString(),
    //       bunchingPlant1: (editPlant1BananaController.bunchingPlant1.value).toString(),
    //       dotDashSymptomsOnLeavesPlant1: (editPlant1BananaController.dotDashSymptomsOnLeavesPlant1.value).toString(),
    //       dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked: (editPlant1BananaController.dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value).toString(),
    //       selectedOptionSeverityScorePlant1: editPlant1BananaController.selectedOptionSeverityScorePlant1.value,
    //       selectedOptionVarietyPlant1: editPlant1BananaController.selectedOptionVarietyPlant1.value,
    //       localVarietyOtherPlant1Controller: editPlant1BananaController.localVarietyOtherPlant1Controller.text,
    //       selectedImagePlant1Path: imagePickerPlant1Controller.selectedImagePlant1Path.value,
    //       numberOfWinglessColoniesLeafSheathPlant1: int.tryParse(editPlant1BananaController.numberOfWinglessColoniesLeafSheathPlant1.text),
    //       numberOfWingedColoniesLeafSheathPlant1: int.tryParse(editPlant1BananaController.numberOfWingedColoniesLeafSheathPlant1.text),
    //       numberOfWinglessColoniesNeckPlant1: int.tryParse(editPlant1BananaController.numberOfWinglessColoniesNeckPlant1.text),
    //       numberOfWingedColoniesNeckPlant1: int.tryParse(editPlant1BananaController.numberOfWingedColoniesNeckPlant1.text),
    //       numberOfWinglessColoniesBaseOfPseudostemPlant1: int.tryParse(editPlant1BananaController.numberOfWinglessColoniesBaseOfPseudostemPlant1.text),
    //       numberOfWingedColoniesBaseOfPseudostemPlant1: int.tryParse(editPlant1BananaController.numberOfWingedColoniesBaseOfPseudostemPlant1.text),
    //       selectedOptionCMVPlant1: editPlant1BananaController.selectedOptionCMVPlant1.value,
    //       selectedOptionBSVPlant1: editPlant1BananaController.selectedOptionBSVPlant1.value,
    //       selectedOptionBXWPlant1: editPlant1BananaController.selectedOptionBXWPlant1.value,
    //       selectedOptionSigatokaPlant1: editPlant1BananaController.selectedOptionSigatokaPlant1.value,
    //       selectedOptionFusariumWiltPlant1: editPlant1BananaController.selectedOptionFusariumWiltPlant1.value,
    //       sampleCollectedPlant1Controller: editPlant1BananaController.sampleCollectedPlant1Controller.text);
    //   print('****************************************');
    //   print('pendant la creation de l\'objet');

    //   print('***** productionType: ' +
    //       editGeneralInformationBananaController.productionType.value);
    //   print('***** otherProductionTypeController: ' +
    //       editGeneralInformationBananaController.otherProductionTypeController.text);
    //   print('****************************************');
    //   // Ajouter à la base de données via le SurveyController
    //   addSurvey(newSurveyBanana).then((_) {
    //     Get.snackbar(
    //       'Succès',
    //       'Formulaire soumis avec succès !',
    //       snackPosition:
    //           SnackPosition.BOTTOM, // Optionnel : Afficher la notification en bas
    //       backgroundColor: Colors.green.withOpacity(0.8),
    //       colorText: Colors.white,
    //     );

    //     // Réinitialiser les champs après soumission
    //     // clearAllFields();
    //     print('****************************************');
    //     print('Formulaire soumis avec succès !');
    //     print('****************************************');

    //     print("Redirection vers HOME...");
    //     // Get.toNamed(Routes.HOME);
    //     Get.delete<SurveyControllerBanana>();
    //     Get.offAllNamed(Routes.HOME);
    //   }).catchError((error) {
    //     Get.snackbar(
    //       'Erreur',
    //       'Impossible de soumettre le formulaire : $error',
    //       snackPosition: SnackPosition.BOTTOM,
    //       backgroundColor: Colors.red.withOpacity(0.8),
    //       colorText: Colors.white,
    //     );

    //     print('Erreur lors de l\'envoi du formulaire : $error');
    //   });
  }

  void clearAllFields() {
    // Placez ici tout le code ci-dessus
    // Clear tous les champs liés à editGeneralInformationBananaController
    editGeneralInformationBananaController.lfssController.clear();
    editGeneralInformationBananaController.lfsfController.clear();
    editGeneralInformationBananaController.dciController.clear();
    editGeneralInformationBananaController.fnController.clear();
    editGeneralInformationBananaController.spaGPSAutoController.value = '';
    editGeneralInformationBananaController.latGPSAutoController.value = '';
    editGeneralInformationBananaController.longGPSAutoController.value = '';
    editGeneralInformationBananaController.altGPSAutoController.value = '';
    editGeneralInformationBananaController.accGPSAutoController.value = '';
    editGeneralInformationBananaController.selectedOptionNorthSouth.value =
        null;
    editGeneralInformationBananaController.dlaController.clear();
    editGeneralInformationBananaController.selectedOptionEastWest.value = null;
    editGeneralInformationBananaController.dloController.clear();
    editGeneralInformationBananaController.selectedInstitution.value = '';
    editGeneralInformationBananaController.selectedCountry.value = '';
    editGeneralInformationBananaController.selectedRegion.value = '';
    editGeneralInformationBananaController.selectedDistrict.value = '';
    editGeneralInformationBananaController.locationVillageController.clear();
    editGeneralInformationBananaController.agroZone.value = null;
    editGeneralInformationBananaController.falGPSController.clear();
    editGeneralInformationBananaController.dtslfsController.clear();
    editGeneralInformationBananaController.ncfpslfsController.clear();
    editGeneralInformationBananaController.cropAgeController.clear();
    editGeneralInformationBananaController.interWithinFieldController.clear();
    editGeneralInformationBananaController.cropAroundFieldController.clear();
    editGeneralInformationBananaController.managedUnmanaged.value = null;
    editGeneralInformationBananaController.weediness.value = null;
    editGeneralInformationBananaController.productionType.value = '';
    editGeneralInformationBananaController.otherProductionTypeController
        .clear();
    editGeneralInformationBananaController.afsController.clear();
    editGeneralInformationBananaController.selectedFieldAreaUnit.value = '';
    // Clear tous les champs liés à editPlant1BananaController
    editPlant1BananaController.totalSuckerNumberPlant1Controller.clear();
    editPlant1BananaController.surveyedSuckerPlant1Controller.clear();
    editPlant1BananaController.selectedOptionDiseaseStatePlant1.value = null;
    editPlant1BananaController.no_symptomsPlant1.value = false;
    editPlant1BananaController.bunchingPlant1.value = false;
    editPlant1BananaController.dotDashSymptomsOnLeavesPlant1.value = false;
    editPlant1BananaController
        .dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value = false;
    editPlant1BananaController.selectedOptionSeverityScorePlant1.value = null;
    editPlant1BananaController.selectedOptionVarietyPlant1.value = null;
    editPlant1BananaController.localVarietyOtherPlant1Controller.clear();
    editPlant1BananaController.numberOfWinglessColoniesLeafSheathPlant1.clear();
    editPlant1BananaController.numberOfWingedColoniesLeafSheathPlant1.clear();
    editPlant1BananaController.numberOfWinglessColoniesNeckPlant1.clear();
    editPlant1BananaController.numberOfWingedColoniesNeckPlant1.clear();
    editPlant1BananaController.numberOfWinglessColoniesBaseOfPseudostemPlant1
        .clear();
    editPlant1BananaController.numberOfWingedColoniesBaseOfPseudostemPlant1
        .clear();
    editPlant1BananaController.selectedOptionCMVPlant1.value = null;
    editPlant1BananaController.selectedOptionBSVPlant1.value = null;
    editPlant1BananaController.selectedOptionBXWPlant1.value = null;
    editPlant1BananaController.selectedOptionSigatokaPlant1.value = null;
    editPlant1BananaController.selectedOptionFusariumWiltPlant1.value = null;
    editPlant1BananaController.sampleCollectedPlant1Controller.clear();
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

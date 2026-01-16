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
import '../../../../routes/app_pages.dart';
import 'edit_plant10_banana_controller.dart';
import 'edit_plant11_banana_controller.dart';
import 'edit_plant12_banana_controller.dart';
import 'edit_plant13_banana_controller.dart';
import 'edit_plant14_banana_controller.dart';
import 'edit_plant15_banana_controller.dart';
import 'edit_plant16_banana_controller.dart';
import 'edit_plant17_banana_controller.dart';
import 'edit_plant18_banana_controller.dart';
import 'edit_plant19_banana_controller.dart';
import 'edit_plant20_banana_controller.dart';
import 'edit_plant21_banana_controller.dart';
import 'edit_plant22_banana_controller.dart';
import 'edit_plant23_banana_controller.dart';
import 'edit_plant24_banana_controller.dart';
import 'edit_plant25_banana_controller.dart';
import 'edit_plant26_banana_controller.dart';
import 'edit_plant27_banana_controller.dart';
import 'edit_plant28_banana_controller.dart';
import 'edit_plant29_banana_controller.dart';
import 'edit_plant2_banana_controller.dart';
import 'edit_plant30_banana_controller.dart';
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

  final EditPlant11BananaController editPlant11BananaController =
      Get.put(EditPlant11BananaController());

  final EditPlant12BananaController editPlant12BananaController =
      Get.put(EditPlant12BananaController());

  final EditPlant13BananaController editPlant13BananaController =
      Get.put(EditPlant13BananaController());

  final EditPlant14BananaController editPlant14BananaController =
      Get.put(EditPlant14BananaController());

  final EditPlant15BananaController editPlant15BananaController =
      Get.put(EditPlant15BananaController());

  final EditPlant16BananaController editPlant16BananaController =
      Get.put(EditPlant16BananaController());

  final EditPlant17BananaController editPlant17BananaController =
      Get.put(EditPlant17BananaController());

  final EditPlant18BananaController editPlant18BananaController =
      Get.put(EditPlant18BananaController());

  final EditPlant19BananaController editPlant19BananaController =
      Get.put(EditPlant19BananaController());

  final EditPlant20BananaController editPlant20BananaController =
      Get.put(EditPlant20BananaController());

  final EditPlant21BananaController editPlant21BananaController =
      Get.put(EditPlant21BananaController());

  final EditPlant22BananaController editPlant22BananaController =
      Get.put(EditPlant22BananaController());

  final EditPlant23BananaController editPlant23BananaController =
      Get.put(EditPlant23BananaController());

  final EditPlant24BananaController editPlant24BananaController =
      Get.put(EditPlant24BananaController());

  final EditPlant25BananaController editPlant25BananaController =
      Get.put(EditPlant25BananaController());

  final EditPlant26BananaController editPlant26BananaController =
      Get.put(EditPlant26BananaController());

  final EditPlant27BananaController editPlant27BananaController =
      Get.put(EditPlant27BananaController());

  final EditPlant28BananaController editPlant28BananaController =
      Get.put(EditPlant28BananaController());

  final EditPlant29BananaController editPlant29BananaController =
      Get.put(EditPlant29BananaController());

  final EditPlant30BananaController editPlant30BananaController =
      Get.put(EditPlant30BananaController());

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

  final List<GlobalKey<FormState>> pageFormKeys =
      List.generate(31, (_) => GlobalKey<FormState>());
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

        //Plant11
        editPlant11BananaController.totalSuckerNumberPlant11Controller.text =
            editSurveyBanana.totalSuckerNumberPlant11Controller.toString();
        editPlant11BananaController.surveyedSuckerPlant11Controller.text =
            editSurveyBanana.surveyedSuckerPlant11Controller.toString();
        editPlant11BananaController.selectedOptionDiseaseStatePlant11.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant11;
        editPlant11BananaController.no_symptomsPlant11.value =
            editSurveyBanana.no_symptomsPlant11.toLowerCase() == 'true';
        editPlant11BananaController.bunchingPlant11.value =
            editSurveyBanana.bunchingPlant11.toLowerCase() == 'true';
        editPlant11BananaController.dotDashSymptomsOnLeavesPlant11.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant11.toLowerCase() ==
                'true';
        editPlant11BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked
                    .toLowerCase() ==
                'true';
        editPlant11BananaController.selectedOptionSeverityScorePlant11.value =
            editSurveyBanana.selectedOptionSeverityScorePlant11;
        editPlant11BananaController.selectedOptionVarietyPlant11.value =
            editSurveyBanana.selectedOptionVarietyPlant11;
        editPlant11BananaController.localVarietyOtherPlant11Controller.text =
            editSurveyBanana.localVarietyOtherPlant11Controller;

        editPlant11BananaController
                .numberOfWinglessColoniesLeafSheathPlant11.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant11
                .toString();
        editPlant11BananaController
                .numberOfWingedColoniesLeafSheathPlant11.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant11.toString();
        editPlant11BananaController.numberOfWinglessColoniesNeckPlant11.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant11.toString();
        editPlant11BananaController.numberOfWingedColoniesNeckPlant11.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant11.toString();
        editPlant11BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant11.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant11
                .toString();
        editPlant11BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant11.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant11
                .toString();
        editPlant11BananaController.selectedOptionCMVPlant11.value =
            editSurveyBanana.selectedOptionCMVPlant11;
        editPlant11BananaController.selectedOptionBSVPlant11.value =
            editSurveyBanana.selectedOptionBSVPlant11;
        editPlant11BananaController.selectedOptionBXWPlant11.value =
            editSurveyBanana.selectedOptionBXWPlant11;
        editPlant11BananaController.selectedOptionSigatokaPlant11.value =
            editSurveyBanana.selectedOptionSigatokaPlant11;
        editPlant11BananaController.selectedOptionFusariumWiltPlant11.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant11;
        editPlant11BananaController.sampleCollectedPlant11Controller.text =
            editSurveyBanana.sampleCollectedPlant11Controller;
        editImagePickerPlant11Controller.editSelectedImagePlant11Path.value =
            editSurveyBanana.selectedImagePlant11Path;
        editImagePickerPlant11Controller.editSelectedImagePlant11Size.value =
            editSurveyBanana.selectedImagePlant11Size;

        //Plant12
        editPlant12BananaController.totalSuckerNumberPlant12Controller.text =
            editSurveyBanana.totalSuckerNumberPlant12Controller.toString();
        editPlant12BananaController.surveyedSuckerPlant12Controller.text =
            editSurveyBanana.surveyedSuckerPlant12Controller.toString();
        editPlant12BananaController.selectedOptionDiseaseStatePlant12.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant12;
        editPlant12BananaController.no_symptomsPlant12.value =
            editSurveyBanana.no_symptomsPlant12.toLowerCase() == 'true';
        editPlant12BananaController.bunchingPlant12.value =
            editSurveyBanana.bunchingPlant12.toLowerCase() == 'true';
        editPlant12BananaController.dotDashSymptomsOnLeavesPlant12.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant12.toLowerCase() ==
                'true';
        editPlant12BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked
                    .toLowerCase() ==
                'true';
        editPlant12BananaController.selectedOptionSeverityScorePlant12.value =
            editSurveyBanana.selectedOptionSeverityScorePlant12;
        editPlant12BananaController.selectedOptionVarietyPlant12.value =
            editSurveyBanana.selectedOptionVarietyPlant12;
        editPlant12BananaController.localVarietyOtherPlant12Controller.text =
            editSurveyBanana.localVarietyOtherPlant12Controller;

        editPlant12BananaController
                .numberOfWinglessColoniesLeafSheathPlant12.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant12
                .toString();
        editPlant12BananaController
                .numberOfWingedColoniesLeafSheathPlant12.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant12.toString();
        editPlant12BananaController.numberOfWinglessColoniesNeckPlant12.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant12.toString();
        editPlant12BananaController.numberOfWingedColoniesNeckPlant12.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant12.toString();
        editPlant12BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant12.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant12
                .toString();
        editPlant12BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant12.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant12
                .toString();
        editPlant12BananaController.selectedOptionCMVPlant12.value =
            editSurveyBanana.selectedOptionCMVPlant12;
        editPlant12BananaController.selectedOptionBSVPlant12.value =
            editSurveyBanana.selectedOptionBSVPlant12;
        editPlant12BananaController.selectedOptionBXWPlant12.value =
            editSurveyBanana.selectedOptionBXWPlant12;
        editPlant12BananaController.selectedOptionSigatokaPlant12.value =
            editSurveyBanana.selectedOptionSigatokaPlant12;
        editPlant12BananaController.selectedOptionFusariumWiltPlant12.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant12;
        editPlant12BananaController.sampleCollectedPlant12Controller.text =
            editSurveyBanana.sampleCollectedPlant12Controller;
        editImagePickerPlant12Controller.editSelectedImagePlant12Path.value =
            editSurveyBanana.selectedImagePlant12Path;
        editImagePickerPlant12Controller.editSelectedImagePlant12Size.value =
            editSurveyBanana.selectedImagePlant12Size;

        //Plant13
        editPlant13BananaController.totalSuckerNumberPlant13Controller.text =
            editSurveyBanana.totalSuckerNumberPlant13Controller.toString();
        editPlant13BananaController.surveyedSuckerPlant13Controller.text =
            editSurveyBanana.surveyedSuckerPlant13Controller.toString();
        editPlant13BananaController.selectedOptionDiseaseStatePlant13.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant13;
        editPlant13BananaController.no_symptomsPlant13.value =
            editSurveyBanana.no_symptomsPlant13.toLowerCase() == 'true';
        editPlant13BananaController.bunchingPlant13.value =
            editSurveyBanana.bunchingPlant13.toLowerCase() == 'true';
        editPlant13BananaController.dotDashSymptomsOnLeavesPlant13.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant13.toLowerCase() ==
                'true';
        editPlant13BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked
                    .toLowerCase() ==
                'true';
        editPlant13BananaController.selectedOptionSeverityScorePlant13.value =
            editSurveyBanana.selectedOptionSeverityScorePlant13;
        editPlant13BananaController.selectedOptionVarietyPlant13.value =
            editSurveyBanana.selectedOptionVarietyPlant13;
        editPlant13BananaController.localVarietyOtherPlant13Controller.text =
            editSurveyBanana.localVarietyOtherPlant13Controller;

        editPlant13BananaController
                .numberOfWinglessColoniesLeafSheathPlant13.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant13
                .toString();
        editPlant13BananaController
                .numberOfWingedColoniesLeafSheathPlant13.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant13.toString();
        editPlant13BananaController.numberOfWinglessColoniesNeckPlant13.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant13.toString();
        editPlant13BananaController.numberOfWingedColoniesNeckPlant13.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant13.toString();
        editPlant13BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant13.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant13
                .toString();
        editPlant13BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant13.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant13
                .toString();
        editPlant13BananaController.selectedOptionCMVPlant13.value =
            editSurveyBanana.selectedOptionCMVPlant13;
        editPlant13BananaController.selectedOptionBSVPlant13.value =
            editSurveyBanana.selectedOptionBSVPlant13;
        editPlant13BananaController.selectedOptionBXWPlant13.value =
            editSurveyBanana.selectedOptionBXWPlant13;
        editPlant13BananaController.selectedOptionSigatokaPlant13.value =
            editSurveyBanana.selectedOptionSigatokaPlant13;
        editPlant13BananaController.selectedOptionFusariumWiltPlant13.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant13;
        editPlant13BananaController.sampleCollectedPlant13Controller.text =
            editSurveyBanana.sampleCollectedPlant13Controller;
        editImagePickerPlant13Controller.editSelectedImagePlant13Path.value =
            editSurveyBanana.selectedImagePlant13Path;
        editImagePickerPlant13Controller.editSelectedImagePlant13Size.value =
            editSurveyBanana.selectedImagePlant13Size;

        //Plant14
        editPlant14BananaController.totalSuckerNumberPlant14Controller.text =
            editSurveyBanana.totalSuckerNumberPlant14Controller.toString();
        editPlant14BananaController.surveyedSuckerPlant14Controller.text =
            editSurveyBanana.surveyedSuckerPlant14Controller.toString();
        editPlant14BananaController.selectedOptionDiseaseStatePlant14.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant14;
        editPlant14BananaController.no_symptomsPlant14.value =
            editSurveyBanana.no_symptomsPlant14.toLowerCase() == 'true';
        editPlant14BananaController.bunchingPlant14.value =
            editSurveyBanana.bunchingPlant14.toLowerCase() == 'true';
        editPlant14BananaController.dotDashSymptomsOnLeavesPlant14.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant14.toLowerCase() ==
                'true';
        editPlant14BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked
                    .toLowerCase() ==
                'true';
        editPlant14BananaController.selectedOptionSeverityScorePlant14.value =
            editSurveyBanana.selectedOptionSeverityScorePlant14;
        editPlant14BananaController.selectedOptionVarietyPlant14.value =
            editSurveyBanana.selectedOptionVarietyPlant14;
        editPlant14BananaController.localVarietyOtherPlant14Controller.text =
            editSurveyBanana.localVarietyOtherPlant14Controller;

        editPlant14BananaController
                .numberOfWinglessColoniesLeafSheathPlant14.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant14
                .toString();
        editPlant14BananaController
                .numberOfWingedColoniesLeafSheathPlant14.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant14.toString();
        editPlant14BananaController.numberOfWinglessColoniesNeckPlant14.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant14.toString();
        editPlant14BananaController.numberOfWingedColoniesNeckPlant14.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant14.toString();
        editPlant14BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant14.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant14
                .toString();
        editPlant14BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant14.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant14
                .toString();
        editPlant14BananaController.selectedOptionCMVPlant14.value =
            editSurveyBanana.selectedOptionCMVPlant14;
        editPlant14BananaController.selectedOptionBSVPlant14.value =
            editSurveyBanana.selectedOptionBSVPlant14;
        editPlant14BananaController.selectedOptionBXWPlant14.value =
            editSurveyBanana.selectedOptionBXWPlant14;
        editPlant14BananaController.selectedOptionSigatokaPlant14.value =
            editSurveyBanana.selectedOptionSigatokaPlant14;
        editPlant14BananaController.selectedOptionFusariumWiltPlant14.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant14;
        editPlant14BananaController.sampleCollectedPlant14Controller.text =
            editSurveyBanana.sampleCollectedPlant14Controller;
        editImagePickerPlant14Controller.editSelectedImagePlant14Path.value =
            editSurveyBanana.selectedImagePlant14Path;
        editImagePickerPlant14Controller.editSelectedImagePlant14Size.value =
            editSurveyBanana.selectedImagePlant14Size;

        //Plant15
        editPlant15BananaController.totalSuckerNumberPlant15Controller.text =
            editSurveyBanana.totalSuckerNumberPlant15Controller.toString();
        editPlant15BananaController.surveyedSuckerPlant15Controller.text =
            editSurveyBanana.surveyedSuckerPlant15Controller.toString();
        editPlant15BananaController.selectedOptionDiseaseStatePlant15.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant15;
        editPlant15BananaController.no_symptomsPlant15.value =
            editSurveyBanana.no_symptomsPlant15.toLowerCase() == 'true';
        editPlant15BananaController.bunchingPlant15.value =
            editSurveyBanana.bunchingPlant15.toLowerCase() == 'true';
        editPlant15BananaController.dotDashSymptomsOnLeavesPlant15.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant15.toLowerCase() ==
                'true';
        editPlant15BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked
                    .toLowerCase() ==
                'true';
        editPlant15BananaController.selectedOptionSeverityScorePlant15.value =
            editSurveyBanana.selectedOptionSeverityScorePlant15;
        editPlant15BananaController.selectedOptionVarietyPlant15.value =
            editSurveyBanana.selectedOptionVarietyPlant15;
        editPlant15BananaController.localVarietyOtherPlant15Controller.text =
            editSurveyBanana.localVarietyOtherPlant15Controller;

        editPlant15BananaController
                .numberOfWinglessColoniesLeafSheathPlant15.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant15
                .toString();
        editPlant15BananaController
                .numberOfWingedColoniesLeafSheathPlant15.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant15.toString();
        editPlant15BananaController.numberOfWinglessColoniesNeckPlant15.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant15.toString();
        editPlant15BananaController.numberOfWingedColoniesNeckPlant15.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant15.toString();
        editPlant15BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant15.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant15
                .toString();
        editPlant15BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant15.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant15
                .toString();
        editPlant15BananaController.selectedOptionCMVPlant15.value =
            editSurveyBanana.selectedOptionCMVPlant15;
        editPlant15BananaController.selectedOptionBSVPlant15.value =
            editSurveyBanana.selectedOptionBSVPlant15;
        editPlant15BananaController.selectedOptionBXWPlant15.value =
            editSurveyBanana.selectedOptionBXWPlant15;
        editPlant15BananaController.selectedOptionSigatokaPlant15.value =
            editSurveyBanana.selectedOptionSigatokaPlant15;
        editPlant15BananaController.selectedOptionFusariumWiltPlant15.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant15;
        editPlant15BananaController.sampleCollectedPlant15Controller.text =
            editSurveyBanana.sampleCollectedPlant15Controller;
        editImagePickerPlant15Controller.editSelectedImagePlant15Path.value =
            editSurveyBanana.selectedImagePlant15Path;
        editImagePickerPlant15Controller.editSelectedImagePlant15Size.value =
            editSurveyBanana.selectedImagePlant15Size;

        //Plant16
        editPlant16BananaController.totalSuckerNumberPlant16Controller.text =
            editSurveyBanana.totalSuckerNumberPlant16Controller.toString();
        editPlant16BananaController.surveyedSuckerPlant16Controller.text =
            editSurveyBanana.surveyedSuckerPlant16Controller.toString();
        editPlant16BananaController.selectedOptionDiseaseStatePlant16.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant16;
        editPlant16BananaController.no_symptomsPlant16.value =
            editSurveyBanana.no_symptomsPlant16.toLowerCase() == 'true';
        editPlant16BananaController.bunchingPlant16.value =
            editSurveyBanana.bunchingPlant16.toLowerCase() == 'true';
        editPlant16BananaController.dotDashSymptomsOnLeavesPlant16.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant16.toLowerCase() ==
                'true';
        editPlant16BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked
                    .toLowerCase() ==
                'true';
        editPlant16BananaController.selectedOptionSeverityScorePlant16.value =
            editSurveyBanana.selectedOptionSeverityScorePlant16;
        editPlant16BananaController.selectedOptionVarietyPlant16.value =
            editSurveyBanana.selectedOptionVarietyPlant16;
        editPlant16BananaController.localVarietyOtherPlant16Controller.text =
            editSurveyBanana.localVarietyOtherPlant16Controller;

        editPlant16BananaController
                .numberOfWinglessColoniesLeafSheathPlant16.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant16
                .toString();
        editPlant16BananaController
                .numberOfWingedColoniesLeafSheathPlant16.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant16.toString();
        editPlant16BananaController.numberOfWinglessColoniesNeckPlant16.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant16.toString();
        editPlant16BananaController.numberOfWingedColoniesNeckPlant16.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant16.toString();
        editPlant16BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant16.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant16
                .toString();
        editPlant16BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant16.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant16
                .toString();
        editPlant16BananaController.selectedOptionCMVPlant16.value =
            editSurveyBanana.selectedOptionCMVPlant16;
        editPlant16BananaController.selectedOptionBSVPlant16.value =
            editSurveyBanana.selectedOptionBSVPlant16;
        editPlant16BananaController.selectedOptionBXWPlant16.value =
            editSurveyBanana.selectedOptionBXWPlant16;
        editPlant16BananaController.selectedOptionSigatokaPlant16.value =
            editSurveyBanana.selectedOptionSigatokaPlant16;
        editPlant16BananaController.selectedOptionFusariumWiltPlant16.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant16;
        editPlant16BananaController.sampleCollectedPlant16Controller.text =
            editSurveyBanana.sampleCollectedPlant16Controller;
        editImagePickerPlant16Controller.editSelectedImagePlant16Path.value =
            editSurveyBanana.selectedImagePlant16Path;
        editImagePickerPlant16Controller.editSelectedImagePlant16Size.value =
            editSurveyBanana.selectedImagePlant16Size;
        //Plant17
        editPlant17BananaController.totalSuckerNumberPlant17Controller.text =
            editSurveyBanana.totalSuckerNumberPlant17Controller.toString();
        editPlant17BananaController.surveyedSuckerPlant17Controller.text =
            editSurveyBanana.surveyedSuckerPlant17Controller.toString();
        editPlant17BananaController.selectedOptionDiseaseStatePlant17.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant17;
        editPlant17BananaController.no_symptomsPlant17.value =
            editSurveyBanana.no_symptomsPlant17.toLowerCase() == 'true';
        editPlant17BananaController.bunchingPlant17.value =
            editSurveyBanana.bunchingPlant17.toLowerCase() == 'true';
        editPlant17BananaController.dotDashSymptomsOnLeavesPlant17.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant17.toLowerCase() ==
                'true';
        editPlant17BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked
                    .toLowerCase() ==
                'true';
        editPlant17BananaController.selectedOptionSeverityScorePlant17.value =
            editSurveyBanana.selectedOptionSeverityScorePlant17;
        editPlant17BananaController.selectedOptionVarietyPlant17.value =
            editSurveyBanana.selectedOptionVarietyPlant17;
        editPlant17BananaController.localVarietyOtherPlant17Controller.text =
            editSurveyBanana.localVarietyOtherPlant17Controller;

        editPlant17BananaController
                .numberOfWinglessColoniesLeafSheathPlant17.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant17
                .toString();
        editPlant17BananaController
                .numberOfWingedColoniesLeafSheathPlant17.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant17.toString();
        editPlant17BananaController.numberOfWinglessColoniesNeckPlant17.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant17.toString();
        editPlant17BananaController.numberOfWingedColoniesNeckPlant17.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant17.toString();
        editPlant17BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant17.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant17
                .toString();
        editPlant17BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant17.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant17
                .toString();
        editPlant17BananaController.selectedOptionCMVPlant17.value =
            editSurveyBanana.selectedOptionCMVPlant17;
        editPlant17BananaController.selectedOptionBSVPlant17.value =
            editSurveyBanana.selectedOptionBSVPlant17;
        editPlant17BananaController.selectedOptionBXWPlant17.value =
            editSurveyBanana.selectedOptionBXWPlant17;
        editPlant17BananaController.selectedOptionSigatokaPlant17.value =
            editSurveyBanana.selectedOptionSigatokaPlant17;
        editPlant17BananaController.selectedOptionFusariumWiltPlant17.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant17;
        editPlant17BananaController.sampleCollectedPlant17Controller.text =
            editSurveyBanana.sampleCollectedPlant17Controller;
        editImagePickerPlant17Controller.editSelectedImagePlant17Path.value =
            editSurveyBanana.selectedImagePlant17Path;
        editImagePickerPlant17Controller.editSelectedImagePlant17Size.value =
            editSurveyBanana.selectedImagePlant17Size;

        //Plant18
        editPlant18BananaController.totalSuckerNumberPlant18Controller.text =
            editSurveyBanana.totalSuckerNumberPlant18Controller.toString();
        editPlant18BananaController.surveyedSuckerPlant18Controller.text =
            editSurveyBanana.surveyedSuckerPlant18Controller.toString();
        editPlant18BananaController.selectedOptionDiseaseStatePlant18.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant18;
        editPlant18BananaController.no_symptomsPlant18.value =
            editSurveyBanana.no_symptomsPlant18.toLowerCase() == 'true';
        editPlant18BananaController.bunchingPlant18.value =
            editSurveyBanana.bunchingPlant18.toLowerCase() == 'true';
        editPlant18BananaController.dotDashSymptomsOnLeavesPlant18.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant18.toLowerCase() ==
                'true';
        editPlant18BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked
                    .toLowerCase() ==
                'true';
        editPlant18BananaController.selectedOptionSeverityScorePlant18.value =
            editSurveyBanana.selectedOptionSeverityScorePlant18;
        editPlant18BananaController.selectedOptionVarietyPlant18.value =
            editSurveyBanana.selectedOptionVarietyPlant18;
        editPlant18BananaController.localVarietyOtherPlant18Controller.text =
            editSurveyBanana.localVarietyOtherPlant18Controller;

        editPlant18BananaController
                .numberOfWinglessColoniesLeafSheathPlant18.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant18
                .toString();
        editPlant18BananaController
                .numberOfWingedColoniesLeafSheathPlant18.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant18.toString();
        editPlant18BananaController.numberOfWinglessColoniesNeckPlant18.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant18.toString();
        editPlant18BananaController.numberOfWingedColoniesNeckPlant18.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant18.toString();
        editPlant18BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant18.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant18
                .toString();
        editPlant18BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant18.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant18
                .toString();
        editPlant18BananaController.selectedOptionCMVPlant18.value =
            editSurveyBanana.selectedOptionCMVPlant18;
        editPlant18BananaController.selectedOptionBSVPlant18.value =
            editSurveyBanana.selectedOptionBSVPlant18;
        editPlant18BananaController.selectedOptionBXWPlant18.value =
            editSurveyBanana.selectedOptionBXWPlant18;
        editPlant18BananaController.selectedOptionSigatokaPlant18.value =
            editSurveyBanana.selectedOptionSigatokaPlant18;
        editPlant18BananaController.selectedOptionFusariumWiltPlant18.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant18;
        editPlant18BananaController.sampleCollectedPlant18Controller.text =
            editSurveyBanana.sampleCollectedPlant18Controller;
        editImagePickerPlant18Controller.editSelectedImagePlant18Path.value =
            editSurveyBanana.selectedImagePlant18Path;
        editImagePickerPlant18Controller.editSelectedImagePlant18Size.value =
            editSurveyBanana.selectedImagePlant18Size;

        //Plant19
        editPlant19BananaController.totalSuckerNumberPlant19Controller.text =
            editSurveyBanana.totalSuckerNumberPlant19Controller.toString();
        editPlant19BananaController.surveyedSuckerPlant19Controller.text =
            editSurveyBanana.surveyedSuckerPlant19Controller.toString();
        editPlant19BananaController.selectedOptionDiseaseStatePlant19.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant19;
        editPlant19BananaController.no_symptomsPlant19.value =
            editSurveyBanana.no_symptomsPlant19.toLowerCase() == 'true';
        editPlant19BananaController.bunchingPlant19.value =
            editSurveyBanana.bunchingPlant19.toLowerCase() == 'true';
        editPlant19BananaController.dotDashSymptomsOnLeavesPlant19.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant19.toLowerCase() ==
                'true';
        editPlant19BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked
                    .toLowerCase() ==
                'true';
        editPlant19BananaController.selectedOptionSeverityScorePlant19.value =
            editSurveyBanana.selectedOptionSeverityScorePlant19;
        editPlant19BananaController.selectedOptionVarietyPlant19.value =
            editSurveyBanana.selectedOptionVarietyPlant19;
        editPlant19BananaController.localVarietyOtherPlant19Controller.text =
            editSurveyBanana.localVarietyOtherPlant19Controller;

        editPlant19BananaController
                .numberOfWinglessColoniesLeafSheathPlant19.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant19
                .toString();
        editPlant19BananaController
                .numberOfWingedColoniesLeafSheathPlant19.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant19.toString();
        editPlant19BananaController.numberOfWinglessColoniesNeckPlant19.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant19.toString();
        editPlant19BananaController.numberOfWingedColoniesNeckPlant19.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant19.toString();
        editPlant19BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant19.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant19
                .toString();
        editPlant19BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant19.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant19
                .toString();
        editPlant19BananaController.selectedOptionCMVPlant19.value =
            editSurveyBanana.selectedOptionCMVPlant19;
        editPlant19BananaController.selectedOptionBSVPlant19.value =
            editSurveyBanana.selectedOptionBSVPlant19;
        editPlant19BananaController.selectedOptionBXWPlant19.value =
            editSurveyBanana.selectedOptionBXWPlant19;
        editPlant19BananaController.selectedOptionSigatokaPlant19.value =
            editSurveyBanana.selectedOptionSigatokaPlant19;
        editPlant19BananaController.selectedOptionFusariumWiltPlant19.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant19;
        editPlant19BananaController.sampleCollectedPlant19Controller.text =
            editSurveyBanana.sampleCollectedPlant19Controller;
        editImagePickerPlant19Controller.editSelectedImagePlant19Path.value =
            editSurveyBanana.selectedImagePlant19Path;
        editImagePickerPlant19Controller.editSelectedImagePlant19Size.value =
            editSurveyBanana.selectedImagePlant19Size;

        //Plant20
        editPlant20BananaController.totalSuckerNumberPlant20Controller.text =
            editSurveyBanana.totalSuckerNumberPlant20Controller.toString();
        editPlant20BananaController.surveyedSuckerPlant20Controller.text =
            editSurveyBanana.surveyedSuckerPlant20Controller.toString();
        editPlant20BananaController.selectedOptionDiseaseStatePlant20.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant20;
        editPlant20BananaController.no_symptomsPlant20.value =
            editSurveyBanana.no_symptomsPlant20.toLowerCase() == 'true';
        editPlant20BananaController.bunchingPlant20.value =
            editSurveyBanana.bunchingPlant20.toLowerCase() == 'true';
        editPlant20BananaController.dotDashSymptomsOnLeavesPlant20.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant20.toLowerCase() ==
                'true';
        editPlant20BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked
                    .toLowerCase() ==
                'true';
        editPlant20BananaController.selectedOptionSeverityScorePlant20.value =
            editSurveyBanana.selectedOptionSeverityScorePlant20;
        editPlant20BananaController.selectedOptionVarietyPlant20.value =
            editSurveyBanana.selectedOptionVarietyPlant20;
        editPlant20BananaController.localVarietyOtherPlant20Controller.text =
            editSurveyBanana.localVarietyOtherPlant20Controller;

        editPlant20BananaController
                .numberOfWinglessColoniesLeafSheathPlant20.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant20
                .toString();
        editPlant20BananaController
                .numberOfWingedColoniesLeafSheathPlant20.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant20.toString();
        editPlant20BananaController.numberOfWinglessColoniesNeckPlant20.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant20.toString();
        editPlant20BananaController.numberOfWingedColoniesNeckPlant20.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant20.toString();
        editPlant20BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant20.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant20
                .toString();
        editPlant20BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant20.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant20
                .toString();
        editPlant20BananaController.selectedOptionCMVPlant20.value =
            editSurveyBanana.selectedOptionCMVPlant20;
        editPlant20BananaController.selectedOptionBSVPlant20.value =
            editSurveyBanana.selectedOptionBSVPlant20;
        editPlant20BananaController.selectedOptionBXWPlant20.value =
            editSurveyBanana.selectedOptionBXWPlant20;
        editPlant20BananaController.selectedOptionSigatokaPlant20.value =
            editSurveyBanana.selectedOptionSigatokaPlant20;
        editPlant20BananaController.selectedOptionFusariumWiltPlant20.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant20;
        editPlant20BananaController.sampleCollectedPlant20Controller.text =
            editSurveyBanana.sampleCollectedPlant20Controller;
        editImagePickerPlant20Controller.editSelectedImagePlant20Path.value =
            editSurveyBanana.selectedImagePlant20Path;
        editImagePickerPlant20Controller.editSelectedImagePlant20Size.value =
            editSurveyBanana.selectedImagePlant20Size;

        //Plant21
        editPlant21BananaController.totalSuckerNumberPlant21Controller.text =
            editSurveyBanana.totalSuckerNumberPlant21Controller.toString();
        editPlant21BananaController.surveyedSuckerPlant21Controller.text =
            editSurveyBanana.surveyedSuckerPlant21Controller.toString();
        editPlant21BananaController.selectedOptionDiseaseStatePlant21.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant21;
        editPlant21BananaController.no_symptomsPlant21.value =
            editSurveyBanana.no_symptomsPlant21.toLowerCase() == 'true';
        editPlant21BananaController.bunchingPlant21.value =
            editSurveyBanana.bunchingPlant21.toLowerCase() == 'true';
        editPlant21BananaController.dotDashSymptomsOnLeavesPlant21.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant21.toLowerCase() ==
                'true';
        editPlant21BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked
                    .toLowerCase() ==
                'true';
        editPlant21BananaController.selectedOptionSeverityScorePlant21.value =
            editSurveyBanana.selectedOptionSeverityScorePlant21;
        editPlant21BananaController.selectedOptionVarietyPlant21.value =
            editSurveyBanana.selectedOptionVarietyPlant21;
        editPlant21BananaController.localVarietyOtherPlant21Controller.text =
            editSurveyBanana.localVarietyOtherPlant21Controller;

        editPlant21BananaController
                .numberOfWinglessColoniesLeafSheathPlant21.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant21
                .toString();
        editPlant21BananaController
                .numberOfWingedColoniesLeafSheathPlant21.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant21.toString();
        editPlant21BananaController.numberOfWinglessColoniesNeckPlant21.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant21.toString();
        editPlant21BananaController.numberOfWingedColoniesNeckPlant21.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant21.toString();
        editPlant21BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant21.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant21
                .toString();
        editPlant21BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant21.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant21
                .toString();
        editPlant21BananaController.selectedOptionCMVPlant21.value =
            editSurveyBanana.selectedOptionCMVPlant21;
        editPlant21BananaController.selectedOptionBSVPlant21.value =
            editSurveyBanana.selectedOptionBSVPlant21;
        editPlant21BananaController.selectedOptionBXWPlant21.value =
            editSurveyBanana.selectedOptionBXWPlant21;
        editPlant21BananaController.selectedOptionSigatokaPlant21.value =
            editSurveyBanana.selectedOptionSigatokaPlant21;
        editPlant21BananaController.selectedOptionFusariumWiltPlant21.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant21;
        editPlant21BananaController.sampleCollectedPlant21Controller.text =
            editSurveyBanana.sampleCollectedPlant21Controller;
        editImagePickerPlant21Controller.editSelectedImagePlant21Path.value =
            editSurveyBanana.selectedImagePlant21Path;
        editImagePickerPlant21Controller.editSelectedImagePlant21Size.value =
            editSurveyBanana.selectedImagePlant21Size;

        //Plant22
        editPlant22BananaController.totalSuckerNumberPlant22Controller.text =
            editSurveyBanana.totalSuckerNumberPlant22Controller.toString();
        editPlant22BananaController.surveyedSuckerPlant22Controller.text =
            editSurveyBanana.surveyedSuckerPlant22Controller.toString();
        editPlant22BananaController.selectedOptionDiseaseStatePlant22.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant22;
        editPlant22BananaController.no_symptomsPlant22.value =
            editSurveyBanana.no_symptomsPlant22.toLowerCase() == 'true';
        editPlant22BananaController.bunchingPlant22.value =
            editSurveyBanana.bunchingPlant22.toLowerCase() == 'true';
        editPlant22BananaController.dotDashSymptomsOnLeavesPlant22.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant22.toLowerCase() ==
                'true';
        editPlant22BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked
                    .toLowerCase() ==
                'true';
        editPlant22BananaController.selectedOptionSeverityScorePlant22.value =
            editSurveyBanana.selectedOptionSeverityScorePlant22;
        editPlant22BananaController.selectedOptionVarietyPlant22.value =
            editSurveyBanana.selectedOptionVarietyPlant22;
        editPlant22BananaController.localVarietyOtherPlant22Controller.text =
            editSurveyBanana.localVarietyOtherPlant22Controller;

        editPlant22BananaController
                .numberOfWinglessColoniesLeafSheathPlant22.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant22
                .toString();
        editPlant22BananaController
                .numberOfWingedColoniesLeafSheathPlant22.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant22.toString();
        editPlant22BananaController.numberOfWinglessColoniesNeckPlant22.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant22.toString();
        editPlant22BananaController.numberOfWingedColoniesNeckPlant22.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant22.toString();
        editPlant22BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant22.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant22
                .toString();
        editPlant22BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant22.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant22
                .toString();
        editPlant22BananaController.selectedOptionCMVPlant22.value =
            editSurveyBanana.selectedOptionCMVPlant22;
        editPlant22BananaController.selectedOptionBSVPlant22.value =
            editSurveyBanana.selectedOptionBSVPlant22;
        editPlant22BananaController.selectedOptionBXWPlant22.value =
            editSurveyBanana.selectedOptionBXWPlant22;
        editPlant22BananaController.selectedOptionSigatokaPlant22.value =
            editSurveyBanana.selectedOptionSigatokaPlant22;
        editPlant22BananaController.selectedOptionFusariumWiltPlant22.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant22;
        editPlant22BananaController.sampleCollectedPlant22Controller.text =
            editSurveyBanana.sampleCollectedPlant22Controller;
        editImagePickerPlant22Controller.editSelectedImagePlant22Path.value =
            editSurveyBanana.selectedImagePlant22Path;
        editImagePickerPlant22Controller.editSelectedImagePlant22Size.value =
            editSurveyBanana.selectedImagePlant22Size;

        //Plant23
        editPlant23BananaController.totalSuckerNumberPlant23Controller.text =
            editSurveyBanana.totalSuckerNumberPlant23Controller.toString();
        editPlant23BananaController.surveyedSuckerPlant23Controller.text =
            editSurveyBanana.surveyedSuckerPlant23Controller.toString();
        editPlant23BananaController.selectedOptionDiseaseStatePlant23.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant23;
        editPlant23BananaController.no_symptomsPlant23.value =
            editSurveyBanana.no_symptomsPlant23.toLowerCase() == 'true';
        editPlant23BananaController.bunchingPlant23.value =
            editSurveyBanana.bunchingPlant23.toLowerCase() == 'true';
        editPlant23BananaController.dotDashSymptomsOnLeavesPlant23.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant23.toLowerCase() ==
                'true';
        editPlant23BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked
                    .toLowerCase() ==
                'true';
        editPlant23BananaController.selectedOptionSeverityScorePlant23.value =
            editSurveyBanana.selectedOptionSeverityScorePlant23;
        editPlant23BananaController.selectedOptionVarietyPlant23.value =
            editSurveyBanana.selectedOptionVarietyPlant23;
        editPlant23BananaController.localVarietyOtherPlant23Controller.text =
            editSurveyBanana.localVarietyOtherPlant23Controller;

        editPlant23BananaController
                .numberOfWinglessColoniesLeafSheathPlant23.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant23
                .toString();
        editPlant23BananaController
                .numberOfWingedColoniesLeafSheathPlant23.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant23.toString();
        editPlant23BananaController.numberOfWinglessColoniesNeckPlant23.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant23.toString();
        editPlant23BananaController.numberOfWingedColoniesNeckPlant23.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant23.toString();
        editPlant23BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant23.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant23
                .toString();
        editPlant23BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant23.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant23
                .toString();
        editPlant23BananaController.selectedOptionCMVPlant23.value =
            editSurveyBanana.selectedOptionCMVPlant23;
        editPlant23BananaController.selectedOptionBSVPlant23.value =
            editSurveyBanana.selectedOptionBSVPlant23;
        editPlant23BananaController.selectedOptionBXWPlant23.value =
            editSurveyBanana.selectedOptionBXWPlant23;
        editPlant23BananaController.selectedOptionSigatokaPlant23.value =
            editSurveyBanana.selectedOptionSigatokaPlant23;
        editPlant23BananaController.selectedOptionFusariumWiltPlant23.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant23;
        editPlant23BananaController.sampleCollectedPlant23Controller.text =
            editSurveyBanana.sampleCollectedPlant23Controller;
        editImagePickerPlant23Controller.editSelectedImagePlant23Path.value =
            editSurveyBanana.selectedImagePlant23Path;
        editImagePickerPlant23Controller.editSelectedImagePlant23Size.value =
            editSurveyBanana.selectedImagePlant23Size;

        //Plant24
        editPlant24BananaController.totalSuckerNumberPlant24Controller.text =
            editSurveyBanana.totalSuckerNumberPlant24Controller.toString();
        editPlant24BananaController.surveyedSuckerPlant24Controller.text =
            editSurveyBanana.surveyedSuckerPlant24Controller.toString();
        editPlant24BananaController.selectedOptionDiseaseStatePlant24.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant24;
        editPlant24BananaController.no_symptomsPlant24.value =
            editSurveyBanana.no_symptomsPlant24.toLowerCase() == 'true';
        editPlant24BananaController.bunchingPlant24.value =
            editSurveyBanana.bunchingPlant24.toLowerCase() == 'true';
        editPlant24BananaController.dotDashSymptomsOnLeavesPlant24.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant24.toLowerCase() ==
                'true';
        editPlant24BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked
                    .toLowerCase() ==
                'true';
        editPlant24BananaController.selectedOptionSeverityScorePlant24.value =
            editSurveyBanana.selectedOptionSeverityScorePlant24;
        editPlant24BananaController.selectedOptionVarietyPlant24.value =
            editSurveyBanana.selectedOptionVarietyPlant24;
        editPlant24BananaController.localVarietyOtherPlant24Controller.text =
            editSurveyBanana.localVarietyOtherPlant24Controller;

        editPlant24BananaController
                .numberOfWinglessColoniesLeafSheathPlant24.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant24
                .toString();
        editPlant24BananaController
                .numberOfWingedColoniesLeafSheathPlant24.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant24.toString();
        editPlant24BananaController.numberOfWinglessColoniesNeckPlant24.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant24.toString();
        editPlant24BananaController.numberOfWingedColoniesNeckPlant24.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant24.toString();
        editPlant24BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant24.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant24
                .toString();
        editPlant24BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant24.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant24
                .toString();
        editPlant24BananaController.selectedOptionCMVPlant24.value =
            editSurveyBanana.selectedOptionCMVPlant24;
        editPlant24BananaController.selectedOptionBSVPlant24.value =
            editSurveyBanana.selectedOptionBSVPlant24;
        editPlant24BananaController.selectedOptionBXWPlant24.value =
            editSurveyBanana.selectedOptionBXWPlant24;
        editPlant24BananaController.selectedOptionSigatokaPlant24.value =
            editSurveyBanana.selectedOptionSigatokaPlant24;
        editPlant24BananaController.selectedOptionFusariumWiltPlant24.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant24;
        editPlant24BananaController.sampleCollectedPlant24Controller.text =
            editSurveyBanana.sampleCollectedPlant24Controller;
        editImagePickerPlant24Controller.editSelectedImagePlant24Path.value =
            editSurveyBanana.selectedImagePlant24Path;
        editImagePickerPlant24Controller.editSelectedImagePlant24Size.value =
            editSurveyBanana.selectedImagePlant24Size;

        //Plant25
        editPlant25BananaController.totalSuckerNumberPlant25Controller.text =
            editSurveyBanana.totalSuckerNumberPlant25Controller.toString();
        editPlant25BananaController.surveyedSuckerPlant25Controller.text =
            editSurveyBanana.surveyedSuckerPlant25Controller.toString();
        editPlant25BananaController.selectedOptionDiseaseStatePlant25.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant25;
        editPlant25BananaController.no_symptomsPlant25.value =
            editSurveyBanana.no_symptomsPlant25.toLowerCase() == 'true';
        editPlant25BananaController.bunchingPlant25.value =
            editSurveyBanana.bunchingPlant25.toLowerCase() == 'true';
        editPlant25BananaController.dotDashSymptomsOnLeavesPlant25.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant25.toLowerCase() ==
                'true';
        editPlant25BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked
                    .toLowerCase() ==
                'true';
        editPlant25BananaController.selectedOptionSeverityScorePlant25.value =
            editSurveyBanana.selectedOptionSeverityScorePlant25;
        editPlant25BananaController.selectedOptionVarietyPlant25.value =
            editSurveyBanana.selectedOptionVarietyPlant25;
        editPlant25BananaController.localVarietyOtherPlant25Controller.text =
            editSurveyBanana.localVarietyOtherPlant25Controller;

        editPlant25BananaController
                .numberOfWinglessColoniesLeafSheathPlant25.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant25
                .toString();
        editPlant25BananaController
                .numberOfWingedColoniesLeafSheathPlant25.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant25.toString();
        editPlant25BananaController.numberOfWinglessColoniesNeckPlant25.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant25.toString();
        editPlant25BananaController.numberOfWingedColoniesNeckPlant25.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant25.toString();
        editPlant25BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant25.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant25
                .toString();
        editPlant25BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant25.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant25
                .toString();
        editPlant25BananaController.selectedOptionCMVPlant25.value =
            editSurveyBanana.selectedOptionCMVPlant25;
        editPlant25BananaController.selectedOptionBSVPlant25.value =
            editSurveyBanana.selectedOptionBSVPlant25;
        editPlant25BananaController.selectedOptionBXWPlant25.value =
            editSurveyBanana.selectedOptionBXWPlant25;
        editPlant25BananaController.selectedOptionSigatokaPlant25.value =
            editSurveyBanana.selectedOptionSigatokaPlant25;
        editPlant25BananaController.selectedOptionFusariumWiltPlant25.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant25;
        editPlant25BananaController.sampleCollectedPlant25Controller.text =
            editSurveyBanana.sampleCollectedPlant25Controller;
        editImagePickerPlant25Controller.editSelectedImagePlant25Path.value =
            editSurveyBanana.selectedImagePlant25Path;
        editImagePickerPlant25Controller.editSelectedImagePlant25Size.value =
            editSurveyBanana.selectedImagePlant25Size;

        //Plant26
        editPlant26BananaController.totalSuckerNumberPlant26Controller.text =
            editSurveyBanana.totalSuckerNumberPlant26Controller.toString();
        editPlant26BananaController.surveyedSuckerPlant26Controller.text =
            editSurveyBanana.surveyedSuckerPlant26Controller.toString();
        editPlant26BananaController.selectedOptionDiseaseStatePlant26.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant26;
        editPlant26BananaController.no_symptomsPlant26.value =
            editSurveyBanana.no_symptomsPlant26.toLowerCase() == 'true';
        editPlant26BananaController.bunchingPlant26.value =
            editSurveyBanana.bunchingPlant26.toLowerCase() == 'true';
        editPlant26BananaController.dotDashSymptomsOnLeavesPlant26.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant26.toLowerCase() ==
                'true';
        editPlant26BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked
                    .toLowerCase() ==
                'true';
        editPlant26BananaController.selectedOptionSeverityScorePlant26.value =
            editSurveyBanana.selectedOptionSeverityScorePlant26;
        editPlant26BananaController.selectedOptionVarietyPlant26.value =
            editSurveyBanana.selectedOptionVarietyPlant26;
        editPlant26BananaController.localVarietyOtherPlant26Controller.text =
            editSurveyBanana.localVarietyOtherPlant26Controller;

        editPlant26BananaController
                .numberOfWinglessColoniesLeafSheathPlant26.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant26
                .toString();
        editPlant26BananaController
                .numberOfWingedColoniesLeafSheathPlant26.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant26.toString();
        editPlant26BananaController.numberOfWinglessColoniesNeckPlant26.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant26.toString();
        editPlant26BananaController.numberOfWingedColoniesNeckPlant26.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant26.toString();
        editPlant26BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant26.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant26
                .toString();
        editPlant26BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant26.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant26
                .toString();
        editPlant26BananaController.selectedOptionCMVPlant26.value =
            editSurveyBanana.selectedOptionCMVPlant26;
        editPlant26BananaController.selectedOptionBSVPlant26.value =
            editSurveyBanana.selectedOptionBSVPlant26;
        editPlant26BananaController.selectedOptionBXWPlant26.value =
            editSurveyBanana.selectedOptionBXWPlant26;
        editPlant26BananaController.selectedOptionSigatokaPlant26.value =
            editSurveyBanana.selectedOptionSigatokaPlant26;
        editPlant26BananaController.selectedOptionFusariumWiltPlant26.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant26;
        editPlant26BananaController.sampleCollectedPlant26Controller.text =
            editSurveyBanana.sampleCollectedPlant26Controller;
        editImagePickerPlant26Controller.editSelectedImagePlant26Path.value =
            editSurveyBanana.selectedImagePlant26Path;
        editImagePickerPlant26Controller.editSelectedImagePlant26Size.value =
            editSurveyBanana.selectedImagePlant26Size;

        //Plant27
        editPlant27BananaController.totalSuckerNumberPlant27Controller.text =
            editSurveyBanana.totalSuckerNumberPlant27Controller.toString();
        editPlant27BananaController.surveyedSuckerPlant27Controller.text =
            editSurveyBanana.surveyedSuckerPlant27Controller.toString();
        editPlant27BananaController.selectedOptionDiseaseStatePlant27.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant27;
        editPlant27BananaController.no_symptomsPlant27.value =
            editSurveyBanana.no_symptomsPlant27.toLowerCase() == 'true';
        editPlant27BananaController.bunchingPlant27.value =
            editSurveyBanana.bunchingPlant27.toLowerCase() == 'true';
        editPlant27BananaController.dotDashSymptomsOnLeavesPlant27.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant27.toLowerCase() ==
                'true';
        editPlant27BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked
                    .toLowerCase() ==
                'true';
        editPlant27BananaController.selectedOptionSeverityScorePlant27.value =
            editSurveyBanana.selectedOptionSeverityScorePlant27;
        editPlant27BananaController.selectedOptionVarietyPlant27.value =
            editSurveyBanana.selectedOptionVarietyPlant27;
        editPlant27BananaController.localVarietyOtherPlant27Controller.text =
            editSurveyBanana.localVarietyOtherPlant27Controller;

        editPlant27BananaController
                .numberOfWinglessColoniesLeafSheathPlant27.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant27
                .toString();
        editPlant27BananaController
                .numberOfWingedColoniesLeafSheathPlant27.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant27.toString();
        editPlant27BananaController.numberOfWinglessColoniesNeckPlant27.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant27.toString();
        editPlant27BananaController.numberOfWingedColoniesNeckPlant27.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant27.toString();
        editPlant27BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant27.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant27
                .toString();
        editPlant27BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant27.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant27
                .toString();
        editPlant27BananaController.selectedOptionCMVPlant27.value =
            editSurveyBanana.selectedOptionCMVPlant27;
        editPlant27BananaController.selectedOptionBSVPlant27.value =
            editSurveyBanana.selectedOptionBSVPlant27;
        editPlant27BananaController.selectedOptionBXWPlant27.value =
            editSurveyBanana.selectedOptionBXWPlant27;
        editPlant27BananaController.selectedOptionSigatokaPlant27.value =
            editSurveyBanana.selectedOptionSigatokaPlant27;
        editPlant27BananaController.selectedOptionFusariumWiltPlant27.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant27;
        editPlant27BananaController.sampleCollectedPlant27Controller.text =
            editSurveyBanana.sampleCollectedPlant27Controller;
        editImagePickerPlant27Controller.editSelectedImagePlant27Path.value =
            editSurveyBanana.selectedImagePlant27Path;
        editImagePickerPlant27Controller.editSelectedImagePlant27Size.value =
            editSurveyBanana.selectedImagePlant27Size;

        //Plant28
        editPlant28BananaController.totalSuckerNumberPlant28Controller.text =
            editSurveyBanana.totalSuckerNumberPlant28Controller.toString();
        editPlant28BananaController.surveyedSuckerPlant28Controller.text =
            editSurveyBanana.surveyedSuckerPlant28Controller.toString();
        editPlant28BananaController.selectedOptionDiseaseStatePlant28.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant28;
        editPlant28BananaController.no_symptomsPlant28.value =
            editSurveyBanana.no_symptomsPlant28.toLowerCase() == 'true';
        editPlant28BananaController.bunchingPlant28.value =
            editSurveyBanana.bunchingPlant28.toLowerCase() == 'true';
        editPlant28BananaController.dotDashSymptomsOnLeavesPlant28.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant28.toLowerCase() ==
                'true';
        editPlant28BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked
                    .toLowerCase() ==
                'true';
        editPlant28BananaController.selectedOptionSeverityScorePlant28.value =
            editSurveyBanana.selectedOptionSeverityScorePlant28;
        editPlant28BananaController.selectedOptionVarietyPlant28.value =
            editSurveyBanana.selectedOptionVarietyPlant28;
        editPlant28BananaController.localVarietyOtherPlant28Controller.text =
            editSurveyBanana.localVarietyOtherPlant28Controller;

        editPlant28BananaController
                .numberOfWinglessColoniesLeafSheathPlant28.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant28
                .toString();
        editPlant28BananaController
                .numberOfWingedColoniesLeafSheathPlant28.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant28.toString();
        editPlant28BananaController.numberOfWinglessColoniesNeckPlant28.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant28.toString();
        editPlant28BananaController.numberOfWingedColoniesNeckPlant28.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant28.toString();
        editPlant28BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant28.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant28
                .toString();
        editPlant28BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant28.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant28
                .toString();
        editPlant28BananaController.selectedOptionCMVPlant28.value =
            editSurveyBanana.selectedOptionCMVPlant28;
        editPlant28BananaController.selectedOptionBSVPlant28.value =
            editSurveyBanana.selectedOptionBSVPlant28;
        editPlant28BananaController.selectedOptionBXWPlant28.value =
            editSurveyBanana.selectedOptionBXWPlant28;
        editPlant28BananaController.selectedOptionSigatokaPlant28.value =
            editSurveyBanana.selectedOptionSigatokaPlant28;
        editPlant28BananaController.selectedOptionFusariumWiltPlant28.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant28;
        editPlant28BananaController.sampleCollectedPlant28Controller.text =
            editSurveyBanana.sampleCollectedPlant28Controller;
        editImagePickerPlant28Controller.editSelectedImagePlant28Path.value =
            editSurveyBanana.selectedImagePlant28Path;
        editImagePickerPlant28Controller.editSelectedImagePlant28Size.value =
            editSurveyBanana.selectedImagePlant28Size;

        //Plant29
        editPlant29BananaController.totalSuckerNumberPlant29Controller.text =
            editSurveyBanana.totalSuckerNumberPlant29Controller.toString();
        editPlant29BananaController.surveyedSuckerPlant29Controller.text =
            editSurveyBanana.surveyedSuckerPlant29Controller.toString();
        editPlant29BananaController.selectedOptionDiseaseStatePlant29.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant29;
        editPlant29BananaController.no_symptomsPlant29.value =
            editSurveyBanana.no_symptomsPlant29.toLowerCase() == 'true';
        editPlant29BananaController.bunchingPlant29.value =
            editSurveyBanana.bunchingPlant29.toLowerCase() == 'true';
        editPlant29BananaController.dotDashSymptomsOnLeavesPlant29.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant29.toLowerCase() ==
                'true';
        editPlant29BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked
                    .toLowerCase() ==
                'true';
        editPlant29BananaController.selectedOptionSeverityScorePlant29.value =
            editSurveyBanana.selectedOptionSeverityScorePlant29;
        editPlant29BananaController.selectedOptionVarietyPlant29.value =
            editSurveyBanana.selectedOptionVarietyPlant29;
        editPlant29BananaController.localVarietyOtherPlant29Controller.text =
            editSurveyBanana.localVarietyOtherPlant29Controller;

        editPlant29BananaController
                .numberOfWinglessColoniesLeafSheathPlant29.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant29
                .toString();
        editPlant29BananaController
                .numberOfWingedColoniesLeafSheathPlant29.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant29.toString();
        editPlant29BananaController.numberOfWinglessColoniesNeckPlant29.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant29.toString();
        editPlant29BananaController.numberOfWingedColoniesNeckPlant29.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant29.toString();
        editPlant29BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant29.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant29
                .toString();
        editPlant29BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant29.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant29
                .toString();
        editPlant29BananaController.selectedOptionCMVPlant29.value =
            editSurveyBanana.selectedOptionCMVPlant29;
        editPlant29BananaController.selectedOptionBSVPlant29.value =
            editSurveyBanana.selectedOptionBSVPlant29;
        editPlant29BananaController.selectedOptionBXWPlant29.value =
            editSurveyBanana.selectedOptionBXWPlant29;
        editPlant29BananaController.selectedOptionSigatokaPlant29.value =
            editSurveyBanana.selectedOptionSigatokaPlant29;
        editPlant29BananaController.selectedOptionFusariumWiltPlant29.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant29;
        editPlant29BananaController.sampleCollectedPlant29Controller.text =
            editSurveyBanana.sampleCollectedPlant29Controller;
        editImagePickerPlant29Controller.editSelectedImagePlant29Path.value =
            editSurveyBanana.selectedImagePlant29Path;
        editImagePickerPlant29Controller.editSelectedImagePlant29Size.value =
            editSurveyBanana.selectedImagePlant29Size;

        //Plant30
        editPlant30BananaController.totalSuckerNumberPlant30Controller.text =
            editSurveyBanana.totalSuckerNumberPlant30Controller.toString();
        editPlant30BananaController.surveyedSuckerPlant30Controller.text =
            editSurveyBanana.surveyedSuckerPlant30Controller.toString();
        editPlant30BananaController.selectedOptionDiseaseStatePlant30.value =
            editSurveyBanana.selectedOptionDiseaseStatePlant30;
        editPlant30BananaController.no_symptomsPlant30.value =
            editSurveyBanana.no_symptomsPlant30.toLowerCase() == 'true';
        editPlant30BananaController.bunchingPlant30.value =
            editSurveyBanana.bunchingPlant30.toLowerCase() == 'true';
        editPlant30BananaController.dotDashSymptomsOnLeavesPlant30.value =
            editSurveyBanana.dotDashSymptomsOnLeavesPlant30.toLowerCase() ==
                'true';
        editPlant30BananaController
                .dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked.value =
            editSurveyBanana.dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked
                    .toLowerCase() ==
                'true';
        editPlant30BananaController.selectedOptionSeverityScorePlant30.value =
            editSurveyBanana.selectedOptionSeverityScorePlant30;
        editPlant30BananaController.selectedOptionVarietyPlant30.value =
            editSurveyBanana.selectedOptionVarietyPlant30;
        editPlant30BananaController.localVarietyOtherPlant30Controller.text =
            editSurveyBanana.localVarietyOtherPlant30Controller;

        editPlant30BananaController
                .numberOfWinglessColoniesLeafSheathPlant30.text =
            editSurveyBanana.numberOfWinglessColoniesLeafSheathPlant30
                .toString();
        editPlant30BananaController
                .numberOfWingedColoniesLeafSheathPlant30.text =
            editSurveyBanana.numberOfWingedColoniesLeafSheathPlant30.toString();
        editPlant30BananaController.numberOfWinglessColoniesNeckPlant30.text =
            editSurveyBanana.numberOfWinglessColoniesNeckPlant30.toString();
        editPlant30BananaController.numberOfWingedColoniesNeckPlant30.text =
            editSurveyBanana.numberOfWingedColoniesNeckPlant30.toString();
        editPlant30BananaController
                .numberOfWinglessColoniesBaseOfPseudostemPlant30.text =
            editSurveyBanana.numberOfWinglessColoniesBaseOfPseudostemPlant30
                .toString();
        editPlant30BananaController
                .numberOfWingedColoniesBaseOfPseudostemPlant30.text =
            editSurveyBanana.numberOfWingedColoniesBaseOfPseudostemPlant30
                .toString();
        editPlant30BananaController.selectedOptionCMVPlant30.value =
            editSurveyBanana.selectedOptionCMVPlant30;
        editPlant30BananaController.selectedOptionBSVPlant30.value =
            editSurveyBanana.selectedOptionBSVPlant30;
        editPlant30BananaController.selectedOptionBXWPlant30.value =
            editSurveyBanana.selectedOptionBXWPlant30;
        editPlant30BananaController.selectedOptionSigatokaPlant30.value =
            editSurveyBanana.selectedOptionSigatokaPlant30;
        editPlant30BananaController.selectedOptionFusariumWiltPlant30.value =
            editSurveyBanana.selectedOptionFusariumWiltPlant30;
        editPlant30BananaController.sampleCollectedPlant30Controller.text =
            editSurveyBanana.sampleCollectedPlant30Controller;
        editImagePickerPlant30Controller.editSelectedImagePlant30Path.value =
            editSurveyBanana.selectedImagePlant30Path;
        editImagePickerPlant30Controller.editSelectedImagePlant30Size.value =
            editSurveyBanana.selectedImagePlant30Size;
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
    // Simulate a network request or form submission delay
    await Future.delayed(Duration(seconds: 2));

    SurveyBananaModel newSurveyBanana = SurveyBananaModel(
      // InfoGeneral
      user_id: int.tryParse(
              editGeneralInformationBananaController.userIdController.text) ??
          0,
      crop_id: 2,
      disease_id: 2,
      isSynced: false,
      tmController: editGeneralInformationBananaController.tmController.text,
      lfssController:
          editGeneralInformationBananaController.lfssController.text,
      lfsfController:
          editGeneralInformationBananaController.lfsfController.text,
      dciController: editGeneralInformationBananaController.dciController.text,
      fnController: editGeneralInformationBananaController.fnController.text,
      formattedDatePage1:
          editGeneralInformationBananaController.formattedDatePage1,
      formattedTime: editGeneralInformationBananaController.formattedTime,
      spaGPSAutoController:
          editGeneralInformationBananaController.spaGPSAutoController.value,
      latGPSAutoController:
          editGeneralInformationBananaController.latGPSAutoController.value,
      longGPSAutoController:
          editGeneralInformationBananaController.longGPSAutoController.value,
      altGPSAutoController:
          editGeneralInformationBananaController.altGPSAutoController.value,
      accGPSAutoController:
          editGeneralInformationBananaController.accGPSAutoController.value,
      selectedOptionNorthSouth:
          editGeneralInformationBananaController.selectedOptionNorthSouth.value,
      dlaController: editGeneralInformationBananaController.dlaController.text,
      selectedOptionEastWest:
          editGeneralInformationBananaController.selectedOptionEastWest.value,
      dloController: editGeneralInformationBananaController.dloController.text,
      selectedInstitution:
          editGeneralInformationBananaController.selectedInstitution.value,
      selectedCountry:
          editGeneralInformationBananaController.selectedCountry.value,
      selectedRegion:
          editGeneralInformationBananaController.selectedRegion.value,
      selectedDistrict:
          editGeneralInformationBananaController.selectedDistrict.value,
      locationVillageController:
          editGeneralInformationBananaController.locationVillageController.text,
      agroZone: editGeneralInformationBananaController.agroZone.value ?? 0,
      falGPSController:
          editGeneralInformationBananaController.falGPSController.text,
      dtslfsController:
          editGeneralInformationBananaController.dtslfsController.text,
      ncfpslfsController:
          editGeneralInformationBananaController.ncfpslfsController.text,
      cropAgeController:
          editGeneralInformationBananaController.cropAgeController.text,
      interWithinFieldController: editGeneralInformationBananaController
          .interWithinFieldController.text,
      cropAroundFieldController:
          editGeneralInformationBananaController.cropAroundFieldController.text,
      managedUnmanaged:
          editGeneralInformationBananaController.managedUnmanaged.value ?? 0,
      weediness: editGeneralInformationBananaController.weediness.value ?? 0,
      productionType:
          editGeneralInformationBananaController.productionType.value,
      otherProductionTypeController: editGeneralInformationBananaController
          .otherProductionTypeController.text,
      afsController: editGeneralInformationBananaController.afsController.text,
      selectedFieldAreaUnit:
          editGeneralInformationBananaController.selectedFieldAreaUnit.value,
      imageFarmPath:
          editImagePickerFarmController.editSelectedImageFarmPath.value,
      imageFarmSize:
          editImagePickerFarmController.editSelectedImageFarmSize.value,

      //Plant 01
      totalSuckerNumberPlant1Controller: double.tryParse(
                  editPlant1BananaController
                      .totalSuckerNumberPlant1Controller.text
                      .replaceAll(',', '.')
                      .trim())
              ?.toInt() ??
          0,
      surveyedSuckerPlant1Controller: double.tryParse(editPlant1BananaController
                  .surveyedSuckerPlant1Controller.text
                  .replaceAll(',', '.')
                  .trim())
              ?.toInt() ??
          0,

      selectedOptionDiseaseStatePlant1:
          editPlant1BananaController.selectedOptionDiseaseStatePlant1.value ??
              '',
      no_symptomsPlant1:
          (editPlant1BananaController.no_symptomsPlant1.value).toString(),
      bunchingPlant1:
          (editPlant1BananaController.bunchingPlant1.value).toString(),
      dotDashSymptomsOnLeavesPlant1:
          (editPlant1BananaController.dotDashSymptomsOnLeavesPlant1.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked:
          (editPlant1BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant1:
          editPlant1BananaController.selectedOptionSeverityScorePlant1.value ??
              '',
      selectedOptionVarietyPlant1:
          editPlant1BananaController.selectedOptionVarietyPlant1.value ?? '',
      localVarietyOtherPlant1Controller:
          editPlant1BananaController.localVarietyOtherPlant1Controller.text,
      selectedImagePlant1Path:
          editImagePickerPlant1Controller.editSelectedImagePlant1Path.value,
      selectedImagePlant1Size:
          editImagePickerPlant1Controller.editSelectedImagePlant1Size.value,
      numberOfWinglessColoniesLeafSheathPlant1: int.tryParse(
              editPlant1BananaController
                  .numberOfWinglessColoniesLeafSheathPlant1.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant1: int.tryParse(
              editPlant1BananaController
                  .numberOfWingedColoniesLeafSheathPlant1.text) ??
          0,
      numberOfWinglessColoniesNeckPlant1: int.tryParse(
              editPlant1BananaController
                  .numberOfWinglessColoniesNeckPlant1.text) ??
          0,
      numberOfWingedColoniesNeckPlant1: int.tryParse(editPlant1BananaController
              .numberOfWingedColoniesNeckPlant1.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant1: int.tryParse(
              editPlant1BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant1.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant1: int.tryParse(
              editPlant1BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant1.text) ??
          0,
      selectedOptionCMVPlant1:
          editPlant1BananaController.selectedOptionCMVPlant1.value ?? "",
      selectedOptionBSVPlant1:
          editPlant1BananaController.selectedOptionBSVPlant1.value ?? "",
      selectedOptionBXWPlant1:
          editPlant1BananaController.selectedOptionBXWPlant1.value ?? "",
      selectedOptionSigatokaPlant1:
          editPlant1BananaController.selectedOptionSigatokaPlant1.value ?? "",
      selectedOptionFusariumWiltPlant1:
          editPlant1BananaController.selectedOptionFusariumWiltPlant1.value ??
              "",
      sampleCollectedPlant1Controller:
          editPlant1BananaController.sampleCollectedPlant1Controller.text,

      //Plant 02
      totalSuckerNumberPlant2Controller: int.tryParse(editPlant2BananaController
              .totalSuckerNumberPlant2Controller.text) ??
          0,
      surveyedSuckerPlant2Controller: int.tryParse(
              editPlant2BananaController.surveyedSuckerPlant2Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant2:
          editPlant2BananaController.selectedOptionDiseaseStatePlant2.value ??
              '',
      no_symptomsPlant2:
          (editPlant2BananaController.no_symptomsPlant2.value).toString(),
      bunchingPlant2:
          (editPlant2BananaController.bunchingPlant2.value).toString(),
      dotDashSymptomsOnLeavesPlant2:
          (editPlant2BananaController.dotDashSymptomsOnLeavesPlant2.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked:
          (editPlant2BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant2:
          editPlant2BananaController.selectedOptionSeverityScorePlant2.value ??
              '',
      selectedOptionVarietyPlant2:
          editPlant2BananaController.selectedOptionVarietyPlant2.value ?? '',
      localVarietyOtherPlant2Controller:
          editPlant2BananaController.localVarietyOtherPlant2Controller.text,
      selectedImagePlant2Path:
          editImagePickerPlant2Controller.editSelectedImagePlant2Path.value,
      selectedImagePlant2Size:
          editImagePickerPlant2Controller.editSelectedImagePlant2Size.value,
      numberOfWinglessColoniesLeafSheathPlant2: int.tryParse(
              editPlant2BananaController
                  .numberOfWinglessColoniesLeafSheathPlant2.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant2: int.tryParse(
              editPlant2BananaController
                  .numberOfWingedColoniesLeafSheathPlant2.text) ??
          0,
      numberOfWinglessColoniesNeckPlant2: int.tryParse(
              editPlant2BananaController
                  .numberOfWinglessColoniesNeckPlant2.text) ??
          0,
      numberOfWingedColoniesNeckPlant2: int.tryParse(editPlant2BananaController
              .numberOfWingedColoniesNeckPlant2.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant2: int.tryParse(
              editPlant2BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant2.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant2: int.tryParse(
              editPlant2BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant2.text) ??
          0,
      selectedOptionCMVPlant2:
          editPlant2BananaController.selectedOptionCMVPlant2.value ?? "",
      selectedOptionBSVPlant2:
          editPlant2BananaController.selectedOptionBSVPlant2.value ?? "",
      selectedOptionBXWPlant2:
          editPlant2BananaController.selectedOptionBXWPlant2.value ?? "",
      selectedOptionSigatokaPlant2:
          editPlant2BananaController.selectedOptionSigatokaPlant2.value ?? "",
      selectedOptionFusariumWiltPlant2:
          editPlant2BananaController.selectedOptionFusariumWiltPlant2.value ??
              "",
      sampleCollectedPlant2Controller:
          editPlant2BananaController.sampleCollectedPlant2Controller.text,

      //Plant 03
      totalSuckerNumberPlant3Controller: int.tryParse(editPlant3BananaController
              .totalSuckerNumberPlant3Controller.text) ??
          0,
      surveyedSuckerPlant3Controller: int.tryParse(
              editPlant3BananaController.surveyedSuckerPlant3Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant3:
          editPlant3BananaController.selectedOptionDiseaseStatePlant3.value ??
              '',
      no_symptomsPlant3:
          (editPlant3BananaController.no_symptomsPlant3.value).toString(),
      bunchingPlant3:
          (editPlant3BananaController.bunchingPlant3.value).toString(),
      dotDashSymptomsOnLeavesPlant3:
          (editPlant3BananaController.dotDashSymptomsOnLeavesPlant3.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked:
          (editPlant3BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant3:
          editPlant3BananaController.selectedOptionSeverityScorePlant3.value ??
              '',
      selectedOptionVarietyPlant3:
          editPlant3BananaController.selectedOptionVarietyPlant3.value ?? '',
      localVarietyOtherPlant3Controller:
          editPlant3BananaController.localVarietyOtherPlant3Controller.text,
      selectedImagePlant3Path:
          editImagePickerPlant3Controller.editSelectedImagePlant3Path.value,
      selectedImagePlant3Size:
          editImagePickerPlant3Controller.editSelectedImagePlant3Size.value,
      numberOfWinglessColoniesLeafSheathPlant3: int.tryParse(
              editPlant3BananaController
                  .numberOfWinglessColoniesLeafSheathPlant3.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant3: int.tryParse(
              editPlant3BananaController
                  .numberOfWingedColoniesLeafSheathPlant3.text) ??
          0,
      numberOfWinglessColoniesNeckPlant3: int.tryParse(
              editPlant3BananaController
                  .numberOfWinglessColoniesNeckPlant3.text) ??
          0,
      numberOfWingedColoniesNeckPlant3: int.tryParse(editPlant3BananaController
              .numberOfWingedColoniesNeckPlant3.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant3: int.tryParse(
              editPlant3BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant3.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant3: int.tryParse(
              editPlant3BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant3.text) ??
          0,
      selectedOptionCMVPlant3:
          editPlant3BananaController.selectedOptionCMVPlant3.value ?? "",
      selectedOptionBSVPlant3:
          editPlant3BananaController.selectedOptionBSVPlant3.value ?? "",
      selectedOptionBXWPlant3:
          editPlant3BananaController.selectedOptionBXWPlant3.value ?? "",
      selectedOptionSigatokaPlant3:
          editPlant3BananaController.selectedOptionSigatokaPlant3.value ?? "",
      selectedOptionFusariumWiltPlant3:
          editPlant3BananaController.selectedOptionFusariumWiltPlant3.value ??
              "",
      sampleCollectedPlant3Controller:
          editPlant3BananaController.sampleCollectedPlant3Controller.text,

      //Plant 04
      totalSuckerNumberPlant4Controller: int.tryParse(editPlant4BananaController
              .totalSuckerNumberPlant4Controller.text) ??
          0,
      surveyedSuckerPlant4Controller: int.tryParse(
              editPlant4BananaController.surveyedSuckerPlant4Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant4:
          editPlant4BananaController.selectedOptionDiseaseStatePlant4.value ??
              '',
      no_symptomsPlant4:
          (editPlant4BananaController.no_symptomsPlant4.value).toString(),
      bunchingPlant4:
          (editPlant4BananaController.bunchingPlant4.value).toString(),
      dotDashSymptomsOnLeavesPlant4:
          (editPlant4BananaController.dotDashSymptomsOnLeavesPlant4.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked:
          (editPlant4BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant4:
          editPlant4BananaController.selectedOptionSeverityScorePlant4.value ??
              '',
      selectedOptionVarietyPlant4:
          editPlant4BananaController.selectedOptionVarietyPlant4.value ?? '',
      localVarietyOtherPlant4Controller:
          editPlant4BananaController.localVarietyOtherPlant4Controller.text,
      selectedImagePlant4Path:
          editImagePickerPlant4Controller.editSelectedImagePlant4Path.value,
      selectedImagePlant4Size:
          editImagePickerPlant4Controller.editSelectedImagePlant4Size.value,
      numberOfWinglessColoniesLeafSheathPlant4: int.tryParse(
              editPlant4BananaController
                  .numberOfWinglessColoniesLeafSheathPlant4.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant4: int.tryParse(
              editPlant4BananaController
                  .numberOfWingedColoniesLeafSheathPlant4.text) ??
          0,
      numberOfWinglessColoniesNeckPlant4: int.tryParse(
              editPlant4BananaController
                  .numberOfWinglessColoniesNeckPlant4.text) ??
          0,
      numberOfWingedColoniesNeckPlant4: int.tryParse(editPlant4BananaController
              .numberOfWingedColoniesNeckPlant4.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant4: int.tryParse(
              editPlant4BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant4.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant4: int.tryParse(
              editPlant4BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant4.text) ??
          0,
      selectedOptionCMVPlant4:
          editPlant4BananaController.selectedOptionCMVPlant4.value ?? "",
      selectedOptionBSVPlant4:
          editPlant4BananaController.selectedOptionBSVPlant4.value ?? "",
      selectedOptionBXWPlant4:
          editPlant4BananaController.selectedOptionBXWPlant4.value ?? "",
      selectedOptionSigatokaPlant4:
          editPlant4BananaController.selectedOptionSigatokaPlant4.value ?? "",
      selectedOptionFusariumWiltPlant4:
          editPlant4BananaController.selectedOptionFusariumWiltPlant4.value ??
              "",
      sampleCollectedPlant4Controller:
          editPlant4BananaController.sampleCollectedPlant4Controller.text,

      //Plant 05
      totalSuckerNumberPlant5Controller: int.tryParse(editPlant5BananaController
              .totalSuckerNumberPlant5Controller.text) ??
          0,
      surveyedSuckerPlant5Controller: int.tryParse(
              editPlant5BananaController.surveyedSuckerPlant5Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant5:
          editPlant5BananaController.selectedOptionDiseaseStatePlant5.value ??
              '',
      no_symptomsPlant5:
          (editPlant5BananaController.no_symptomsPlant5.value).toString(),
      bunchingPlant5:
          (editPlant5BananaController.bunchingPlant5.value).toString(),
      dotDashSymptomsOnLeavesPlant5:
          (editPlant5BananaController.dotDashSymptomsOnLeavesPlant5.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked:
          (editPlant5BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant5:
          editPlant5BananaController.selectedOptionSeverityScorePlant5.value ??
              '',
      selectedOptionVarietyPlant5:
          editPlant5BananaController.selectedOptionVarietyPlant5.value ?? '',
      localVarietyOtherPlant5Controller:
          editPlant5BananaController.localVarietyOtherPlant5Controller.text,
      selectedImagePlant5Path:
          editImagePickerPlant5Controller.editSelectedImagePlant5Path.value,
      selectedImagePlant5Size:
          editImagePickerPlant5Controller.editSelectedImagePlant5Size.value,
      numberOfWinglessColoniesLeafSheathPlant5: int.tryParse(
              editPlant5BananaController
                  .numberOfWinglessColoniesLeafSheathPlant5.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant5: int.tryParse(
              editPlant5BananaController
                  .numberOfWingedColoniesLeafSheathPlant5.text) ??
          0,
      numberOfWinglessColoniesNeckPlant5: int.tryParse(
              editPlant5BananaController
                  .numberOfWinglessColoniesNeckPlant5.text) ??
          0,
      numberOfWingedColoniesNeckPlant5: int.tryParse(editPlant5BananaController
              .numberOfWingedColoniesNeckPlant5.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant5: int.tryParse(
              editPlant5BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant5.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant5: int.tryParse(
              editPlant5BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant5.text) ??
          0,
      selectedOptionCMVPlant5:
          editPlant5BananaController.selectedOptionCMVPlant5.value ?? "",
      selectedOptionBSVPlant5:
          editPlant5BananaController.selectedOptionBSVPlant5.value ?? "",
      selectedOptionBXWPlant5:
          editPlant5BananaController.selectedOptionBXWPlant5.value ?? "",
      selectedOptionSigatokaPlant5:
          editPlant5BananaController.selectedOptionSigatokaPlant5.value ?? "",
      selectedOptionFusariumWiltPlant5:
          editPlant5BananaController.selectedOptionFusariumWiltPlant5.value ??
              "",
      sampleCollectedPlant5Controller:
          editPlant5BananaController.sampleCollectedPlant5Controller.text,

      //Plant 06
      totalSuckerNumberPlant6Controller: int.tryParse(editPlant6BananaController
              .totalSuckerNumberPlant6Controller.text) ??
          0,
      surveyedSuckerPlant6Controller: int.tryParse(
              editPlant6BananaController.surveyedSuckerPlant6Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant6:
          editPlant6BananaController.selectedOptionDiseaseStatePlant6.value ??
              '',
      no_symptomsPlant6:
          (editPlant6BananaController.no_symptomsPlant6.value).toString(),
      bunchingPlant6:
          (editPlant6BananaController.bunchingPlant6.value).toString(),
      dotDashSymptomsOnLeavesPlant6:
          (editPlant6BananaController.dotDashSymptomsOnLeavesPlant6.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked:
          (editPlant6BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant6:
          editPlant6BananaController.selectedOptionSeverityScorePlant6.value ??
              '',
      selectedOptionVarietyPlant6:
          editPlant6BananaController.selectedOptionVarietyPlant6.value ?? '',
      localVarietyOtherPlant6Controller:
          editPlant6BananaController.localVarietyOtherPlant6Controller.text,
      selectedImagePlant6Path:
          editImagePickerPlant6Controller.editSelectedImagePlant6Path.value,
      selectedImagePlant6Size:
          editImagePickerPlant6Controller.editSelectedImagePlant6Size.value,
      numberOfWinglessColoniesLeafSheathPlant6: int.tryParse(
              editPlant6BananaController
                  .numberOfWinglessColoniesLeafSheathPlant6.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant6: int.tryParse(
              editPlant6BananaController
                  .numberOfWingedColoniesLeafSheathPlant6.text) ??
          0,
      numberOfWinglessColoniesNeckPlant6: int.tryParse(
              editPlant6BananaController
                  .numberOfWinglessColoniesNeckPlant6.text) ??
          0,
      numberOfWingedColoniesNeckPlant6: int.tryParse(editPlant6BananaController
              .numberOfWingedColoniesNeckPlant6.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant6: int.tryParse(
              editPlant6BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant6.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant6: int.tryParse(
              editPlant6BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant6.text) ??
          0,
      selectedOptionCMVPlant6:
          editPlant6BananaController.selectedOptionCMVPlant6.value ?? "",
      selectedOptionBSVPlant6:
          editPlant6BananaController.selectedOptionBSVPlant6.value ?? "",
      selectedOptionBXWPlant6:
          editPlant6BananaController.selectedOptionBXWPlant6.value ?? "",
      selectedOptionSigatokaPlant6:
          editPlant6BananaController.selectedOptionSigatokaPlant6.value ?? "",
      selectedOptionFusariumWiltPlant6:
          editPlant6BananaController.selectedOptionFusariumWiltPlant6.value ??
              "",
      sampleCollectedPlant6Controller:
          editPlant6BananaController.sampleCollectedPlant6Controller.text,

      //Plant 07
      totalSuckerNumberPlant7Controller: int.tryParse(editPlant7BananaController
              .totalSuckerNumberPlant7Controller.text) ??
          0,
      surveyedSuckerPlant7Controller: int.tryParse(
              editPlant7BananaController.surveyedSuckerPlant7Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant7:
          editPlant7BananaController.selectedOptionDiseaseStatePlant7.value ??
              '',
      no_symptomsPlant7:
          (editPlant7BananaController.no_symptomsPlant7.value).toString(),
      bunchingPlant7:
          (editPlant7BananaController.bunchingPlant7.value).toString(),
      dotDashSymptomsOnLeavesPlant7:
          (editPlant7BananaController.dotDashSymptomsOnLeavesPlant7.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked:
          (editPlant7BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant7:
          editPlant7BananaController.selectedOptionSeverityScorePlant7.value ??
              '',
      selectedOptionVarietyPlant7:
          editPlant7BananaController.selectedOptionVarietyPlant7.value ?? '',
      localVarietyOtherPlant7Controller:
          editPlant7BananaController.localVarietyOtherPlant7Controller.text,
      selectedImagePlant7Path:
          editImagePickerPlant7Controller.editSelectedImagePlant7Path.value,
      selectedImagePlant7Size:
          editImagePickerPlant7Controller.editSelectedImagePlant7Size.value,
      numberOfWinglessColoniesLeafSheathPlant7: int.tryParse(
              editPlant7BananaController
                  .numberOfWinglessColoniesLeafSheathPlant7.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant7: int.tryParse(
              editPlant7BananaController
                  .numberOfWingedColoniesLeafSheathPlant7.text) ??
          0,
      numberOfWinglessColoniesNeckPlant7: int.tryParse(
              editPlant7BananaController
                  .numberOfWinglessColoniesNeckPlant7.text) ??
          0,
      numberOfWingedColoniesNeckPlant7: int.tryParse(editPlant7BananaController
              .numberOfWingedColoniesNeckPlant7.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant7: int.tryParse(
              editPlant7BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant7.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant7: int.tryParse(
              editPlant7BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant7.text) ??
          0,
      selectedOptionCMVPlant7:
          editPlant7BananaController.selectedOptionCMVPlant7.value ?? "",
      selectedOptionBSVPlant7:
          editPlant7BananaController.selectedOptionBSVPlant7.value ?? "",
      selectedOptionBXWPlant7:
          editPlant7BananaController.selectedOptionBXWPlant7.value ?? "",
      selectedOptionSigatokaPlant7:
          editPlant7BananaController.selectedOptionSigatokaPlant7.value ?? "",
      selectedOptionFusariumWiltPlant7:
          editPlant7BananaController.selectedOptionFusariumWiltPlant7.value ??
              "",
      sampleCollectedPlant7Controller:
          editPlant7BananaController.sampleCollectedPlant7Controller.text,

      //Plant 08
      totalSuckerNumberPlant8Controller: int.tryParse(editPlant8BananaController
              .totalSuckerNumberPlant8Controller.text) ??
          0,
      surveyedSuckerPlant8Controller: int.tryParse(
              editPlant8BananaController.surveyedSuckerPlant8Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant8:
          editPlant8BananaController.selectedOptionDiseaseStatePlant8.value ??
              '',
      no_symptomsPlant8:
          (editPlant8BananaController.no_symptomsPlant8.value).toString(),
      bunchingPlant8:
          (editPlant8BananaController.bunchingPlant8.value).toString(),
      dotDashSymptomsOnLeavesPlant8:
          (editPlant8BananaController.dotDashSymptomsOnLeavesPlant8.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked:
          (editPlant8BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant8:
          editPlant8BananaController.selectedOptionSeverityScorePlant8.value ??
              '',
      selectedOptionVarietyPlant8:
          editPlant8BananaController.selectedOptionVarietyPlant8.value ?? '',
      localVarietyOtherPlant8Controller:
          editPlant8BananaController.localVarietyOtherPlant8Controller.text,
      selectedImagePlant8Path:
          editImagePickerPlant8Controller.editSelectedImagePlant8Path.value,
      selectedImagePlant8Size:
          editImagePickerPlant8Controller.editSelectedImagePlant8Size.value,
      numberOfWinglessColoniesLeafSheathPlant8: int.tryParse(
              editPlant8BananaController
                  .numberOfWinglessColoniesLeafSheathPlant8.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant8: int.tryParse(
              editPlant8BananaController
                  .numberOfWingedColoniesLeafSheathPlant8.text) ??
          0,
      numberOfWinglessColoniesNeckPlant8: int.tryParse(
              editPlant8BananaController
                  .numberOfWinglessColoniesNeckPlant8.text) ??
          0,
      numberOfWingedColoniesNeckPlant8: int.tryParse(editPlant8BananaController
              .numberOfWingedColoniesNeckPlant8.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant8: int.tryParse(
              editPlant8BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant8.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant8: int.tryParse(
              editPlant8BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant8.text) ??
          0,
      selectedOptionCMVPlant8:
          editPlant8BananaController.selectedOptionCMVPlant8.value ?? "",
      selectedOptionBSVPlant8:
          editPlant8BananaController.selectedOptionBSVPlant8.value ?? "",
      selectedOptionBXWPlant8:
          editPlant8BananaController.selectedOptionBXWPlant8.value ?? "",
      selectedOptionSigatokaPlant8:
          editPlant8BananaController.selectedOptionSigatokaPlant8.value ?? "",
      selectedOptionFusariumWiltPlant8:
          editPlant8BananaController.selectedOptionFusariumWiltPlant8.value ??
              "",
      sampleCollectedPlant8Controller:
          editPlant8BananaController.sampleCollectedPlant8Controller.text,

      //Plant 09
      totalSuckerNumberPlant9Controller: int.tryParse(editPlant9BananaController
              .totalSuckerNumberPlant9Controller.text) ??
          0,
      surveyedSuckerPlant9Controller: int.tryParse(
              editPlant9BananaController.surveyedSuckerPlant9Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant9:
          editPlant9BananaController.selectedOptionDiseaseStatePlant9.value ??
              '',
      no_symptomsPlant9:
          (editPlant9BananaController.no_symptomsPlant9.value).toString(),
      bunchingPlant9:
          (editPlant9BananaController.bunchingPlant9.value).toString(),
      dotDashSymptomsOnLeavesPlant9:
          (editPlant9BananaController.dotDashSymptomsOnLeavesPlant9.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked:
          (editPlant9BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant9:
          editPlant9BananaController.selectedOptionSeverityScorePlant9.value ??
              '',
      selectedOptionVarietyPlant9:
          editPlant9BananaController.selectedOptionVarietyPlant9.value ?? '',
      localVarietyOtherPlant9Controller:
          editPlant9BananaController.localVarietyOtherPlant9Controller.text,
      selectedImagePlant9Path:
          editImagePickerPlant9Controller.editSelectedImagePlant9Path.value,
      selectedImagePlant9Size:
          editImagePickerPlant9Controller.editSelectedImagePlant9Size.value,
      numberOfWinglessColoniesLeafSheathPlant9: int.tryParse(
              editPlant9BananaController
                  .numberOfWinglessColoniesLeafSheathPlant9.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant9: int.tryParse(
              editPlant9BananaController
                  .numberOfWingedColoniesLeafSheathPlant9.text) ??
          0,
      numberOfWinglessColoniesNeckPlant9: int.tryParse(
              editPlant9BananaController
                  .numberOfWinglessColoniesNeckPlant9.text) ??
          0,
      numberOfWingedColoniesNeckPlant9: int.tryParse(editPlant9BananaController
              .numberOfWingedColoniesNeckPlant9.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant9: int.tryParse(
              editPlant9BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant9.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant9: int.tryParse(
              editPlant9BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant9.text) ??
          0,
      selectedOptionCMVPlant9:
          editPlant9BananaController.selectedOptionCMVPlant9.value ?? "",
      selectedOptionBSVPlant9:
          editPlant9BananaController.selectedOptionBSVPlant9.value ?? "",
      selectedOptionBXWPlant9:
          editPlant9BananaController.selectedOptionBXWPlant9.value ?? "",
      selectedOptionSigatokaPlant9:
          editPlant9BananaController.selectedOptionSigatokaPlant9.value ?? "",
      selectedOptionFusariumWiltPlant9:
          editPlant9BananaController.selectedOptionFusariumWiltPlant9.value ??
              "",
      sampleCollectedPlant9Controller:
          editPlant9BananaController.sampleCollectedPlant9Controller.text,

      //Plant 10
      totalSuckerNumberPlant10Controller: int.tryParse(
              editPlant10BananaController
                  .totalSuckerNumberPlant10Controller.text) ??
          0,
      surveyedSuckerPlant10Controller: int.tryParse(editPlant10BananaController
              .surveyedSuckerPlant10Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant10:
          editPlant10BananaController.selectedOptionDiseaseStatePlant10.value ??
              '',
      no_symptomsPlant10:
          (editPlant10BananaController.no_symptomsPlant10.value).toString(),
      bunchingPlant10:
          (editPlant10BananaController.bunchingPlant10.value).toString(),
      dotDashSymptomsOnLeavesPlant10:
          (editPlant10BananaController.dotDashSymptomsOnLeavesPlant10.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked:
          (editPlant10BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant10: editPlant10BananaController
              .selectedOptionSeverityScorePlant10.value ??
          '',
      selectedOptionVarietyPlant10:
          editPlant10BananaController.selectedOptionVarietyPlant10.value ?? '',
      localVarietyOtherPlant10Controller:
          editPlant10BananaController.localVarietyOtherPlant10Controller.text,
      selectedImagePlant10Path:
          editImagePickerPlant10Controller.editSelectedImagePlant10Path.value,
      selectedImagePlant10Size:
          editImagePickerPlant10Controller.editSelectedImagePlant10Size.value,
      numberOfWinglessColoniesLeafSheathPlant10: int.tryParse(
              editPlant10BananaController
                  .numberOfWinglessColoniesLeafSheathPlant10.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant10: int.tryParse(
              editPlant10BananaController
                  .numberOfWingedColoniesLeafSheathPlant10.text) ??
          0,
      numberOfWinglessColoniesNeckPlant10: int.tryParse(
              editPlant10BananaController
                  .numberOfWinglessColoniesNeckPlant10.text) ??
          0,
      numberOfWingedColoniesNeckPlant10: int.tryParse(
              editPlant10BananaController
                  .numberOfWingedColoniesNeckPlant10.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant10: int.tryParse(
              editPlant10BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant10.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant10: int.tryParse(
              editPlant10BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant10.text) ??
          0,
      selectedOptionCMVPlant10:
          editPlant10BananaController.selectedOptionCMVPlant10.value ?? "",
      selectedOptionBSVPlant10:
          editPlant10BananaController.selectedOptionBSVPlant10.value ?? "",
      selectedOptionBXWPlant10:
          editPlant10BananaController.selectedOptionBXWPlant10.value ?? "",
      selectedOptionSigatokaPlant10:
          editPlant10BananaController.selectedOptionSigatokaPlant10.value ?? "",
      selectedOptionFusariumWiltPlant10:
          editPlant10BananaController.selectedOptionFusariumWiltPlant10.value ??
              "",
      sampleCollectedPlant10Controller:
          editPlant10BananaController.sampleCollectedPlant10Controller.text,

      //Plant 11
      totalSuckerNumberPlant11Controller: int.tryParse(
              editPlant11BananaController
                  .totalSuckerNumberPlant11Controller.text) ??
          0,
      surveyedSuckerPlant11Controller: int.tryParse(editPlant11BananaController
              .surveyedSuckerPlant11Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant11:
          editPlant11BananaController.selectedOptionDiseaseStatePlant11.value ??
              '',
      no_symptomsPlant11:
          (editPlant11BananaController.no_symptomsPlant11.value).toString(),
      bunchingPlant11:
          (editPlant11BananaController.bunchingPlant11.value).toString(),
      dotDashSymptomsOnLeavesPlant11:
          (editPlant11BananaController.dotDashSymptomsOnLeavesPlant11.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked:
          (editPlant11BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant11: editPlant11BananaController
              .selectedOptionSeverityScorePlant11.value ??
          '',
      selectedOptionVarietyPlant11:
          editPlant11BananaController.selectedOptionVarietyPlant11.value ?? '',
      localVarietyOtherPlant11Controller:
          editPlant11BananaController.localVarietyOtherPlant11Controller.text,
      selectedImagePlant11Path:
          editImagePickerPlant11Controller.editSelectedImagePlant11Path.value,
      selectedImagePlant11Size:
          editImagePickerPlant11Controller.editSelectedImagePlant11Size.value,
      numberOfWinglessColoniesLeafSheathPlant11: int.tryParse(
              editPlant11BananaController
                  .numberOfWinglessColoniesLeafSheathPlant11.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant11: int.tryParse(
              editPlant11BananaController
                  .numberOfWingedColoniesLeafSheathPlant11.text) ??
          0,
      numberOfWinglessColoniesNeckPlant11: int.tryParse(
              editPlant11BananaController
                  .numberOfWinglessColoniesNeckPlant11.text) ??
          0,
      numberOfWingedColoniesNeckPlant11: int.tryParse(
              editPlant11BananaController
                  .numberOfWingedColoniesNeckPlant11.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant11: int.tryParse(
              editPlant11BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant11.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant11: int.tryParse(
              editPlant11BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant11.text) ??
          0,
      selectedOptionCMVPlant11:
          editPlant11BananaController.selectedOptionCMVPlant11.value ?? "",
      selectedOptionBSVPlant11:
          editPlant11BananaController.selectedOptionBSVPlant11.value ?? "",
      selectedOptionBXWPlant11:
          editPlant11BananaController.selectedOptionBXWPlant11.value ?? "",
      selectedOptionSigatokaPlant11:
          editPlant11BananaController.selectedOptionSigatokaPlant11.value ?? "",
      selectedOptionFusariumWiltPlant11:
          editPlant11BananaController.selectedOptionFusariumWiltPlant11.value ??
              "",
      sampleCollectedPlant11Controller:
          editPlant11BananaController.sampleCollectedPlant11Controller.text,

      //Plant12
      totalSuckerNumberPlant12Controller: int.tryParse(
              editPlant12BananaController
                  .totalSuckerNumberPlant12Controller.text) ??
          0,
      surveyedSuckerPlant12Controller: int.tryParse(editPlant12BananaController
              .surveyedSuckerPlant12Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant12:
          editPlant12BananaController.selectedOptionDiseaseStatePlant12.value ??
              '',
      no_symptomsPlant12:
          (editPlant12BananaController.no_symptomsPlant12.value).toString(),
      bunchingPlant12:
          (editPlant12BananaController.bunchingPlant12.value).toString(),
      dotDashSymptomsOnLeavesPlant12:
          (editPlant12BananaController.dotDashSymptomsOnLeavesPlant12.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked:
          (editPlant12BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant12: editPlant12BananaController
              .selectedOptionSeverityScorePlant12.value ??
          '',
      selectedOptionVarietyPlant12:
          editPlant12BananaController.selectedOptionVarietyPlant12.value ?? '',
      localVarietyOtherPlant12Controller:
          editPlant12BananaController.localVarietyOtherPlant12Controller.text,
      selectedImagePlant12Path:
          editImagePickerPlant12Controller.editSelectedImagePlant12Path.value,
      selectedImagePlant12Size:
          editImagePickerPlant12Controller.editSelectedImagePlant12Size.value,
      numberOfWinglessColoniesLeafSheathPlant12: int.tryParse(
              editPlant12BananaController
                  .numberOfWinglessColoniesLeafSheathPlant12.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant12: int.tryParse(
              editPlant12BananaController
                  .numberOfWingedColoniesLeafSheathPlant12.text) ??
          0,
      numberOfWinglessColoniesNeckPlant12: int.tryParse(
              editPlant12BananaController
                  .numberOfWinglessColoniesNeckPlant12.text) ??
          0,
      numberOfWingedColoniesNeckPlant12: int.tryParse(
              editPlant12BananaController
                  .numberOfWingedColoniesNeckPlant12.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant12: int.tryParse(
              editPlant12BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant12.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant12: int.tryParse(
              editPlant12BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant12.text) ??
          0,
      selectedOptionCMVPlant12:
          editPlant12BananaController.selectedOptionCMVPlant12.value ?? "",
      selectedOptionBSVPlant12:
          editPlant12BananaController.selectedOptionBSVPlant12.value ?? "",
      selectedOptionBXWPlant12:
          editPlant12BananaController.selectedOptionBXWPlant12.value ?? "",
      selectedOptionSigatokaPlant12:
          editPlant12BananaController.selectedOptionSigatokaPlant12.value ?? "",
      selectedOptionFusariumWiltPlant12:
          editPlant12BananaController.selectedOptionFusariumWiltPlant12.value ??
              "",
      sampleCollectedPlant12Controller:
          editPlant12BananaController.sampleCollectedPlant12Controller.text,

      //Plant13
      totalSuckerNumberPlant13Controller: int.tryParse(
              editPlant13BananaController
                  .totalSuckerNumberPlant13Controller.text) ??
          0,
      surveyedSuckerPlant13Controller: int.tryParse(editPlant13BananaController
              .surveyedSuckerPlant13Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant13:
          editPlant13BananaController.selectedOptionDiseaseStatePlant13.value ??
              '',
      no_symptomsPlant13:
          (editPlant13BananaController.no_symptomsPlant13.value).toString(),
      bunchingPlant13:
          (editPlant13BananaController.bunchingPlant13.value).toString(),
      dotDashSymptomsOnLeavesPlant13:
          (editPlant13BananaController.dotDashSymptomsOnLeavesPlant13.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked:
          (editPlant13BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant13: editPlant13BananaController
              .selectedOptionSeverityScorePlant13.value ??
          '',
      selectedOptionVarietyPlant13:
          editPlant13BananaController.selectedOptionVarietyPlant13.value ?? '',
      localVarietyOtherPlant13Controller:
          editPlant13BananaController.localVarietyOtherPlant13Controller.text,
      selectedImagePlant13Path:
          editImagePickerPlant13Controller.editSelectedImagePlant13Path.value,
      selectedImagePlant13Size:
          editImagePickerPlant13Controller.editSelectedImagePlant13Size.value,
      numberOfWinglessColoniesLeafSheathPlant13: int.tryParse(
              editPlant13BananaController
                  .numberOfWinglessColoniesLeafSheathPlant13.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant13: int.tryParse(
              editPlant13BananaController
                  .numberOfWingedColoniesLeafSheathPlant13.text) ??
          0,
      numberOfWinglessColoniesNeckPlant13: int.tryParse(
              editPlant13BananaController
                  .numberOfWinglessColoniesNeckPlant13.text) ??
          0,
      numberOfWingedColoniesNeckPlant13: int.tryParse(
              editPlant13BananaController
                  .numberOfWingedColoniesNeckPlant13.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant13: int.tryParse(
              editPlant13BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant13.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant13: int.tryParse(
              editPlant13BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant13.text) ??
          0,
      selectedOptionCMVPlant13:
          editPlant13BananaController.selectedOptionCMVPlant13.value ?? "",
      selectedOptionBSVPlant13:
          editPlant13BananaController.selectedOptionBSVPlant13.value ?? "",
      selectedOptionBXWPlant13:
          editPlant13BananaController.selectedOptionBXWPlant13.value ?? "",
      selectedOptionSigatokaPlant13:
          editPlant13BananaController.selectedOptionSigatokaPlant13.value ?? "",
      selectedOptionFusariumWiltPlant13:
          editPlant13BananaController.selectedOptionFusariumWiltPlant13.value ??
              "",
      sampleCollectedPlant13Controller:
          editPlant13BananaController.sampleCollectedPlant13Controller.text,

      //Plant 14
      totalSuckerNumberPlant14Controller: int.tryParse(
              editPlant14BananaController
                  .totalSuckerNumberPlant14Controller.text) ??
          0,
      surveyedSuckerPlant14Controller: int.tryParse(editPlant14BananaController
              .surveyedSuckerPlant14Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant14:
          editPlant14BananaController.selectedOptionDiseaseStatePlant14.value ??
              '',
      no_symptomsPlant14:
          (editPlant14BananaController.no_symptomsPlant14.value).toString(),
      bunchingPlant14:
          (editPlant14BananaController.bunchingPlant14.value).toString(),
      dotDashSymptomsOnLeavesPlant14:
          (editPlant14BananaController.dotDashSymptomsOnLeavesPlant14.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked:
          (editPlant14BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant14: editPlant14BananaController
              .selectedOptionSeverityScorePlant14.value ??
          '',
      selectedOptionVarietyPlant14:
          editPlant14BananaController.selectedOptionVarietyPlant14.value ?? '',
      localVarietyOtherPlant14Controller:
          editPlant14BananaController.localVarietyOtherPlant14Controller.text,
      selectedImagePlant14Path:
          editImagePickerPlant14Controller.editSelectedImagePlant14Path.value,
      selectedImagePlant14Size:
          editImagePickerPlant14Controller.editSelectedImagePlant14Size.value,
      numberOfWinglessColoniesLeafSheathPlant14: int.tryParse(
              editPlant14BananaController
                  .numberOfWinglessColoniesLeafSheathPlant14.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant14: int.tryParse(
              editPlant14BananaController
                  .numberOfWingedColoniesLeafSheathPlant14.text) ??
          0,
      numberOfWinglessColoniesNeckPlant14: int.tryParse(
              editPlant14BananaController
                  .numberOfWinglessColoniesNeckPlant14.text) ??
          0,
      numberOfWingedColoniesNeckPlant14: int.tryParse(
              editPlant14BananaController
                  .numberOfWingedColoniesNeckPlant14.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant14: int.tryParse(
              editPlant14BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant14.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant14: int.tryParse(
              editPlant14BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant14.text) ??
          0,
      selectedOptionCMVPlant14:
          editPlant14BananaController.selectedOptionCMVPlant14.value ?? "",
      selectedOptionBSVPlant14:
          editPlant14BananaController.selectedOptionBSVPlant14.value ?? "",
      selectedOptionBXWPlant14:
          editPlant14BananaController.selectedOptionBXWPlant14.value ?? "",
      selectedOptionSigatokaPlant14:
          editPlant14BananaController.selectedOptionSigatokaPlant14.value ?? "",
      selectedOptionFusariumWiltPlant14:
          editPlant14BananaController.selectedOptionFusariumWiltPlant14.value ??
              "",
      sampleCollectedPlant14Controller:
          editPlant14BananaController.sampleCollectedPlant14Controller.text,

      //Plant15
      totalSuckerNumberPlant15Controller: int.tryParse(
              editPlant15BananaController
                  .totalSuckerNumberPlant15Controller.text) ??
          0,
      surveyedSuckerPlant15Controller: int.tryParse(editPlant15BananaController
              .surveyedSuckerPlant15Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant15:
          editPlant15BananaController.selectedOptionDiseaseStatePlant15.value ??
              '',
      no_symptomsPlant15:
          (editPlant15BananaController.no_symptomsPlant15.value).toString(),
      bunchingPlant15:
          (editPlant15BananaController.bunchingPlant15.value).toString(),
      dotDashSymptomsOnLeavesPlant15:
          (editPlant15BananaController.dotDashSymptomsOnLeavesPlant15.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked:
          (editPlant15BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant15: editPlant15BananaController
              .selectedOptionSeverityScorePlant15.value ??
          '',
      selectedOptionVarietyPlant15:
          editPlant15BananaController.selectedOptionVarietyPlant15.value ?? '',
      localVarietyOtherPlant15Controller:
          editPlant15BananaController.localVarietyOtherPlant15Controller.text,
      selectedImagePlant15Path:
          editImagePickerPlant15Controller.editSelectedImagePlant15Path.value,
      selectedImagePlant15Size:
          editImagePickerPlant15Controller.editSelectedImagePlant15Size.value,
      numberOfWinglessColoniesLeafSheathPlant15: int.tryParse(
              editPlant15BananaController
                  .numberOfWinglessColoniesLeafSheathPlant15.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant15: int.tryParse(
              editPlant15BananaController
                  .numberOfWingedColoniesLeafSheathPlant15.text) ??
          0,
      numberOfWinglessColoniesNeckPlant15: int.tryParse(
              editPlant15BananaController
                  .numberOfWinglessColoniesNeckPlant15.text) ??
          0,
      numberOfWingedColoniesNeckPlant15: int.tryParse(
              editPlant15BananaController
                  .numberOfWingedColoniesNeckPlant15.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant15: int.tryParse(
              editPlant15BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant15.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant15: int.tryParse(
              editPlant15BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant15.text) ??
          0,
      selectedOptionCMVPlant15:
          editPlant15BananaController.selectedOptionCMVPlant15.value ?? "",
      selectedOptionBSVPlant15:
          editPlant15BananaController.selectedOptionBSVPlant15.value ?? "",
      selectedOptionBXWPlant15:
          editPlant15BananaController.selectedOptionBXWPlant15.value ?? "",
      selectedOptionSigatokaPlant15:
          editPlant15BananaController.selectedOptionSigatokaPlant15.value ?? "",
      selectedOptionFusariumWiltPlant15:
          editPlant15BananaController.selectedOptionFusariumWiltPlant15.value ??
              "",
      sampleCollectedPlant15Controller:
          editPlant15BananaController.sampleCollectedPlant15Controller.text,

      //Plant16
      totalSuckerNumberPlant16Controller: int.tryParse(
              editPlant16BananaController
                  .totalSuckerNumberPlant16Controller.text) ??
          0,
      surveyedSuckerPlant16Controller: int.tryParse(editPlant16BananaController
              .surveyedSuckerPlant16Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant16:
          editPlant16BananaController.selectedOptionDiseaseStatePlant16.value ??
              '',
      no_symptomsPlant16:
          (editPlant16BananaController.no_symptomsPlant16.value).toString(),
      bunchingPlant16:
          (editPlant16BananaController.bunchingPlant16.value).toString(),
      dotDashSymptomsOnLeavesPlant16:
          (editPlant16BananaController.dotDashSymptomsOnLeavesPlant16.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked:
          (editPlant16BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant16: editPlant16BananaController
              .selectedOptionSeverityScorePlant16.value ??
          '',
      selectedOptionVarietyPlant16:
          editPlant16BananaController.selectedOptionVarietyPlant16.value ?? '',
      localVarietyOtherPlant16Controller:
          editPlant16BananaController.localVarietyOtherPlant16Controller.text,
      selectedImagePlant16Path:
          editImagePickerPlant16Controller.editSelectedImagePlant16Path.value,
      selectedImagePlant16Size:
          editImagePickerPlant16Controller.editSelectedImagePlant16Size.value,
      numberOfWinglessColoniesLeafSheathPlant16: int.tryParse(
              editPlant16BananaController
                  .numberOfWinglessColoniesLeafSheathPlant16.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant16: int.tryParse(
              editPlant16BananaController
                  .numberOfWingedColoniesLeafSheathPlant16.text) ??
          0,
      numberOfWinglessColoniesNeckPlant16: int.tryParse(
              editPlant16BananaController
                  .numberOfWinglessColoniesNeckPlant16.text) ??
          0,
      numberOfWingedColoniesNeckPlant16: int.tryParse(
              editPlant16BananaController
                  .numberOfWingedColoniesNeckPlant16.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant16: int.tryParse(
              editPlant16BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant16.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant16: int.tryParse(
              editPlant16BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant16.text) ??
          0,
      selectedOptionCMVPlant16:
          editPlant16BananaController.selectedOptionCMVPlant16.value ?? "",
      selectedOptionBSVPlant16:
          editPlant16BananaController.selectedOptionBSVPlant16.value ?? "",
      selectedOptionBXWPlant16:
          editPlant16BananaController.selectedOptionBXWPlant16.value ?? "",
      selectedOptionSigatokaPlant16:
          editPlant16BananaController.selectedOptionSigatokaPlant16.value ?? "",
      selectedOptionFusariumWiltPlant16:
          editPlant16BananaController.selectedOptionFusariumWiltPlant16.value ??
              "",
      sampleCollectedPlant16Controller:
          editPlant16BananaController.sampleCollectedPlant16Controller.text,

      //Plant17
      totalSuckerNumberPlant17Controller: int.tryParse(
              editPlant17BananaController
                  .totalSuckerNumberPlant17Controller.text) ??
          0,
      surveyedSuckerPlant17Controller: int.tryParse(editPlant17BananaController
              .surveyedSuckerPlant17Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant17:
          editPlant17BananaController.selectedOptionDiseaseStatePlant17.value ??
              '',
      no_symptomsPlant17:
          (editPlant17BananaController.no_symptomsPlant17.value).toString(),
      bunchingPlant17:
          (editPlant17BananaController.bunchingPlant17.value).toString(),
      dotDashSymptomsOnLeavesPlant17:
          (editPlant17BananaController.dotDashSymptomsOnLeavesPlant17.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked:
          (editPlant17BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant17: editPlant17BananaController
              .selectedOptionSeverityScorePlant17.value ??
          '',
      selectedOptionVarietyPlant17:
          editPlant17BananaController.selectedOptionVarietyPlant17.value ?? '',
      localVarietyOtherPlant17Controller:
          editPlant17BananaController.localVarietyOtherPlant17Controller.text,
      selectedImagePlant17Path:
          editImagePickerPlant17Controller.editSelectedImagePlant17Path.value,
      selectedImagePlant17Size:
          editImagePickerPlant17Controller.editSelectedImagePlant17Size.value,
      numberOfWinglessColoniesLeafSheathPlant17: int.tryParse(
              editPlant17BananaController
                  .numberOfWinglessColoniesLeafSheathPlant17.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant17: int.tryParse(
              editPlant17BananaController
                  .numberOfWingedColoniesLeafSheathPlant17.text) ??
          0,
      numberOfWinglessColoniesNeckPlant17: int.tryParse(
              editPlant17BananaController
                  .numberOfWinglessColoniesNeckPlant17.text) ??
          0,
      numberOfWingedColoniesNeckPlant17: int.tryParse(
              editPlant17BananaController
                  .numberOfWingedColoniesNeckPlant17.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant17: int.tryParse(
              editPlant17BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant17.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant17: int.tryParse(
              editPlant17BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant17.text) ??
          0,
      selectedOptionCMVPlant17:
          editPlant17BananaController.selectedOptionCMVPlant17.value ?? "",
      selectedOptionBSVPlant17:
          editPlant17BananaController.selectedOptionBSVPlant17.value ?? "",
      selectedOptionBXWPlant17:
          editPlant17BananaController.selectedOptionBXWPlant17.value ?? "",
      selectedOptionSigatokaPlant17:
          editPlant17BananaController.selectedOptionSigatokaPlant17.value ?? "",
      selectedOptionFusariumWiltPlant17:
          editPlant17BananaController.selectedOptionFusariumWiltPlant17.value ??
              "",
      sampleCollectedPlant17Controller:
          editPlant17BananaController.sampleCollectedPlant17Controller.text,

      //Plant18
      totalSuckerNumberPlant18Controller: int.tryParse(
              editPlant18BananaController
                  .totalSuckerNumberPlant18Controller.text) ??
          0,
      surveyedSuckerPlant18Controller: int.tryParse(editPlant18BananaController
              .surveyedSuckerPlant18Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant18:
          editPlant18BananaController.selectedOptionDiseaseStatePlant18.value ??
              '',
      no_symptomsPlant18:
          (editPlant18BananaController.no_symptomsPlant18.value).toString(),
      bunchingPlant18:
          (editPlant18BananaController.bunchingPlant18.value).toString(),
      dotDashSymptomsOnLeavesPlant18:
          (editPlant18BananaController.dotDashSymptomsOnLeavesPlant18.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked:
          (editPlant18BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant18: editPlant18BananaController
              .selectedOptionSeverityScorePlant18.value ??
          '',
      selectedOptionVarietyPlant18:
          editPlant18BananaController.selectedOptionVarietyPlant18.value ?? '',
      localVarietyOtherPlant18Controller:
          editPlant18BananaController.localVarietyOtherPlant18Controller.text,
      selectedImagePlant18Path:
          editImagePickerPlant18Controller.editSelectedImagePlant18Path.value,
      selectedImagePlant18Size:
          editImagePickerPlant18Controller.editSelectedImagePlant18Size.value,
      numberOfWinglessColoniesLeafSheathPlant18: int.tryParse(
              editPlant18BananaController
                  .numberOfWinglessColoniesLeafSheathPlant18.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant18: int.tryParse(
              editPlant18BananaController
                  .numberOfWingedColoniesLeafSheathPlant18.text) ??
          0,
      numberOfWinglessColoniesNeckPlant18: int.tryParse(
              editPlant18BananaController
                  .numberOfWinglessColoniesNeckPlant18.text) ??
          0,
      numberOfWingedColoniesNeckPlant18: int.tryParse(
              editPlant18BananaController
                  .numberOfWingedColoniesNeckPlant18.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant18: int.tryParse(
              editPlant18BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant18.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant18: int.tryParse(
              editPlant18BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant18.text) ??
          0,
      selectedOptionCMVPlant18:
          editPlant18BananaController.selectedOptionCMVPlant18.value ?? "",
      selectedOptionBSVPlant18:
          editPlant18BananaController.selectedOptionBSVPlant18.value ?? "",
      selectedOptionBXWPlant18:
          editPlant18BananaController.selectedOptionBXWPlant18.value ?? "",
      selectedOptionSigatokaPlant18:
          editPlant18BananaController.selectedOptionSigatokaPlant18.value ?? "",
      selectedOptionFusariumWiltPlant18:
          editPlant18BananaController.selectedOptionFusariumWiltPlant18.value ??
              "",
      sampleCollectedPlant18Controller:
          editPlant18BananaController.sampleCollectedPlant18Controller.text,

      //Plant19
      totalSuckerNumberPlant19Controller: int.tryParse(
              editPlant19BananaController
                  .totalSuckerNumberPlant19Controller.text) ??
          0,
      surveyedSuckerPlant19Controller: int.tryParse(editPlant19BananaController
              .surveyedSuckerPlant19Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant19:
          editPlant19BananaController.selectedOptionDiseaseStatePlant19.value ??
              '',
      no_symptomsPlant19:
          (editPlant19BananaController.no_symptomsPlant19.value).toString(),
      bunchingPlant19:
          (editPlant19BananaController.bunchingPlant19.value).toString(),
      dotDashSymptomsOnLeavesPlant19:
          (editPlant19BananaController.dotDashSymptomsOnLeavesPlant19.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked:
          (editPlant19BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant19: editPlant19BananaController
              .selectedOptionSeverityScorePlant19.value ??
          '',
      selectedOptionVarietyPlant19:
          editPlant19BananaController.selectedOptionVarietyPlant19.value ?? '',
      localVarietyOtherPlant19Controller:
          editPlant19BananaController.localVarietyOtherPlant19Controller.text,
      selectedImagePlant19Path:
          editImagePickerPlant19Controller.editSelectedImagePlant19Path.value,
      selectedImagePlant19Size:
          editImagePickerPlant19Controller.editSelectedImagePlant19Size.value,
      numberOfWinglessColoniesLeafSheathPlant19: int.tryParse(
              editPlant19BananaController
                  .numberOfWinglessColoniesLeafSheathPlant19.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant19: int.tryParse(
              editPlant19BananaController
                  .numberOfWingedColoniesLeafSheathPlant19.text) ??
          0,
      numberOfWinglessColoniesNeckPlant19: int.tryParse(
              editPlant19BananaController
                  .numberOfWinglessColoniesNeckPlant19.text) ??
          0,
      numberOfWingedColoniesNeckPlant19: int.tryParse(
              editPlant19BananaController
                  .numberOfWingedColoniesNeckPlant19.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant19: int.tryParse(
              editPlant19BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant19.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant19: int.tryParse(
              editPlant19BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant19.text) ??
          0,
      selectedOptionCMVPlant19:
          editPlant19BananaController.selectedOptionCMVPlant19.value ?? "",
      selectedOptionBSVPlant19:
          editPlant19BananaController.selectedOptionBSVPlant19.value ?? "",
      selectedOptionBXWPlant19:
          editPlant19BananaController.selectedOptionBXWPlant19.value ?? "",
      selectedOptionSigatokaPlant19:
          editPlant19BananaController.selectedOptionSigatokaPlant19.value ?? "",
      selectedOptionFusariumWiltPlant19:
          editPlant19BananaController.selectedOptionFusariumWiltPlant19.value ??
              "",
      sampleCollectedPlant19Controller:
          editPlant19BananaController.sampleCollectedPlant19Controller.text,

      //Plant20
      totalSuckerNumberPlant20Controller: int.tryParse(
              editPlant20BananaController
                  .totalSuckerNumberPlant20Controller.text) ??
          0,
      surveyedSuckerPlant20Controller: int.tryParse(editPlant20BananaController
              .surveyedSuckerPlant20Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant20:
          editPlant20BananaController.selectedOptionDiseaseStatePlant20.value ??
              '',
      no_symptomsPlant20:
          (editPlant20BananaController.no_symptomsPlant20.value).toString(),
      bunchingPlant20:
          (editPlant20BananaController.bunchingPlant20.value).toString(),
      dotDashSymptomsOnLeavesPlant20:
          (editPlant20BananaController.dotDashSymptomsOnLeavesPlant20.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked:
          (editPlant20BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant20: editPlant20BananaController
              .selectedOptionSeverityScorePlant20.value ??
          '',
      selectedOptionVarietyPlant20:
          editPlant20BananaController.selectedOptionVarietyPlant20.value ?? '',
      localVarietyOtherPlant20Controller:
          editPlant20BananaController.localVarietyOtherPlant20Controller.text,
      selectedImagePlant20Path:
          editImagePickerPlant20Controller.editSelectedImagePlant20Path.value,
      selectedImagePlant20Size:
          editImagePickerPlant20Controller.editSelectedImagePlant20Size.value,
      numberOfWinglessColoniesLeafSheathPlant20: int.tryParse(
              editPlant20BananaController
                  .numberOfWinglessColoniesLeafSheathPlant20.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant20: int.tryParse(
              editPlant20BananaController
                  .numberOfWingedColoniesLeafSheathPlant20.text) ??
          0,
      numberOfWinglessColoniesNeckPlant20: int.tryParse(
              editPlant20BananaController
                  .numberOfWinglessColoniesNeckPlant20.text) ??
          0,
      numberOfWingedColoniesNeckPlant20: int.tryParse(
              editPlant20BananaController
                  .numberOfWingedColoniesNeckPlant20.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant20: int.tryParse(
              editPlant20BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant20.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant20: int.tryParse(
              editPlant20BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant20.text) ??
          0,
      selectedOptionCMVPlant20:
          editPlant20BananaController.selectedOptionCMVPlant20.value ?? "",
      selectedOptionBSVPlant20:
          editPlant20BananaController.selectedOptionBSVPlant20.value ?? "",
      selectedOptionBXWPlant20:
          editPlant20BananaController.selectedOptionBXWPlant20.value ?? "",
      selectedOptionSigatokaPlant20:
          editPlant20BananaController.selectedOptionSigatokaPlant20.value ?? "",
      selectedOptionFusariumWiltPlant20:
          editPlant20BananaController.selectedOptionFusariumWiltPlant20.value ??
              "",
      sampleCollectedPlant20Controller:
          editPlant20BananaController.sampleCollectedPlant20Controller.text,

      //Plant21
      totalSuckerNumberPlant21Controller: int.tryParse(
              editPlant21BananaController
                  .totalSuckerNumberPlant21Controller.text) ??
          0,
      surveyedSuckerPlant21Controller: int.tryParse(editPlant21BananaController
              .surveyedSuckerPlant21Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant21:
          editPlant21BananaController.selectedOptionDiseaseStatePlant21.value ??
              '',
      no_symptomsPlant21:
          (editPlant21BananaController.no_symptomsPlant21.value).toString(),
      bunchingPlant21:
          (editPlant21BananaController.bunchingPlant21.value).toString(),
      dotDashSymptomsOnLeavesPlant21:
          (editPlant21BananaController.dotDashSymptomsOnLeavesPlant21.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked:
          (editPlant21BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant21: editPlant21BananaController
              .selectedOptionSeverityScorePlant21.value ??
          '',
      selectedOptionVarietyPlant21:
          editPlant21BananaController.selectedOptionVarietyPlant21.value ?? '',
      localVarietyOtherPlant21Controller:
          editPlant21BananaController.localVarietyOtherPlant21Controller.text,
      selectedImagePlant21Path:
          editImagePickerPlant21Controller.editSelectedImagePlant21Path.value,
      selectedImagePlant21Size:
          editImagePickerPlant21Controller.editSelectedImagePlant21Size.value,
      numberOfWinglessColoniesLeafSheathPlant21: int.tryParse(
              editPlant21BananaController
                  .numberOfWinglessColoniesLeafSheathPlant21.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant21: int.tryParse(
              editPlant21BananaController
                  .numberOfWingedColoniesLeafSheathPlant21.text) ??
          0,
      numberOfWinglessColoniesNeckPlant21: int.tryParse(
              editPlant21BananaController
                  .numberOfWinglessColoniesNeckPlant21.text) ??
          0,
      numberOfWingedColoniesNeckPlant21: int.tryParse(
              editPlant21BananaController
                  .numberOfWingedColoniesNeckPlant21.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant21: int.tryParse(
              editPlant21BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant21.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant21: int.tryParse(
              editPlant21BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant21.text) ??
          0,
      selectedOptionCMVPlant21:
          editPlant21BananaController.selectedOptionCMVPlant21.value ?? "",
      selectedOptionBSVPlant21:
          editPlant21BananaController.selectedOptionBSVPlant21.value ?? "",
      selectedOptionBXWPlant21:
          editPlant21BananaController.selectedOptionBXWPlant21.value ?? "",
      selectedOptionSigatokaPlant21:
          editPlant21BananaController.selectedOptionSigatokaPlant21.value ?? "",
      selectedOptionFusariumWiltPlant21:
          editPlant21BananaController.selectedOptionFusariumWiltPlant21.value ??
              "",
      sampleCollectedPlant21Controller:
          editPlant21BananaController.sampleCollectedPlant21Controller.text,

      //Plant22
      totalSuckerNumberPlant22Controller: int.tryParse(
              editPlant22BananaController
                  .totalSuckerNumberPlant22Controller.text) ??
          0,
      surveyedSuckerPlant22Controller: int.tryParse(editPlant22BananaController
              .surveyedSuckerPlant22Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant22:
          editPlant22BananaController.selectedOptionDiseaseStatePlant22.value ??
              '',
      no_symptomsPlant22:
          (editPlant22BananaController.no_symptomsPlant22.value).toString(),
      bunchingPlant22:
          (editPlant22BananaController.bunchingPlant22.value).toString(),
      dotDashSymptomsOnLeavesPlant22:
          (editPlant22BananaController.dotDashSymptomsOnLeavesPlant22.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked:
          (editPlant22BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant22: editPlant22BananaController
              .selectedOptionSeverityScorePlant22.value ??
          '',
      selectedOptionVarietyPlant22:
          editPlant22BananaController.selectedOptionVarietyPlant22.value ?? '',
      localVarietyOtherPlant22Controller:
          editPlant22BananaController.localVarietyOtherPlant22Controller.text,
      selectedImagePlant22Path:
          editImagePickerPlant22Controller.editSelectedImagePlant22Path.value,
      selectedImagePlant22Size:
          editImagePickerPlant22Controller.editSelectedImagePlant22Size.value,
      numberOfWinglessColoniesLeafSheathPlant22: int.tryParse(
              editPlant22BananaController
                  .numberOfWinglessColoniesLeafSheathPlant22.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant22: int.tryParse(
              editPlant22BananaController
                  .numberOfWingedColoniesLeafSheathPlant22.text) ??
          0,
      numberOfWinglessColoniesNeckPlant22: int.tryParse(
              editPlant22BananaController
                  .numberOfWinglessColoniesNeckPlant22.text) ??
          0,
      numberOfWingedColoniesNeckPlant22: int.tryParse(
              editPlant22BananaController
                  .numberOfWingedColoniesNeckPlant22.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant22: int.tryParse(
              editPlant22BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant22.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant22: int.tryParse(
              editPlant22BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant22.text) ??
          0,
      selectedOptionCMVPlant22:
          editPlant22BananaController.selectedOptionCMVPlant22.value ?? "",
      selectedOptionBSVPlant22:
          editPlant22BananaController.selectedOptionBSVPlant22.value ?? "",
      selectedOptionBXWPlant22:
          editPlant22BananaController.selectedOptionBXWPlant22.value ?? "",
      selectedOptionSigatokaPlant22:
          editPlant22BananaController.selectedOptionSigatokaPlant22.value ?? "",
      selectedOptionFusariumWiltPlant22:
          editPlant22BananaController.selectedOptionFusariumWiltPlant22.value ??
              "",
      sampleCollectedPlant22Controller:
          editPlant22BananaController.sampleCollectedPlant22Controller.text,

      //Plant23
      totalSuckerNumberPlant23Controller: int.tryParse(
              editPlant23BananaController
                  .totalSuckerNumberPlant23Controller.text) ??
          0,
      surveyedSuckerPlant23Controller: int.tryParse(editPlant23BananaController
              .surveyedSuckerPlant23Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant23:
          editPlant23BananaController.selectedOptionDiseaseStatePlant23.value ??
              '',
      no_symptomsPlant23:
          (editPlant23BananaController.no_symptomsPlant23.value).toString(),
      bunchingPlant23:
          (editPlant23BananaController.bunchingPlant23.value).toString(),
      dotDashSymptomsOnLeavesPlant23:
          (editPlant23BananaController.dotDashSymptomsOnLeavesPlant23.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked:
          (editPlant23BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant23: editPlant23BananaController
              .selectedOptionSeverityScorePlant23.value ??
          '',
      selectedOptionVarietyPlant23:
          editPlant23BananaController.selectedOptionVarietyPlant23.value ?? '',
      localVarietyOtherPlant23Controller:
          editPlant23BananaController.localVarietyOtherPlant23Controller.text,
      selectedImagePlant23Path:
          editImagePickerPlant23Controller.editSelectedImagePlant23Path.value,
      selectedImagePlant23Size:
          editImagePickerPlant23Controller.editSelectedImagePlant23Size.value,
      numberOfWinglessColoniesLeafSheathPlant23: int.tryParse(
              editPlant23BananaController
                  .numberOfWinglessColoniesLeafSheathPlant23.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant23: int.tryParse(
              editPlant23BananaController
                  .numberOfWingedColoniesLeafSheathPlant23.text) ??
          0,
      numberOfWinglessColoniesNeckPlant23: int.tryParse(
              editPlant23BananaController
                  .numberOfWinglessColoniesNeckPlant23.text) ??
          0,
      numberOfWingedColoniesNeckPlant23: int.tryParse(
              editPlant23BananaController
                  .numberOfWingedColoniesNeckPlant23.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant23: int.tryParse(
              editPlant23BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant23.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant23: int.tryParse(
              editPlant23BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant23.text) ??
          0,
      selectedOptionCMVPlant23:
          editPlant23BananaController.selectedOptionCMVPlant23.value ?? "",
      selectedOptionBSVPlant23:
          editPlant23BananaController.selectedOptionBSVPlant23.value ?? "",
      selectedOptionBXWPlant23:
          editPlant23BananaController.selectedOptionBXWPlant23.value ?? "",
      selectedOptionSigatokaPlant23:
          editPlant23BananaController.selectedOptionSigatokaPlant23.value ?? "",
      selectedOptionFusariumWiltPlant23:
          editPlant23BananaController.selectedOptionFusariumWiltPlant23.value ??
              "",
      sampleCollectedPlant23Controller:
          editPlant23BananaController.sampleCollectedPlant23Controller.text,

      //Plant24
      totalSuckerNumberPlant24Controller: int.tryParse(
              editPlant24BananaController
                  .totalSuckerNumberPlant24Controller.text) ??
          0,
      surveyedSuckerPlant24Controller: int.tryParse(editPlant24BananaController
              .surveyedSuckerPlant24Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant24:
          editPlant24BananaController.selectedOptionDiseaseStatePlant24.value ??
              '',
      no_symptomsPlant24:
          (editPlant24BananaController.no_symptomsPlant24.value).toString(),
      bunchingPlant24:
          (editPlant24BananaController.bunchingPlant24.value).toString(),
      dotDashSymptomsOnLeavesPlant24:
          (editPlant24BananaController.dotDashSymptomsOnLeavesPlant24.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked:
          (editPlant24BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant24: editPlant24BananaController
              .selectedOptionSeverityScorePlant24.value ??
          '',
      selectedOptionVarietyPlant24:
          editPlant24BananaController.selectedOptionVarietyPlant24.value ?? '',
      localVarietyOtherPlant24Controller:
          editPlant24BananaController.localVarietyOtherPlant24Controller.text,
      selectedImagePlant24Path:
          editImagePickerPlant24Controller.editSelectedImagePlant24Path.value,
      selectedImagePlant24Size:
          editImagePickerPlant24Controller.editSelectedImagePlant24Size.value,
      numberOfWinglessColoniesLeafSheathPlant24: int.tryParse(
              editPlant24BananaController
                  .numberOfWinglessColoniesLeafSheathPlant24.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant24: int.tryParse(
              editPlant24BananaController
                  .numberOfWingedColoniesLeafSheathPlant24.text) ??
          0,
      numberOfWinglessColoniesNeckPlant24: int.tryParse(
              editPlant24BananaController
                  .numberOfWinglessColoniesNeckPlant24.text) ??
          0,
      numberOfWingedColoniesNeckPlant24: int.tryParse(
              editPlant24BananaController
                  .numberOfWingedColoniesNeckPlant24.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant24: int.tryParse(
              editPlant24BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant24.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant24: int.tryParse(
              editPlant24BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant24.text) ??
          0,
      selectedOptionCMVPlant24:
          editPlant24BananaController.selectedOptionCMVPlant24.value ?? "",
      selectedOptionBSVPlant24:
          editPlant24BananaController.selectedOptionBSVPlant24.value ?? "",
      selectedOptionBXWPlant24:
          editPlant24BananaController.selectedOptionBXWPlant24.value ?? "",
      selectedOptionSigatokaPlant24:
          editPlant24BananaController.selectedOptionSigatokaPlant24.value ?? "",
      selectedOptionFusariumWiltPlant24:
          editPlant24BananaController.selectedOptionFusariumWiltPlant24.value ??
              "",
      sampleCollectedPlant24Controller:
          editPlant24BananaController.sampleCollectedPlant24Controller.text,

      //Plant25
      totalSuckerNumberPlant25Controller: int.tryParse(
              editPlant25BananaController
                  .totalSuckerNumberPlant25Controller.text) ??
          0,
      surveyedSuckerPlant25Controller: int.tryParse(editPlant25BananaController
              .surveyedSuckerPlant25Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant25:
          editPlant25BananaController.selectedOptionDiseaseStatePlant25.value ??
              '',
      no_symptomsPlant25:
          (editPlant25BananaController.no_symptomsPlant25.value).toString(),
      bunchingPlant25:
          (editPlant25BananaController.bunchingPlant25.value).toString(),
      dotDashSymptomsOnLeavesPlant25:
          (editPlant25BananaController.dotDashSymptomsOnLeavesPlant25.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked:
          (editPlant25BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant25: editPlant25BananaController
              .selectedOptionSeverityScorePlant25.value ??
          '',
      selectedOptionVarietyPlant25:
          editPlant25BananaController.selectedOptionVarietyPlant25.value ?? '',
      localVarietyOtherPlant25Controller:
          editPlant25BananaController.localVarietyOtherPlant25Controller.text,
      selectedImagePlant25Path:
          editImagePickerPlant25Controller.editSelectedImagePlant25Path.value,
      selectedImagePlant25Size:
          editImagePickerPlant25Controller.editSelectedImagePlant25Size.value,
      numberOfWinglessColoniesLeafSheathPlant25: int.tryParse(
              editPlant25BananaController
                  .numberOfWinglessColoniesLeafSheathPlant25.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant25: int.tryParse(
              editPlant25BananaController
                  .numberOfWingedColoniesLeafSheathPlant25.text) ??
          0,
      numberOfWinglessColoniesNeckPlant25: int.tryParse(
              editPlant25BananaController
                  .numberOfWinglessColoniesNeckPlant25.text) ??
          0,
      numberOfWingedColoniesNeckPlant25: int.tryParse(
              editPlant25BananaController
                  .numberOfWingedColoniesNeckPlant25.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant25: int.tryParse(
              editPlant25BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant25.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant25: int.tryParse(
              editPlant25BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant25.text) ??
          0,
      selectedOptionCMVPlant25:
          editPlant25BananaController.selectedOptionCMVPlant25.value ?? "",
      selectedOptionBSVPlant25:
          editPlant25BananaController.selectedOptionBSVPlant25.value ?? "",
      selectedOptionBXWPlant25:
          editPlant25BananaController.selectedOptionBXWPlant25.value ?? "",
      selectedOptionSigatokaPlant25:
          editPlant25BananaController.selectedOptionSigatokaPlant25.value ?? "",
      selectedOptionFusariumWiltPlant25:
          editPlant25BananaController.selectedOptionFusariumWiltPlant25.value ??
              "",
      sampleCollectedPlant25Controller:
          editPlant25BananaController.sampleCollectedPlant25Controller.text,

      //Plant26
      totalSuckerNumberPlant26Controller: int.tryParse(
              editPlant26BananaController
                  .totalSuckerNumberPlant26Controller.text) ??
          0,
      surveyedSuckerPlant26Controller: int.tryParse(editPlant26BananaController
              .surveyedSuckerPlant26Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant26:
          editPlant26BananaController.selectedOptionDiseaseStatePlant26.value ??
              '',
      no_symptomsPlant26:
          (editPlant26BananaController.no_symptomsPlant26.value).toString(),
      bunchingPlant26:
          (editPlant26BananaController.bunchingPlant26.value).toString(),
      dotDashSymptomsOnLeavesPlant26:
          (editPlant26BananaController.dotDashSymptomsOnLeavesPlant26.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked:
          (editPlant26BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant26: editPlant26BananaController
              .selectedOptionSeverityScorePlant26.value ??
          '',
      selectedOptionVarietyPlant26:
          editPlant26BananaController.selectedOptionVarietyPlant26.value ?? '',
      localVarietyOtherPlant26Controller:
          editPlant26BananaController.localVarietyOtherPlant26Controller.text,
      selectedImagePlant26Path:
          editImagePickerPlant26Controller.editSelectedImagePlant26Path.value,
      selectedImagePlant26Size:
          editImagePickerPlant26Controller.editSelectedImagePlant26Size.value,
      numberOfWinglessColoniesLeafSheathPlant26: int.tryParse(
              editPlant26BananaController
                  .numberOfWinglessColoniesLeafSheathPlant26.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant26: int.tryParse(
              editPlant26BananaController
                  .numberOfWingedColoniesLeafSheathPlant26.text) ??
          0,
      numberOfWinglessColoniesNeckPlant26: int.tryParse(
              editPlant26BananaController
                  .numberOfWinglessColoniesNeckPlant26.text) ??
          0,
      numberOfWingedColoniesNeckPlant26: int.tryParse(
              editPlant26BananaController
                  .numberOfWingedColoniesNeckPlant26.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant26: int.tryParse(
              editPlant26BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant26.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant26: int.tryParse(
              editPlant26BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant26.text) ??
          0,
      selectedOptionCMVPlant26:
          editPlant26BananaController.selectedOptionCMVPlant26.value ?? "",
      selectedOptionBSVPlant26:
          editPlant26BananaController.selectedOptionBSVPlant26.value ?? "",
      selectedOptionBXWPlant26:
          editPlant26BananaController.selectedOptionBXWPlant26.value ?? "",
      selectedOptionSigatokaPlant26:
          editPlant26BananaController.selectedOptionSigatokaPlant26.value ?? "",
      selectedOptionFusariumWiltPlant26:
          editPlant26BananaController.selectedOptionFusariumWiltPlant26.value ??
              "",
      sampleCollectedPlant26Controller:
          editPlant26BananaController.sampleCollectedPlant26Controller.text,

      //Plant27
      totalSuckerNumberPlant27Controller: int.tryParse(
              editPlant27BananaController
                  .totalSuckerNumberPlant27Controller.text) ??
          0,
      surveyedSuckerPlant27Controller: int.tryParse(editPlant27BananaController
              .surveyedSuckerPlant27Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant27:
          editPlant27BananaController.selectedOptionDiseaseStatePlant27.value ??
              '',
      no_symptomsPlant27:
          (editPlant27BananaController.no_symptomsPlant27.value).toString(),
      bunchingPlant27:
          (editPlant27BananaController.bunchingPlant27.value).toString(),
      dotDashSymptomsOnLeavesPlant27:
          (editPlant27BananaController.dotDashSymptomsOnLeavesPlant27.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked:
          (editPlant27BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant27: editPlant27BananaController
              .selectedOptionSeverityScorePlant27.value ??
          '',
      selectedOptionVarietyPlant27:
          editPlant27BananaController.selectedOptionVarietyPlant27.value ?? '',
      localVarietyOtherPlant27Controller:
          editPlant27BananaController.localVarietyOtherPlant27Controller.text,
      selectedImagePlant27Path:
          editImagePickerPlant27Controller.editSelectedImagePlant27Path.value,
      selectedImagePlant27Size:
          editImagePickerPlant27Controller.editSelectedImagePlant27Size.value,
      numberOfWinglessColoniesLeafSheathPlant27: int.tryParse(
              editPlant27BananaController
                  .numberOfWinglessColoniesLeafSheathPlant27.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant27: int.tryParse(
              editPlant27BananaController
                  .numberOfWingedColoniesLeafSheathPlant27.text) ??
          0,
      numberOfWinglessColoniesNeckPlant27: int.tryParse(
              editPlant27BananaController
                  .numberOfWinglessColoniesNeckPlant27.text) ??
          0,
      numberOfWingedColoniesNeckPlant27: int.tryParse(
              editPlant27BananaController
                  .numberOfWingedColoniesNeckPlant27.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant27: int.tryParse(
              editPlant27BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant27.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant27: int.tryParse(
              editPlant27BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant27.text) ??
          0,
      selectedOptionCMVPlant27:
          editPlant27BananaController.selectedOptionCMVPlant27.value ?? "",
      selectedOptionBSVPlant27:
          editPlant27BananaController.selectedOptionBSVPlant27.value ?? "",
      selectedOptionBXWPlant27:
          editPlant27BananaController.selectedOptionBXWPlant27.value ?? "",
      selectedOptionSigatokaPlant27:
          editPlant27BananaController.selectedOptionSigatokaPlant27.value ?? "",
      selectedOptionFusariumWiltPlant27:
          editPlant27BananaController.selectedOptionFusariumWiltPlant27.value ??
              "",
      sampleCollectedPlant27Controller:
          editPlant27BananaController.sampleCollectedPlant27Controller.text,

      //Plant28
      totalSuckerNumberPlant28Controller: int.tryParse(
              editPlant28BananaController
                  .totalSuckerNumberPlant28Controller.text) ??
          0,
      surveyedSuckerPlant28Controller: int.tryParse(editPlant28BananaController
              .surveyedSuckerPlant28Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant28:
          editPlant28BananaController.selectedOptionDiseaseStatePlant28.value ??
              '',
      no_symptomsPlant28:
          (editPlant28BananaController.no_symptomsPlant28.value).toString(),
      bunchingPlant28:
          (editPlant28BananaController.bunchingPlant28.value).toString(),
      dotDashSymptomsOnLeavesPlant28:
          (editPlant28BananaController.dotDashSymptomsOnLeavesPlant28.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked:
          (editPlant28BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant28: editPlant28BananaController
              .selectedOptionSeverityScorePlant28.value ??
          '',
      selectedOptionVarietyPlant28:
          editPlant28BananaController.selectedOptionVarietyPlant28.value ?? '',
      localVarietyOtherPlant28Controller:
          editPlant28BananaController.localVarietyOtherPlant28Controller.text,
      selectedImagePlant28Path:
          editImagePickerPlant28Controller.editSelectedImagePlant28Path.value,
      selectedImagePlant28Size:
          editImagePickerPlant28Controller.editSelectedImagePlant28Size.value,
      numberOfWinglessColoniesLeafSheathPlant28: int.tryParse(
              editPlant28BananaController
                  .numberOfWinglessColoniesLeafSheathPlant28.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant28: int.tryParse(
              editPlant28BananaController
                  .numberOfWingedColoniesLeafSheathPlant28.text) ??
          0,
      numberOfWinglessColoniesNeckPlant28: int.tryParse(
              editPlant28BananaController
                  .numberOfWinglessColoniesNeckPlant28.text) ??
          0,
      numberOfWingedColoniesNeckPlant28: int.tryParse(
              editPlant28BananaController
                  .numberOfWingedColoniesNeckPlant28.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant28: int.tryParse(
              editPlant28BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant28.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant28: int.tryParse(
              editPlant28BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant28.text) ??
          0,
      selectedOptionCMVPlant28:
          editPlant28BananaController.selectedOptionCMVPlant28.value ?? "",
      selectedOptionBSVPlant28:
          editPlant28BananaController.selectedOptionBSVPlant28.value ?? "",
      selectedOptionBXWPlant28:
          editPlant28BananaController.selectedOptionBXWPlant28.value ?? "",
      selectedOptionSigatokaPlant28:
          editPlant28BananaController.selectedOptionSigatokaPlant28.value ?? "",
      selectedOptionFusariumWiltPlant28:
          editPlant28BananaController.selectedOptionFusariumWiltPlant28.value ??
              "",
      sampleCollectedPlant28Controller:
          editPlant28BananaController.sampleCollectedPlant28Controller.text,

      //Plant29
      totalSuckerNumberPlant29Controller: int.tryParse(
              editPlant29BananaController
                  .totalSuckerNumberPlant29Controller.text) ??
          0,
      surveyedSuckerPlant29Controller: int.tryParse(editPlant29BananaController
              .surveyedSuckerPlant29Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant29:
          editPlant29BananaController.selectedOptionDiseaseStatePlant29.value ??
              '',
      no_symptomsPlant29:
          (editPlant29BananaController.no_symptomsPlant29.value).toString(),
      bunchingPlant29:
          (editPlant29BananaController.bunchingPlant29.value).toString(),
      dotDashSymptomsOnLeavesPlant29:
          (editPlant29BananaController.dotDashSymptomsOnLeavesPlant29.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked:
          (editPlant29BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant29: editPlant29BananaController
              .selectedOptionSeverityScorePlant29.value ??
          '',
      selectedOptionVarietyPlant29:
          editPlant29BananaController.selectedOptionVarietyPlant29.value ?? '',
      localVarietyOtherPlant29Controller:
          editPlant29BananaController.localVarietyOtherPlant29Controller.text,
      selectedImagePlant29Path:
          editImagePickerPlant29Controller.editSelectedImagePlant29Path.value,
      selectedImagePlant29Size:
          editImagePickerPlant29Controller.editSelectedImagePlant29Size.value,
      numberOfWinglessColoniesLeafSheathPlant29: int.tryParse(
              editPlant29BananaController
                  .numberOfWinglessColoniesLeafSheathPlant29.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant29: int.tryParse(
              editPlant29BananaController
                  .numberOfWingedColoniesLeafSheathPlant29.text) ??
          0,
      numberOfWinglessColoniesNeckPlant29: int.tryParse(
              editPlant29BananaController
                  .numberOfWinglessColoniesNeckPlant29.text) ??
          0,
      numberOfWingedColoniesNeckPlant29: int.tryParse(
              editPlant29BananaController
                  .numberOfWingedColoniesNeckPlant29.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant29: int.tryParse(
              editPlant29BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant29.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant29: int.tryParse(
              editPlant29BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant29.text) ??
          0,
      selectedOptionCMVPlant29:
          editPlant29BananaController.selectedOptionCMVPlant29.value ?? "",
      selectedOptionBSVPlant29:
          editPlant29BananaController.selectedOptionBSVPlant29.value ?? "",
      selectedOptionBXWPlant29:
          editPlant29BananaController.selectedOptionBXWPlant29.value ?? "",
      selectedOptionSigatokaPlant29:
          editPlant29BananaController.selectedOptionSigatokaPlant29.value ?? "",
      selectedOptionFusariumWiltPlant29:
          editPlant29BananaController.selectedOptionFusariumWiltPlant29.value ??
              "",
      sampleCollectedPlant29Controller:
          editPlant29BananaController.sampleCollectedPlant29Controller.text,

      //Plant30
      totalSuckerNumberPlant30Controller: int.tryParse(
              editPlant30BananaController
                  .totalSuckerNumberPlant30Controller.text) ??
          0,
      surveyedSuckerPlant30Controller: int.tryParse(editPlant30BananaController
              .surveyedSuckerPlant30Controller.text) ??
          0,
      selectedOptionDiseaseStatePlant30:
          editPlant30BananaController.selectedOptionDiseaseStatePlant30.value ??
              '',
      no_symptomsPlant30:
          (editPlant30BananaController.no_symptomsPlant30.value).toString(),
      bunchingPlant30:
          (editPlant30BananaController.bunchingPlant30.value).toString(),
      dotDashSymptomsOnLeavesPlant30:
          (editPlant30BananaController.dotDashSymptomsOnLeavesPlant30.value)
              .toString(),
      dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked:
          (editPlant30BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked.value)
              .toString(),
      selectedOptionSeverityScorePlant30: editPlant30BananaController
              .selectedOptionSeverityScorePlant30.value ??
          '',
      selectedOptionVarietyPlant30:
          editPlant30BananaController.selectedOptionVarietyPlant30.value ?? '',
      localVarietyOtherPlant30Controller:
          editPlant30BananaController.localVarietyOtherPlant30Controller.text,
      selectedImagePlant30Path:
          editImagePickerPlant30Controller.editSelectedImagePlant30Path.value,
      selectedImagePlant30Size:
          editImagePickerPlant30Controller.editSelectedImagePlant30Size.value,
      numberOfWinglessColoniesLeafSheathPlant30: int.tryParse(
              editPlant30BananaController
                  .numberOfWinglessColoniesLeafSheathPlant30.text) ??
          0,
      numberOfWingedColoniesLeafSheathPlant30: int.tryParse(
              editPlant30BananaController
                  .numberOfWingedColoniesLeafSheathPlant30.text) ??
          0,
      numberOfWinglessColoniesNeckPlant30: int.tryParse(
              editPlant30BananaController
                  .numberOfWinglessColoniesNeckPlant30.text) ??
          0,
      numberOfWingedColoniesNeckPlant30: int.tryParse(
              editPlant30BananaController
                  .numberOfWingedColoniesNeckPlant30.text) ??
          0,
      numberOfWinglessColoniesBaseOfPseudostemPlant30: int.tryParse(
              editPlant30BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant30.text) ??
          0,
      numberOfWingedColoniesBaseOfPseudostemPlant30: int.tryParse(
              editPlant30BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant30.text) ??
          0,
      selectedOptionCMVPlant30:
          editPlant30BananaController.selectedOptionCMVPlant30.value ?? "",
      selectedOptionBSVPlant30:
          editPlant30BananaController.selectedOptionBSVPlant30.value ?? "",
      selectedOptionBXWPlant30:
          editPlant30BananaController.selectedOptionBXWPlant30.value ?? "",
      selectedOptionSigatokaPlant30:
          editPlant30BananaController.selectedOptionSigatokaPlant30.value ?? "",
      selectedOptionFusariumWiltPlant30:
          editPlant30BananaController.selectedOptionFusariumWiltPlant30.value ??
              "",
      sampleCollectedPlant30Controller:
          editPlant30BananaController.sampleCollectedPlant30Controller.text,
    );

    print('****************************************');
    print('pendant la creation de l\'objet');

    print('***** productionType: ' +
        editGeneralInformationBananaController.productionType.value);
    print('***** otherProductionTypeController: ' +
        editGeneralInformationBananaController
            .otherProductionTypeController.text);
    print('****************************************');
    // Ajouter à la base de données via le SurveyController
    updateSurvey(newSurveyBanana).then((_) {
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

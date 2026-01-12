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

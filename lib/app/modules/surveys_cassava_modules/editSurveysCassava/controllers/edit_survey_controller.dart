import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant01.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant03.dart';
import 'package:wave_center/app/data/databases/db_local_cassava.dart';
import 'package:wave_center/app/data/models/cassava/survey_cassava_model.dart';
import 'package:wave_center/app/routes/app_pages.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_farm.dart';
import '../../../../data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant02.dart';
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
import 'edit_general_information_controller.dart';
import 'edit_survey_general_plant1_controller.dart';
import 'edit_survey_general_plant2_controller.dart';
import 'edit_survey_general_plant3_controller.dart';
import 'edit_survey_general_plant4_controller.dart';
import 'edit_survey_general_plant5_controller.dart';
import 'edit_survey_general_plant6_controller.dart';
import 'edit_survey_general_plant7_controller.dart';
import 'edit_survey_general_plant8_controller.dart';
import 'edit_survey_general_plant9_controller.dart';
import 'edit_survey_general_plant10_controller.dart';
import 'edit_survey_general_plant11_controller.dart';
import 'edit_survey_general_plant12_controller.dart';
import 'edit_survey_general_plant13_controller.dart';
import 'edit_survey_general_plant14_controller.dart';
import 'edit_survey_general_plant15_controller.dart';
import 'edit_survey_general_plant16_controller.dart';
import 'edit_survey_general_plant17_controller.dart';
import 'edit_survey_general_plant18_controller.dart';
import 'edit_survey_general_plant19_controller.dart';
import 'edit_survey_general_plant20_controller.dart';
import 'edit_survey_general_plant21_controller.dart';
import 'edit_survey_general_plant22_controller.dart';
import 'edit_survey_general_plant23_controller.dart';
import 'edit_survey_general_plant24_controller.dart';
import 'edit_survey_general_plant25_controller.dart';
import 'edit_survey_general_plant26_controller.dart';
import 'edit_survey_general_plant27_controller.dart';
import 'edit_survey_general_plant28_controller.dart';
import 'edit_survey_general_plant29_controller.dart';
import 'edit_survey_general_plant30_controller.dart';

class EditSurveyController extends GetxController {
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

  //TODO: Implement SurveyController

  final EditGeneralInformationController editGeneralInformationController =
      Get.put(
    EditGeneralInformationController(),
  );
  final EditPlant1Controller editPlant1Controller = Get.put(
    EditPlant1Controller(),
  );
  final EditPlant2Controller editPlant2Controller = Get.put(
    EditPlant2Controller(),
  );
  final EditPlant3Controller editPlant3Controller = Get.put(
    EditPlant3Controller(),
  );
  final EditPlant4Controller editPlant4Controller = Get.put(
    EditPlant4Controller(),
  );
  final EditPlant5Controller editPlant5Controller = Get.put(
    EditPlant5Controller(),
  );
  final EditPlant6Controller editPlant6Controller = Get.put(
    EditPlant6Controller(),
  );
  final EditPlant7Controller editPlant7Controller = Get.put(
    EditPlant7Controller(),
  );
  final EditPlant8Controller editPlant8Controller = Get.put(
    EditPlant8Controller(),
  );
  final EditPlant9Controller editPlant9Controller = Get.put(
    EditPlant9Controller(),
  );
  final EditPlant10Controller editPlant10Controller = Get.put(
    EditPlant10Controller(),
  );
  final EditPlant11Controller editPlant11Controller = Get.put(
    EditPlant11Controller(),
  );
  final EditPlant12Controller editPlant12Controller = Get.put(
    EditPlant12Controller(),
  );
  final EditPlant13Controller editPlant13Controller = Get.put(
    EditPlant13Controller(),
  );
  final EditPlant14Controller editPlant14Controller = Get.put(
    EditPlant14Controller(),
  );
  final EditPlant15Controller editPlant15Controller = Get.put(
    EditPlant15Controller(),
  );
  final EditPlant16Controller editPlant16Controller = Get.put(
    EditPlant16Controller(),
  );
  final EditPlant17Controller editPlant17Controller = Get.put(
    EditPlant17Controller(),
  );
  final EditPlant18Controller editPlant18Controller = Get.put(
    EditPlant18Controller(),
  );
  final EditPlant19Controller editPlant19Controller = Get.put(
    EditPlant19Controller(),
  );
  final EditPlant20Controller editPlant20Controller = Get.put(
    EditPlant20Controller(),
  );
  final EditPlant21Controller editPlant21Controller = Get.put(
    EditPlant21Controller(),
  );
  final EditPlant22Controller editPlant22Controller = Get.put(
    EditPlant22Controller(),
  );
  final EditPlant23Controller editPlant23Controller = Get.put(
    EditPlant23Controller(),
  );
  final EditPlant24Controller editPlant24Controller = Get.put(
    EditPlant24Controller(),
  );
  final EditPlant25Controller editPlant25Controller = Get.put(
    EditPlant25Controller(),
  );
  final EditPlant26Controller editPlant26Controller = Get.put(
    EditPlant26Controller(),
  );
  final EditPlant27Controller editPlant27Controller = Get.put(
    EditPlant27Controller(),
  );
  final EditPlant28Controller editPlant28Controller = Get.put(
    EditPlant28Controller(),
  );
  final EditPlant29Controller editPlant29Controller = Get.put(
    EditPlant29Controller(),
  );
  final EditPlant30Controller editPlant30Controller = Get.put(
    EditPlant30Controller(),
  );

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

  var surveys = <SurveyModel>[].obs;
  late var editSurvey;
  final DatabaseLocal dbLocal = DatabaseLocal();
  int? currentSurveyId;
  Future<void> fetchedSurveys() async {
    try {
      final fetchedSurveys = await dbLocal.getSurveys();
      surveys.assignAll(fetchedSurveys);
    } catch (e) {
      Get.snackbar('Erreur', 'Impossible de récupérer les données');
    }
  }

  Future<void> updateSurvey(SurveyModel survey) async {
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

  Future<SurveyModel?> getSurveyById(int id) async {
    var survey = await dbLocal.getSurveyById(id);
    if (survey != null) {
      editSurvey = survey; // Mettre à jour l'objet global
      editGeneralInformationController.tmController.text =
          editSurvey.tmController;
      editGeneralInformationController.lfssController.text =
          editSurvey.lfssController;
      editGeneralInformationController.lfsfController.text =
          editSurvey.lfsfController;
      editGeneralInformationController.fnController.text =
          editSurvey.fnController;

      editGeneralInformationController.selectedDatePage1.value =
          DateFormat('dd/MM/yyyy').parse(editSurvey.formattedDatePage1);

      editGeneralInformationController.selectedTimePage1.value =
          TimeOfDay.fromDateTime(
              DateFormat('HH:mm').parse(editSurvey.formattedTime));

      editGeneralInformationController.scController.text =
          editSurvey.scController;

      editGeneralInformationController.spaGPSAutoController.value =
          editSurvey.spaGPSAutoController;

      editGeneralInformationController.latGPSAutoController.value =
          editSurvey.latGPSAutoController;

      editGeneralInformationController.longGPSAutoController.value =
          editSurvey.longGPSAutoController;

      editGeneralInformationController.altGPSAutoController.value =
          editSurvey.altGPSAutoController;
      editGeneralInformationController.accGPSAutoController.value =
          editSurvey.accGPSAutoController;

      editGeneralInformationController.selectedOptionNorthSouth.value =
          editSurvey.selectedOptionNorthSouth;
      editGeneralInformationController.dlaController.text =
          editSurvey.dlaController;
      editGeneralInformationController.selectedOptionEastWest.value =
          editSurvey.selectedOptionEastWest;

      editGeneralInformationController.dloController.text =
          editSurvey.dloController;
      // Charger les valeurs enregistrées pour Pays, Région et District
      // Charger les valeurs enregistrées pour Pays, Région et District
      editGeneralInformationController.selectedInstitution.value =
          editSurvey.selectedInstitution;
      editGeneralInformationController.selectedCountry.value =
          editSurvey.selectedCountry;
      editGeneralInformationController.selectedCountry.value =
          editSurvey.selectedCountry;
      editGeneralInformationController.selectedRegion.value =
          editSurvey.selectedRegion;
      editGeneralInformationController.selectedDistrict.value =
          editSurvey.selectedDistrict;
      editGeneralInformationController.falGPSController.text =
          editSurvey.falGPSController;
      editGeneralInformationController.locationVillageController.text =
          editSurvey.locationVillageController;
      editGeneralInformationController.dtslfsController.text =
          editSurvey.dtslfsController;
      editGeneralInformationController.ncfpslfsController.text =
          editSurvey.ncfpslfsController;

      editGeneralInformationController.cropAgeController.text =
          editSurvey.cropAgeController;
      editGeneralInformationController.dCulController.text =
          editSurvey.dCulController;
      editGeneralInformationController.sdCulController.text =
          editSurvey.sdCulController;
      editGeneralInformationController.thdCulController.text =
          editSurvey.thdCulController;
      editGeneralInformationController.novController.text =
          editSurvey.novController;
      editGeneralInformationController.afsController.text =
          editSurvey.afsController;
      editGeneralInformationController.selectedFieldAreaUnit.value =
          editSurvey.selectedFieldAreaUnit;
      editGeneralInformationController.selectedFieldPlantingType.value =
          editSurvey.selectedFieldPlantingType;
      editGeneralInformationController.ninterfieldController.text =
          editSurvey.ninterfieldController;
      editImagePickerFarmController.editSelectedImageFarmPath.value =
          editSurvey.imageFarmPath;

      //plant1
      editPlant1Controller.selectedPlant1Cultivar.value =
          editSurvey.selectedPlant1Cultivar;
      editPlant1Controller.whiteflyCountChoicePlant1.value =
          editSurvey.whiteflyCountChoicePlant1;
      editPlant1Controller.tnawl1Plant1Controller.text =
          editSurvey.tnawl1Plant1Controller;
      editPlant1Controller.tnawl2Plant1Controller.text =
          editSurvey.tnawl2Plant1Controller;
      editPlant1Controller.tnawl3Plant1Controller.text =
          editSurvey.tnawl3Plant1Controller;
      editPlant1Controller.tnawl4Plant1Controller.text =
          editSurvey.tnawl4Plant1Controller;
      editPlant1Controller.tnawl5Plant1Controller.text =
          editSurvey.tnawl5Plant1Controller;
      editPlant1Controller.selectedCmdSymptomSeverityPlant1.value =
          editSurvey.selectedCmdSymptomSeverityPlant1;
      editPlant1Controller.selectedCmdInfectionSourcePlant1.value =
          editSurvey.selectedCmdInfectionSourcePlant1;
      editPlant1Controller.selectedCmdLeafSymptomLocationPlant1.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant1;
      editPlant1Controller.selectedCBSDLeafSymptomSeverityPlant1.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant1;
      editPlant1Controller.selectCBSDLeafSymptomLocationPlant1.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant1;
      editPlant1Controller.selectedCBSDStemSymptomSeverityPlant1.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant1;
      editPlant1Controller.selectedCBSDRootSymptomSeverityPlant1.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant1;
      editPlant1Controller.cmdSystemicityNISControllerPlant1.text =
          editSurvey.cmdSystemicityNISControllerPlant1;
      editPlant1Controller.cmdSystemicityTNSControllerPlant1.text =
          editSurvey.cmdSystemicityTNSControllerPlant1;

      // Vérification et conversion en booléen si nécessaire
      editPlant1Controller.mosaicCMDSymptomsPlant1Checked.value =
          editSurvey.mosaicCMDSymptomsPlant1Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant1Checked
              : editSurvey.mosaicCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant1Controller.leafDiscortionCMDSymptomsPlant1Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant1Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant1Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant1Controller.veinClearingCMDSymptomsPlant1Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant1Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant1Checked
              : editSurvey.veinClearingCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant1Controller.chloroticBlotchCMDSymptomsPlant1Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant1Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant1Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant1Controller.filiformsCMDSymptomsPlant1Checked.value =
          editSurvey.filiformsCMDSymptomsPlant1Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant1Checked
              : editSurvey.filiformsCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant1Controller.diebackCMDSymptomsPlant1Checked.value =
          editSurvey.diebackCMDSymptomsPlant1Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant1Checked
              : editSurvey.diebackCMDSymptomsPlant1Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant1Controller.cbsdAdditionalNotesPlant1Controller.text =
          editSurvey.cbsdAdditionalNotesPlant1Controller;
      editPlant1Controller.sbnPlant1Controller.text =
          editSurvey.sbnPlant1Controller;
      editPlant1Controller.msiPlant1Controller.text =
          editSurvey.msiPlant1Controller;
      editPlant1Controller.cmdAdditionalNotesPlant1Controller.text =
          editSurvey.cmdAdditionalNotesPlant1Controller;
      editImagePickerPlant1Controller.editSelectedImagePlant1Path.value =
          editSurvey.imagePath1;

      //plant2
      editPlant2Controller.selectedPlant2Cultivar.value =
          editSurvey.selectedPlant2Cultivar;
      editPlant2Controller.whiteflyCountChoicePlant2.value =
          editSurvey.whiteflyCountChoicePlant2;
      editPlant2Controller.tnawl1Plant2Controller.text =
          editSurvey.tnawl1Plant2Controller;
      editPlant2Controller.tnawl2Plant2Controller.text =
          editSurvey.tnawl2Plant2Controller;
      editPlant2Controller.tnawl3Plant2Controller.text =
          editSurvey.tnawl3Plant2Controller;
      editPlant2Controller.tnawl4Plant2Controller.text =
          editSurvey.tnawl4Plant2Controller;
      editPlant2Controller.tnawl5Plant2Controller.text =
          editSurvey.tnawl5Plant2Controller;
      editPlant2Controller.selectedCmdSymptomSeverityPlant2.value =
          editSurvey.selectedCmdSymptomSeverityPlant2;
      editPlant2Controller.selectedCmdInfectionSourcePlant2.value =
          editSurvey.selectedCmdInfectionSourcePlant2;
      editPlant2Controller.selectedCmdLeafSymptomLocationPlant2.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant2;
      editPlant2Controller.selectedCBSDLeafSymptomSeverityPlant2.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant2;
      editPlant2Controller.selectCBSDLeafSymptomLocationPlant2.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant2;
      editPlant2Controller.selectedCBSDStemSymptomSeverityPlant2.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant2;
      editPlant2Controller.selectedCBSDRootSymptomSeverityPlant2.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant2;
      editPlant2Controller.cmdSystemicityNISControllerPlant2.text =
          editSurvey.cmdSystemicityNISControllerPlant2;
      editPlant2Controller.cmdSystemicityTNSControllerPlant2.text =
          editSurvey.cmdSystemicityTNSControllerPlant2;

      // Vérification et conversion en booléen si nécessaire
      editPlant2Controller.mosaicCMDSymptomsPlant2Checked.value =
          editSurvey.mosaicCMDSymptomsPlant2Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant2Checked
              : editSurvey.mosaicCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant2Controller.leafDiscortionCMDSymptomsPlant2Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant2Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant2Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant2Controller.veinClearingCMDSymptomsPlant2Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant2Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant2Checked
              : editSurvey.veinClearingCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant2Controller.chloroticBlotchCMDSymptomsPlant2Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant2Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant2Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant2Controller.filiformsCMDSymptomsPlant2Checked.value =
          editSurvey.filiformsCMDSymptomsPlant2Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant2Checked
              : editSurvey.filiformsCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant2Controller.diebackCMDSymptomsPlant2Checked.value =
          editSurvey.diebackCMDSymptomsPlant2Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant2Checked
              : editSurvey.diebackCMDSymptomsPlant2Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant2Controller.cbsdAdditionalNotesPlant2Controller.text =
          editSurvey.cbsdAdditionalNotesPlant2Controller;
      editPlant2Controller.sbnPlant2Controller.text =
          editSurvey.sbnPlant2Controller;
      editPlant2Controller.msiPlant2Controller.text =
          editSurvey.msiPlant2Controller;
      editPlant2Controller.cmdAdditionalNotesPlant2Controller.text =
          editSurvey.cmdAdditionalNotesPlant2Controller;
      editImagePickerPlant2Controller.editSelectedImagePlant2Path.value =
          editSurvey.imagePath2;

      //plant3
      editPlant3Controller.selectedPlant3Cultivar.value =
          editSurvey.selectedPlant3Cultivar;
      editPlant3Controller.whiteflyCountChoicePlant3.value =
          editSurvey.whiteflyCountChoicePlant3;
      editPlant3Controller.tnawl1Plant3Controller.text =
          editSurvey.tnawl1Plant3Controller;
      editPlant3Controller.tnawl2Plant3Controller.text =
          editSurvey.tnawl2Plant3Controller;
      editPlant3Controller.tnawl3Plant3Controller.text =
          editSurvey.tnawl3Plant3Controller;
      editPlant3Controller.tnawl4Plant3Controller.text =
          editSurvey.tnawl4Plant3Controller;
      editPlant3Controller.tnawl5Plant3Controller.text =
          editSurvey.tnawl5Plant3Controller;
      editPlant3Controller.selectedCmdSymptomSeverityPlant3.value =
          editSurvey.selectedCmdSymptomSeverityPlant3;
      editPlant3Controller.selectedCmdInfectionSourcePlant3.value =
          editSurvey.selectedCmdInfectionSourcePlant3;
      editPlant3Controller.selectedCmdLeafSymptomLocationPlant3.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant3;
      editPlant3Controller.selectedCBSDLeafSymptomSeverityPlant3.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant3;
      editPlant3Controller.selectCBSDLeafSymptomLocationPlant3.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant3;
      editPlant3Controller.selectedCBSDStemSymptomSeverityPlant3.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant3;
      editPlant3Controller.selectedCBSDRootSymptomSeverityPlant3.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant3;
      editPlant3Controller.cmdSystemicityNISControllerPlant3.text =
          editSurvey.cmdSystemicityNISControllerPlant3;
      editPlant3Controller.cmdSystemicityTNSControllerPlant3.text =
          editSurvey.cmdSystemicityTNSControllerPlant3;

      // Vérification et conversion en booléen si nécessaire
      editPlant3Controller.mosaicCMDSymptomsPlant3Checked.value =
          editSurvey.mosaicCMDSymptomsPlant3Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant3Checked
              : editSurvey.mosaicCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant3Controller.leafDiscortionCMDSymptomsPlant3Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant3Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant3Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant3Controller.veinClearingCMDSymptomsPlant3Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant3Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant3Checked
              : editSurvey.veinClearingCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant3Controller.chloroticBlotchCMDSymptomsPlant3Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant3Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant3Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant3Controller.filiformsCMDSymptomsPlant3Checked.value =
          editSurvey.filiformsCMDSymptomsPlant3Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant3Checked
              : editSurvey.filiformsCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant3Controller.diebackCMDSymptomsPlant3Checked.value =
          editSurvey.diebackCMDSymptomsPlant3Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant3Checked
              : editSurvey.diebackCMDSymptomsPlant3Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant3Controller.cbsdAdditionalNotesPlant3Controller.text =
          editSurvey.cbsdAdditionalNotesPlant3Controller;
      editPlant3Controller.sbnPlant3Controller.text =
          editSurvey.sbnPlant3Controller;
      editPlant3Controller.msiPlant3Controller.text =
          editSurvey.msiPlant3Controller;
      editPlant3Controller.cmdAdditionalNotesPlant3Controller.text =
          editSurvey.cmdAdditionalNotesPlant3Controller;
      editImagePickerPlant3Controller.editSelectedImagePlant3Path.value =
          editSurvey.imagePath3;

      //plant4
      editPlant4Controller.selectedPlant4Cultivar.value =
          editSurvey.selectedPlant4Cultivar;
      editPlant4Controller.whiteflyCountChoicePlant4.value =
          editSurvey.whiteflyCountChoicePlant4;
      editPlant4Controller.tnawl1Plant4Controller.text =
          editSurvey.tnawl1Plant4Controller;
      editPlant4Controller.tnawl2Plant4Controller.text =
          editSurvey.tnawl2Plant4Controller;
      editPlant4Controller.tnawl3Plant4Controller.text =
          editSurvey.tnawl3Plant4Controller;
      editPlant4Controller.tnawl4Plant4Controller.text =
          editSurvey.tnawl4Plant4Controller;
      editPlant4Controller.tnawl5Plant4Controller.text =
          editSurvey.tnawl5Plant4Controller;
      editPlant4Controller.selectedCmdSymptomSeverityPlant4.value =
          editSurvey.selectedCmdSymptomSeverityPlant4;
      editPlant4Controller.selectedCmdInfectionSourcePlant4.value =
          editSurvey.selectedCmdInfectionSourcePlant4;
      editPlant4Controller.selectedCmdLeafSymptomLocationPlant4.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant4;
      editPlant4Controller.selectedCBSDLeafSymptomSeverityPlant4.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant4;
      editPlant4Controller.selectCBSDLeafSymptomLocationPlant4.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant4;
      editPlant4Controller.selectedCBSDStemSymptomSeverityPlant4.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant4;
      editPlant4Controller.selectedCBSDRootSymptomSeverityPlant4.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant4;
      editPlant4Controller.cmdSystemicityNISControllerPlant4.text =
          editSurvey.cmdSystemicityNISControllerPlant4;
      editPlant4Controller.cmdSystemicityTNSControllerPlant4.text =
          editSurvey.cmdSystemicityTNSControllerPlant4;

      // Vérification et conversion en booléen si nécessaire
      editPlant4Controller.mosaicCMDSymptomsPlant4Checked.value =
          editSurvey.mosaicCMDSymptomsPlant4Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant4Checked
              : editSurvey.mosaicCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant4Controller.leafDiscortionCMDSymptomsPlant4Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant4Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant4Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant4Controller.veinClearingCMDSymptomsPlant4Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant4Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant4Checked
              : editSurvey.veinClearingCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant4Controller.chloroticBlotchCMDSymptomsPlant4Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant4Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant4Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant4Controller.filiformsCMDSymptomsPlant4Checked.value =
          editSurvey.filiformsCMDSymptomsPlant4Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant4Checked
              : editSurvey.filiformsCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant4Controller.diebackCMDSymptomsPlant4Checked.value =
          editSurvey.diebackCMDSymptomsPlant4Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant4Checked
              : editSurvey.diebackCMDSymptomsPlant4Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant4Controller.cbsdAdditionalNotesPlant4Controller.text =
          editSurvey.cbsdAdditionalNotesPlant4Controller;
      editPlant4Controller.sbnPlant4Controller.text =
          editSurvey.sbnPlant4Controller;
      editPlant4Controller.msiPlant4Controller.text =
          editSurvey.msiPlant4Controller;
      editPlant4Controller.cmdAdditionalNotesPlant4Controller.text =
          editSurvey.cmdAdditionalNotesPlant4Controller;
      editImagePickerPlant4Controller.editSelectedImagePlant4Path.value =
          editSurvey.imagePath4;

      //plant5
      editPlant5Controller.selectedPlant5Cultivar.value =
          editSurvey.selectedPlant5Cultivar;
      editPlant5Controller.whiteflyCountChoicePlant5.value =
          editSurvey.whiteflyCountChoicePlant5;
      editPlant5Controller.tnawl1Plant5Controller.text =
          editSurvey.tnawl1Plant5Controller;
      editPlant5Controller.tnawl2Plant5Controller.text =
          editSurvey.tnawl2Plant5Controller;
      editPlant5Controller.tnawl3Plant5Controller.text =
          editSurvey.tnawl3Plant5Controller;
      editPlant5Controller.tnawl4Plant5Controller.text =
          editSurvey.tnawl4Plant5Controller;
      editPlant5Controller.tnawl5Plant5Controller.text =
          editSurvey.tnawl5Plant5Controller;
      editPlant5Controller.selectedCmdSymptomSeverityPlant5.value =
          editSurvey.selectedCmdSymptomSeverityPlant5;
      editPlant5Controller.selectedCmdInfectionSourcePlant5.value =
          editSurvey.selectedCmdInfectionSourcePlant5;
      editPlant5Controller.selectedCmdLeafSymptomLocationPlant5.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant5;
      editPlant5Controller.selectedCBSDLeafSymptomSeverityPlant5.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant5;
      editPlant5Controller.selectCBSDLeafSymptomLocationPlant5.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant5;
      editPlant5Controller.selectedCBSDStemSymptomSeverityPlant5.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant5;
      editPlant5Controller.selectedCBSDRootSymptomSeverityPlant5.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant5;
      editPlant5Controller.cmdSystemicityNISControllerPlant5.text =
          editSurvey.cmdSystemicityNISControllerPlant5;
      editPlant5Controller.cmdSystemicityTNSControllerPlant5.text =
          editSurvey.cmdSystemicityTNSControllerPlant5;

      // Vérification et conversion en booléen si nécessaire
      editPlant5Controller.mosaicCMDSymptomsPlant5Checked.value =
          editSurvey.mosaicCMDSymptomsPlant5Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant5Checked
              : editSurvey.mosaicCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant5Controller.leafDiscortionCMDSymptomsPlant5Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant5Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant5Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant5Controller.veinClearingCMDSymptomsPlant5Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant5Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant5Checked
              : editSurvey.veinClearingCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant5Controller.chloroticBlotchCMDSymptomsPlant5Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant5Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant5Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant5Controller.filiformsCMDSymptomsPlant5Checked.value =
          editSurvey.filiformsCMDSymptomsPlant5Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant5Checked
              : editSurvey.filiformsCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant5Controller.diebackCMDSymptomsPlant5Checked.value =
          editSurvey.diebackCMDSymptomsPlant5Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant5Checked
              : editSurvey.diebackCMDSymptomsPlant5Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant5Controller.cbsdAdditionalNotesPlant5Controller.text =
          editSurvey.cbsdAdditionalNotesPlant5Controller;
      editPlant5Controller.sbnPlant5Controller.text =
          editSurvey.sbnPlant5Controller;
      editPlant5Controller.msiPlant5Controller.text =
          editSurvey.msiPlant5Controller;
      editPlant5Controller.cmdAdditionalNotesPlant5Controller.text =
          editSurvey.cmdAdditionalNotesPlant5Controller;
      editImagePickerPlant5Controller.editSelectedImagePlant5Path.value =
          editSurvey.imagePath5;

      //plant6
      editPlant6Controller.selectedPlant6Cultivar.value =
          editSurvey.selectedPlant6Cultivar;
      editPlant6Controller.whiteflyCountChoicePlant6.value =
          editSurvey.whiteflyCountChoicePlant6;
      editPlant6Controller.tnawl1Plant6Controller.text =
          editSurvey.tnawl1Plant6Controller;
      editPlant6Controller.tnawl2Plant6Controller.text =
          editSurvey.tnawl2Plant6Controller;
      editPlant6Controller.tnawl3Plant6Controller.text =
          editSurvey.tnawl3Plant6Controller;
      editPlant6Controller.tnawl4Plant6Controller.text =
          editSurvey.tnawl4Plant6Controller;
      editPlant6Controller.tnawl5Plant6Controller.text =
          editSurvey.tnawl5Plant6Controller;
      editPlant6Controller.selectedCmdSymptomSeverityPlant6.value =
          editSurvey.selectedCmdSymptomSeverityPlant6;
      editPlant6Controller.selectedCmdInfectionSourcePlant6.value =
          editSurvey.selectedCmdInfectionSourcePlant6;
      editPlant6Controller.selectedCmdLeafSymptomLocationPlant6.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant6;
      editPlant6Controller.selectedCBSDLeafSymptomSeverityPlant6.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant6;
      editPlant6Controller.selectCBSDLeafSymptomLocationPlant6.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant6;
      editPlant6Controller.selectedCBSDStemSymptomSeverityPlant6.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant6;
      editPlant6Controller.selectedCBSDRootSymptomSeverityPlant6.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant6;
      editPlant6Controller.cmdSystemicityNISControllerPlant6.text =
          editSurvey.cmdSystemicityNISControllerPlant6;
      editPlant6Controller.cmdSystemicityTNSControllerPlant6.text =
          editSurvey.cmdSystemicityTNSControllerPlant6;

      // Vérification et conversion en booléen si nécessaire
      editPlant6Controller.mosaicCMDSymptomsPlant6Checked.value =
          editSurvey.mosaicCMDSymptomsPlant6Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant6Checked
              : editSurvey.mosaicCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant6Controller.leafDiscortionCMDSymptomsPlant6Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant6Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant6Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant6Controller.veinClearingCMDSymptomsPlant6Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant6Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant6Checked
              : editSurvey.veinClearingCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant6Controller.chloroticBlotchCMDSymptomsPlant6Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant6Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant6Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant6Controller.filiformsCMDSymptomsPlant6Checked.value =
          editSurvey.filiformsCMDSymptomsPlant6Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant6Checked
              : editSurvey.filiformsCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant6Controller.diebackCMDSymptomsPlant6Checked.value =
          editSurvey.diebackCMDSymptomsPlant6Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant6Checked
              : editSurvey.diebackCMDSymptomsPlant6Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant6Controller.cbsdAdditionalNotesPlant6Controller.text =
          editSurvey.cbsdAdditionalNotesPlant6Controller;
      editPlant6Controller.sbnPlant6Controller.text =
          editSurvey.sbnPlant6Controller;
      editPlant6Controller.msiPlant6Controller.text =
          editSurvey.msiPlant6Controller;
      editPlant6Controller.cmdAdditionalNotesPlant6Controller.text =
          editSurvey.cmdAdditionalNotesPlant6Controller;
      editImagePickerPlant6Controller.editSelectedImagePlant6Path.value =
          editSurvey.imagePath6;

      //plant7
      editPlant7Controller.selectedPlant7Cultivar.value =
          editSurvey.selectedPlant7Cultivar;
      editPlant7Controller.whiteflyCountChoicePlant7.value =
          editSurvey.whiteflyCountChoicePlant7;
      editPlant7Controller.tnawl1Plant7Controller.text =
          editSurvey.tnawl1Plant7Controller;
      editPlant7Controller.tnawl2Plant7Controller.text =
          editSurvey.tnawl2Plant7Controller;
      editPlant7Controller.tnawl3Plant7Controller.text =
          editSurvey.tnawl3Plant7Controller;
      editPlant7Controller.tnawl4Plant7Controller.text =
          editSurvey.tnawl4Plant7Controller;
      editPlant7Controller.tnawl5Plant7Controller.text =
          editSurvey.tnawl5Plant7Controller;
      editPlant7Controller.selectedCmdSymptomSeverityPlant7.value =
          editSurvey.selectedCmdSymptomSeverityPlant7;
      editPlant7Controller.selectedCmdInfectionSourcePlant7.value =
          editSurvey.selectedCmdInfectionSourcePlant7;
      editPlant7Controller.selectedCmdLeafSymptomLocationPlant7.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant7;
      editPlant7Controller.selectedCBSDLeafSymptomSeverityPlant7.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant7;
      editPlant7Controller.selectCBSDLeafSymptomLocationPlant7.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant7;
      editPlant7Controller.selectedCBSDStemSymptomSeverityPlant7.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant7;
      editPlant7Controller.selectedCBSDRootSymptomSeverityPlant7.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant7;
      editPlant7Controller.cmdSystemicityNISControllerPlant7.text =
          editSurvey.cmdSystemicityNISControllerPlant7;
      editPlant7Controller.cmdSystemicityTNSControllerPlant7.text =
          editSurvey.cmdSystemicityTNSControllerPlant7;

      // Vérification et conversion en booléen si nécessaire
      editPlant7Controller.mosaicCMDSymptomsPlant7Checked.value =
          editSurvey.mosaicCMDSymptomsPlant7Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant7Checked
              : editSurvey.mosaicCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant7Controller.leafDiscortionCMDSymptomsPlant7Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant7Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant7Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant7Controller.veinClearingCMDSymptomsPlant7Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant7Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant7Checked
              : editSurvey.veinClearingCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant7Controller.chloroticBlotchCMDSymptomsPlant7Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant7Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant7Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant7Controller.filiformsCMDSymptomsPlant7Checked.value =
          editSurvey.filiformsCMDSymptomsPlant7Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant7Checked
              : editSurvey.filiformsCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant7Controller.diebackCMDSymptomsPlant7Checked.value =
          editSurvey.diebackCMDSymptomsPlant7Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant7Checked
              : editSurvey.diebackCMDSymptomsPlant7Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant7Controller.cbsdAdditionalNotesPlant7Controller.text =
          editSurvey.cbsdAdditionalNotesPlant7Controller;
      editPlant7Controller.sbnPlant7Controller.text =
          editSurvey.sbnPlant7Controller;
      editPlant7Controller.msiPlant7Controller.text =
          editSurvey.msiPlant7Controller;
      editPlant7Controller.cmdAdditionalNotesPlant7Controller.text =
          editSurvey.cmdAdditionalNotesPlant7Controller;
      editImagePickerPlant7Controller.editSelectedImagePlant7Path.value =
          editSurvey.imagePath7;

      //plant8
      editPlant8Controller.selectedPlant8Cultivar.value =
          editSurvey.selectedPlant8Cultivar;
      editPlant8Controller.whiteflyCountChoicePlant8.value =
          editSurvey.whiteflyCountChoicePlant8;
      editPlant8Controller.tnawl1Plant8Controller.text =
          editSurvey.tnawl1Plant8Controller;
      editPlant8Controller.tnawl2Plant8Controller.text =
          editSurvey.tnawl2Plant8Controller;
      editPlant8Controller.tnawl3Plant8Controller.text =
          editSurvey.tnawl3Plant8Controller;
      editPlant8Controller.tnawl4Plant8Controller.text =
          editSurvey.tnawl4Plant8Controller;
      editPlant8Controller.tnawl5Plant8Controller.text =
          editSurvey.tnawl5Plant8Controller;
      editPlant8Controller.selectedCmdSymptomSeverityPlant8.value =
          editSurvey.selectedCmdSymptomSeverityPlant8;
      editPlant8Controller.selectedCmdInfectionSourcePlant8.value =
          editSurvey.selectedCmdInfectionSourcePlant8;
      editPlant8Controller.selectedCmdLeafSymptomLocationPlant8.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant8;
      editPlant8Controller.selectedCBSDLeafSymptomSeverityPlant8.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant8;
      editPlant8Controller.selectCBSDLeafSymptomLocationPlant8.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant8;
      editPlant8Controller.selectedCBSDStemSymptomSeverityPlant8.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant8;
      editPlant8Controller.selectedCBSDRootSymptomSeverityPlant8.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant8;
      editPlant8Controller.cmdSystemicityNISControllerPlant8.text =
          editSurvey.cmdSystemicityNISControllerPlant8;
      editPlant8Controller.cmdSystemicityTNSControllerPlant8.text =
          editSurvey.cmdSystemicityTNSControllerPlant8;

      // Vérification et conversion en booléen si nécessaire
      editPlant8Controller.mosaicCMDSymptomsPlant8Checked.value =
          editSurvey.mosaicCMDSymptomsPlant8Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant8Checked
              : editSurvey.mosaicCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant8Controller.leafDiscortionCMDSymptomsPlant8Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant8Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant8Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant8Controller.veinClearingCMDSymptomsPlant8Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant8Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant8Checked
              : editSurvey.veinClearingCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant8Controller.chloroticBlotchCMDSymptomsPlant8Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant8Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant8Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant8Controller.filiformsCMDSymptomsPlant8Checked.value =
          editSurvey.filiformsCMDSymptomsPlant8Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant8Checked
              : editSurvey.filiformsCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant8Controller.diebackCMDSymptomsPlant8Checked.value =
          editSurvey.diebackCMDSymptomsPlant8Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant8Checked
              : editSurvey.diebackCMDSymptomsPlant8Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant8Controller.cbsdAdditionalNotesPlant8Controller.text =
          editSurvey.cbsdAdditionalNotesPlant8Controller;
      editPlant8Controller.sbnPlant8Controller.text =
          editSurvey.sbnPlant8Controller;
      editPlant8Controller.msiPlant8Controller.text =
          editSurvey.msiPlant8Controller;
      editPlant8Controller.cmdAdditionalNotesPlant8Controller.text =
          editSurvey.cmdAdditionalNotesPlant8Controller;
      editImagePickerPlant8Controller.editSelectedImagePlant8Path.value =
          editSurvey.imagePath8;

      //plant9
      editPlant9Controller.selectedPlant9Cultivar.value =
          editSurvey.selectedPlant9Cultivar;
      editPlant9Controller.whiteflyCountChoicePlant9.value =
          editSurvey.whiteflyCountChoicePlant9;
      editPlant9Controller.tnawl1Plant9Controller.text =
          editSurvey.tnawl1Plant9Controller;
      editPlant9Controller.tnawl2Plant9Controller.text =
          editSurvey.tnawl2Plant9Controller;
      editPlant9Controller.tnawl3Plant9Controller.text =
          editSurvey.tnawl3Plant9Controller;
      editPlant9Controller.tnawl4Plant9Controller.text =
          editSurvey.tnawl4Plant9Controller;
      editPlant9Controller.tnawl5Plant9Controller.text =
          editSurvey.tnawl5Plant9Controller;
      editPlant9Controller.selectedCmdSymptomSeverityPlant9.value =
          editSurvey.selectedCmdSymptomSeverityPlant9;
      editPlant9Controller.selectedCmdInfectionSourcePlant9.value =
          editSurvey.selectedCmdInfectionSourcePlant9;
      editPlant9Controller.selectedCmdLeafSymptomLocationPlant9.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant9;
      editPlant9Controller.selectedCBSDLeafSymptomSeverityPlant9.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant9;
      editPlant9Controller.selectCBSDLeafSymptomLocationPlant9.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant9;
      editPlant9Controller.selectedCBSDStemSymptomSeverityPlant9.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant9;
      editPlant9Controller.selectedCBSDRootSymptomSeverityPlant9.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant9;
      editPlant9Controller.cmdSystemicityNISControllerPlant9.text =
          editSurvey.cmdSystemicityNISControllerPlant9;
      editPlant9Controller.cmdSystemicityTNSControllerPlant9.text =
          editSurvey.cmdSystemicityTNSControllerPlant9;

      // Vérification et conversion en booléen si nécessaire
      editPlant9Controller.mosaicCMDSymptomsPlant9Checked.value =
          editSurvey.mosaicCMDSymptomsPlant9Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant9Checked
              : editSurvey.mosaicCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant9Controller.leafDiscortionCMDSymptomsPlant9Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant9Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant9Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant9Controller.veinClearingCMDSymptomsPlant9Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant9Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant9Checked
              : editSurvey.veinClearingCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant9Controller.chloroticBlotchCMDSymptomsPlant9Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant9Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant9Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant9Controller.filiformsCMDSymptomsPlant9Checked.value =
          editSurvey.filiformsCMDSymptomsPlant9Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant9Checked
              : editSurvey.filiformsCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant9Controller.diebackCMDSymptomsPlant9Checked.value =
          editSurvey.diebackCMDSymptomsPlant9Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant9Checked
              : editSurvey.diebackCMDSymptomsPlant9Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant9Controller.cbsdAdditionalNotesPlant9Controller.text =
          editSurvey.cbsdAdditionalNotesPlant9Controller;
      editPlant9Controller.sbnPlant9Controller.text =
          editSurvey.sbnPlant9Controller;
      editPlant9Controller.msiPlant9Controller.text =
          editSurvey.msiPlant9Controller;
      editPlant9Controller.cmdAdditionalNotesPlant9Controller.text =
          editSurvey.cmdAdditionalNotesPlant9Controller;
      editImagePickerPlant9Controller.editSelectedImagePlant9Path.value =
          editSurvey.imagePath9;

      //plant10
      editPlant10Controller.selectedPlant10Cultivar.value =
          editSurvey.selectedPlant10Cultivar;
      editPlant10Controller.whiteflyCountChoicePlant10.value =
          editSurvey.whiteflyCountChoicePlant10;
      editPlant10Controller.tnawl1Plant10Controller.text =
          editSurvey.tnawl1Plant10Controller;
      editPlant10Controller.tnawl2Plant10Controller.text =
          editSurvey.tnawl2Plant10Controller;
      editPlant10Controller.tnawl3Plant10Controller.text =
          editSurvey.tnawl3Plant10Controller;
      editPlant10Controller.tnawl4Plant10Controller.text =
          editSurvey.tnawl4Plant10Controller;
      editPlant10Controller.tnawl5Plant10Controller.text =
          editSurvey.tnawl5Plant10Controller;
      editPlant10Controller.selectedCmdSymptomSeverityPlant10.value =
          editSurvey.selectedCmdSymptomSeverityPlant10;
      editPlant10Controller.selectedCmdInfectionSourcePlant10.value =
          editSurvey.selectedCmdInfectionSourcePlant10;
      editPlant10Controller.selectedCmdLeafSymptomLocationPlant10.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant10;
      editPlant10Controller.selectedCBSDLeafSymptomSeverityPlant10.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant10;
      editPlant10Controller.selectCBSDLeafSymptomLocationPlant10.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant10;
      editPlant10Controller.selectedCBSDStemSymptomSeverityPlant10.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant10;
      editPlant10Controller.selectedCBSDRootSymptomSeverityPlant10.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant10;
      editPlant10Controller.cmdSystemicityNISControllerPlant10.text =
          editSurvey.cmdSystemicityNISControllerPlant10;
      editPlant10Controller.cmdSystemicityTNSControllerPlant10.text =
          editSurvey.cmdSystemicityTNSControllerPlant10;

      // Vérification et conversion en booléen si nécessaire
      editPlant10Controller.mosaicCMDSymptomsPlant10Checked.value =
          editSurvey.mosaicCMDSymptomsPlant10Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant10Checked
              : editSurvey.mosaicCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant10Controller.leafDiscortionCMDSymptomsPlant10Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant10Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant10Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant10Controller.veinClearingCMDSymptomsPlant10Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant10Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant10Checked
              : editSurvey.veinClearingCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant10Controller.chloroticBlotchCMDSymptomsPlant10Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant10Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant10Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant10Controller.filiformsCMDSymptomsPlant10Checked.value =
          editSurvey.filiformsCMDSymptomsPlant10Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant10Checked
              : editSurvey.filiformsCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant10Controller.diebackCMDSymptomsPlant10Checked.value =
          editSurvey.diebackCMDSymptomsPlant10Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant10Checked
              : editSurvey.diebackCMDSymptomsPlant10Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant10Controller.cbsdAdditionalNotesPlant10Controller.text =
          editSurvey.cbsdAdditionalNotesPlant10Controller;
      editPlant10Controller.sbnPlant10Controller.text =
          editSurvey.sbnPlant10Controller;
      editPlant10Controller.msiPlant10Controller.text =
          editSurvey.msiPlant10Controller;
      editPlant10Controller.cmdAdditionalNotesPlant10Controller.text =
          editSurvey.cmdAdditionalNotesPlant10Controller;
      editImagePickerPlant10Controller.editSelectedImagePlant10Path.value =
          editSurvey.imagePath10;

      //plant11
      editPlant11Controller.selectedPlant11Cultivar.value =
          editSurvey.selectedPlant11Cultivar;
      editPlant11Controller.whiteflyCountChoicePlant11.value =
          editSurvey.whiteflyCountChoicePlant11;
      editPlant11Controller.tnawl1Plant11Controller.text =
          editSurvey.tnawl1Plant11Controller;
      editPlant11Controller.tnawl2Plant11Controller.text =
          editSurvey.tnawl2Plant11Controller;
      editPlant11Controller.tnawl3Plant11Controller.text =
          editSurvey.tnawl3Plant11Controller;
      editPlant11Controller.tnawl4Plant11Controller.text =
          editSurvey.tnawl4Plant11Controller;
      editPlant11Controller.tnawl5Plant11Controller.text =
          editSurvey.tnawl5Plant11Controller;
      editPlant11Controller.selectedCmdSymptomSeverityPlant11.value =
          editSurvey.selectedCmdSymptomSeverityPlant11;
      editPlant11Controller.selectedCmdInfectionSourcePlant11.value =
          editSurvey.selectedCmdInfectionSourcePlant11;
      editPlant11Controller.selectedCmdLeafSymptomLocationPlant11.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant11;
      editPlant11Controller.selectedCBSDLeafSymptomSeverityPlant11.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant11;
      editPlant11Controller.selectCBSDLeafSymptomLocationPlant11.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant11;
      editPlant11Controller.selectedCBSDStemSymptomSeverityPlant11.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant11;
      editPlant11Controller.selectedCBSDRootSymptomSeverityPlant11.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant11;
      editPlant11Controller.cmdSystemicityNISControllerPlant11.text =
          editSurvey.cmdSystemicityNISControllerPlant11;
      editPlant11Controller.cmdSystemicityTNSControllerPlant11.text =
          editSurvey.cmdSystemicityTNSControllerPlant11;

      // Vérification et conversion en booléen si nécessaire
      editPlant11Controller.mosaicCMDSymptomsPlant11Checked.value =
          editSurvey.mosaicCMDSymptomsPlant11Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant11Checked
              : editSurvey.mosaicCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant11Controller.leafDiscortionCMDSymptomsPlant11Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant11Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant11Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant11Controller.veinClearingCMDSymptomsPlant11Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant11Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant11Checked
              : editSurvey.veinClearingCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant11Controller.chloroticBlotchCMDSymptomsPlant11Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant11Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant11Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant11Controller.filiformsCMDSymptomsPlant11Checked.value =
          editSurvey.filiformsCMDSymptomsPlant11Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant11Checked
              : editSurvey.filiformsCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant11Controller.diebackCMDSymptomsPlant11Checked.value =
          editSurvey.diebackCMDSymptomsPlant11Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant11Checked
              : editSurvey.diebackCMDSymptomsPlant11Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant11Controller.cbsdAdditionalNotesPlant11Controller.text =
          editSurvey.cbsdAdditionalNotesPlant11Controller;
      editPlant11Controller.sbnPlant11Controller.text =
          editSurvey.sbnPlant11Controller;
      editPlant11Controller.msiPlant11Controller.text =
          editSurvey.msiPlant11Controller;
      editPlant11Controller.cmdAdditionalNotesPlant11Controller.text =
          editSurvey.cmdAdditionalNotesPlant11Controller;

      //  if (editSurvey.imagePath11 != null && editSurvey.imagePath11.isNotEmpty) {
      //         editImagePickerPlant11Controller.editSelectedImagePlant11Path.value = editSurvey.imagePath11;
      //         print("✅ Chemin mis à jour : ${editSurvey.imagePath11}");
      //   } else {
      //         editImagePickerPlant11Controller.editSelectedImagePlant11Path.value = '';
      //          print("⚠️ imagePath11 est vide ou null.");
      //   }
      editImagePickerPlant11Controller.editSelectedImagePlant11Path.value =
          editSurvey.imagePath11;
      //plant12
      editPlant12Controller.selectedPlant12Cultivar.value =
          editSurvey.selectedPlant12Cultivar;
      editPlant12Controller.whiteflyCountChoicePlant12.value =
          editSurvey.whiteflyCountChoicePlant12;
      editPlant12Controller.tnawl1Plant12Controller.text =
          editSurvey.tnawl1Plant12Controller;
      editPlant12Controller.tnawl2Plant12Controller.text =
          editSurvey.tnawl2Plant12Controller;
      editPlant12Controller.tnawl3Plant12Controller.text =
          editSurvey.tnawl3Plant12Controller;
      editPlant12Controller.tnawl4Plant12Controller.text =
          editSurvey.tnawl4Plant12Controller;
      editPlant12Controller.tnawl5Plant12Controller.text =
          editSurvey.tnawl5Plant12Controller;
      editPlant12Controller.selectedCmdSymptomSeverityPlant12.value =
          editSurvey.selectedCmdSymptomSeverityPlant12;
      editPlant12Controller.selectedCmdInfectionSourcePlant12.value =
          editSurvey.selectedCmdInfectionSourcePlant12;
      editPlant12Controller.selectedCmdLeafSymptomLocationPlant12.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant12;
      editPlant12Controller.selectedCBSDLeafSymptomSeverityPlant12.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant12;
      editPlant12Controller.selectCBSDLeafSymptomLocationPlant12.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant12;
      editPlant12Controller.selectedCBSDStemSymptomSeverityPlant12.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant12;
      editPlant12Controller.selectedCBSDRootSymptomSeverityPlant12.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant12;
      editPlant12Controller.cmdSystemicityNISControllerPlant12.text =
          editSurvey.cmdSystemicityNISControllerPlant12;
      editPlant12Controller.cmdSystemicityTNSControllerPlant12.text =
          editSurvey.cmdSystemicityTNSControllerPlant12;

      // Vérification et conversion en booléen si nécessaire
      editPlant12Controller.mosaicCMDSymptomsPlant12Checked.value =
          editSurvey.mosaicCMDSymptomsPlant12Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant12Checked
              : editSurvey.mosaicCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant12Controller.leafDiscortionCMDSymptomsPlant12Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant12Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant12Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant12Controller.veinClearingCMDSymptomsPlant12Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant12Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant12Checked
              : editSurvey.veinClearingCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant12Controller.chloroticBlotchCMDSymptomsPlant12Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant12Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant12Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant12Controller.filiformsCMDSymptomsPlant12Checked.value =
          editSurvey.filiformsCMDSymptomsPlant12Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant12Checked
              : editSurvey.filiformsCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant12Controller.diebackCMDSymptomsPlant12Checked.value =
          editSurvey.diebackCMDSymptomsPlant12Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant12Checked
              : editSurvey.diebackCMDSymptomsPlant12Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant12Controller.cbsdAdditionalNotesPlant12Controller.text =
          editSurvey.cbsdAdditionalNotesPlant12Controller;
      editPlant12Controller.sbnPlant12Controller.text =
          editSurvey.sbnPlant12Controller;
      editPlant12Controller.msiPlant12Controller.text =
          editSurvey.msiPlant12Controller;
      editPlant12Controller.cmdAdditionalNotesPlant12Controller.text =
          editSurvey.cmdAdditionalNotesPlant12Controller;
      editImagePickerPlant12Controller.editSelectedImagePlant12Path.value =
          editSurvey.imagePath12;

      //plant13
      editPlant13Controller.selectedPlant13Cultivar.value =
          editSurvey.selectedPlant13Cultivar;
      editPlant13Controller.whiteflyCountChoicePlant13.value =
          editSurvey.whiteflyCountChoicePlant13;
      editPlant13Controller.tnawl1Plant13Controller.text =
          editSurvey.tnawl1Plant13Controller;
      editPlant13Controller.tnawl2Plant13Controller.text =
          editSurvey.tnawl2Plant13Controller;
      editPlant13Controller.tnawl3Plant13Controller.text =
          editSurvey.tnawl3Plant13Controller;
      editPlant13Controller.tnawl4Plant13Controller.text =
          editSurvey.tnawl4Plant13Controller;
      editPlant13Controller.tnawl5Plant13Controller.text =
          editSurvey.tnawl5Plant13Controller;
      editPlant13Controller.selectedCmdSymptomSeverityPlant13.value =
          editSurvey.selectedCmdSymptomSeverityPlant13;
      editPlant13Controller.selectedCmdInfectionSourcePlant13.value =
          editSurvey.selectedCmdInfectionSourcePlant13;
      editPlant13Controller.selectedCmdLeafSymptomLocationPlant13.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant13;
      editPlant13Controller.selectedCBSDLeafSymptomSeverityPlant13.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant13;
      editPlant13Controller.selectCBSDLeafSymptomLocationPlant13.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant13;
      editPlant13Controller.selectedCBSDStemSymptomSeverityPlant13.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant13;
      editPlant13Controller.selectedCBSDRootSymptomSeverityPlant13.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant13;
      editPlant13Controller.cmdSystemicityNISControllerPlant13.text =
          editSurvey.cmdSystemicityNISControllerPlant13;
      editPlant13Controller.cmdSystemicityTNSControllerPlant13.text =
          editSurvey.cmdSystemicityTNSControllerPlant13;

      // Vérification et conversion en booléen si nécessaire
      editPlant13Controller.mosaicCMDSymptomsPlant13Checked.value =
          editSurvey.mosaicCMDSymptomsPlant13Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant13Checked
              : editSurvey.mosaicCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant13Controller.leafDiscortionCMDSymptomsPlant13Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant13Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant13Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant13Controller.veinClearingCMDSymptomsPlant13Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant13Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant13Checked
              : editSurvey.veinClearingCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant13Controller.chloroticBlotchCMDSymptomsPlant13Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant13Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant13Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant13Controller.filiformsCMDSymptomsPlant13Checked.value =
          editSurvey.filiformsCMDSymptomsPlant13Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant13Checked
              : editSurvey.filiformsCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant13Controller.diebackCMDSymptomsPlant13Checked.value =
          editSurvey.diebackCMDSymptomsPlant13Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant13Checked
              : editSurvey.diebackCMDSymptomsPlant13Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant13Controller.cbsdAdditionalNotesPlant13Controller.text =
          editSurvey.cbsdAdditionalNotesPlant13Controller;
      editPlant13Controller.sbnPlant13Controller.text =
          editSurvey.sbnPlant13Controller;
      editPlant13Controller.msiPlant13Controller.text =
          editSurvey.msiPlant13Controller;
      editPlant13Controller.cmdAdditionalNotesPlant13Controller.text =
          editSurvey.cmdAdditionalNotesPlant13Controller;
      editImagePickerPlant13Controller.editSelectedImagePlant13Path.value =
          editSurvey.imagePath13;

      //plant14
      editPlant14Controller.selectedPlant14Cultivar.value =
          editSurvey.selectedPlant14Cultivar;
      editPlant14Controller.whiteflyCountChoicePlant14.value =
          editSurvey.whiteflyCountChoicePlant14;
      editPlant14Controller.tnawl1Plant14Controller.text =
          editSurvey.tnawl1Plant14Controller;
      editPlant14Controller.tnawl2Plant14Controller.text =
          editSurvey.tnawl2Plant14Controller;
      editPlant14Controller.tnawl3Plant14Controller.text =
          editSurvey.tnawl3Plant14Controller;
      editPlant14Controller.tnawl4Plant14Controller.text =
          editSurvey.tnawl4Plant14Controller;
      editPlant14Controller.tnawl5Plant14Controller.text =
          editSurvey.tnawl5Plant14Controller;
      editPlant14Controller.selectedCmdSymptomSeverityPlant14.value =
          editSurvey.selectedCmdSymptomSeverityPlant14;
      editPlant14Controller.selectedCmdInfectionSourcePlant14.value =
          editSurvey.selectedCmdInfectionSourcePlant14;
      editPlant14Controller.selectedCmdLeafSymptomLocationPlant14.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant14;
      editPlant14Controller.selectedCBSDLeafSymptomSeverityPlant14.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant14;
      editPlant14Controller.selectCBSDLeafSymptomLocationPlant14.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant14;
      editPlant14Controller.selectedCBSDStemSymptomSeverityPlant14.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant14;
      editPlant14Controller.selectedCBSDRootSymptomSeverityPlant14.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant14;
      editPlant14Controller.cmdSystemicityNISControllerPlant14.text =
          editSurvey.cmdSystemicityNISControllerPlant14;
      editPlant14Controller.cmdSystemicityTNSControllerPlant14.text =
          editSurvey.cmdSystemicityTNSControllerPlant14;

      // Vérification et conversion en booléen si nécessaire
      editPlant14Controller.mosaicCMDSymptomsPlant14Checked.value =
          editSurvey.mosaicCMDSymptomsPlant14Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant14Checked
              : editSurvey.mosaicCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant14Controller.leafDiscortionCMDSymptomsPlant14Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant14Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant14Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant14Controller.veinClearingCMDSymptomsPlant14Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant14Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant14Checked
              : editSurvey.veinClearingCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant14Controller.chloroticBlotchCMDSymptomsPlant14Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant14Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant14Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant14Controller.filiformsCMDSymptomsPlant14Checked.value =
          editSurvey.filiformsCMDSymptomsPlant14Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant14Checked
              : editSurvey.filiformsCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant14Controller.diebackCMDSymptomsPlant14Checked.value =
          editSurvey.diebackCMDSymptomsPlant14Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant14Checked
              : editSurvey.diebackCMDSymptomsPlant14Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant14Controller.cbsdAdditionalNotesPlant14Controller.text =
          editSurvey.cbsdAdditionalNotesPlant14Controller;
      editPlant14Controller.sbnPlant14Controller.text =
          editSurvey.sbnPlant14Controller;
      editPlant14Controller.msiPlant14Controller.text =
          editSurvey.msiPlant14Controller;
      editPlant14Controller.cmdAdditionalNotesPlant14Controller.text =
          editSurvey.cmdAdditionalNotesPlant14Controller;
      editImagePickerPlant14Controller.editSelectedImagePlant14Path.value =
          editSurvey.imagePath14;

      //plant15
      editPlant15Controller.selectedPlant15Cultivar.value =
          editSurvey.selectedPlant15Cultivar;
      editPlant15Controller.whiteflyCountChoicePlant15.value =
          editSurvey.whiteflyCountChoicePlant15;
      editPlant15Controller.tnawl1Plant15Controller.text =
          editSurvey.tnawl1Plant15Controller;
      editPlant15Controller.tnawl2Plant15Controller.text =
          editSurvey.tnawl2Plant15Controller;
      editPlant15Controller.tnawl3Plant15Controller.text =
          editSurvey.tnawl3Plant15Controller;
      editPlant15Controller.tnawl4Plant15Controller.text =
          editSurvey.tnawl4Plant15Controller;
      editPlant15Controller.tnawl5Plant15Controller.text =
          editSurvey.tnawl5Plant15Controller;
      editPlant15Controller.selectedCmdSymptomSeverityPlant15.value =
          editSurvey.selectedCmdSymptomSeverityPlant15;
      editPlant15Controller.selectedCmdInfectionSourcePlant15.value =
          editSurvey.selectedCmdInfectionSourcePlant15;
      editPlant15Controller.selectedCmdLeafSymptomLocationPlant15.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant15;
      editPlant15Controller.selectedCBSDLeafSymptomSeverityPlant15.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant15;
      editPlant15Controller.selectCBSDLeafSymptomLocationPlant15.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant15;
      editPlant15Controller.selectedCBSDStemSymptomSeverityPlant15.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant15;
      editPlant15Controller.selectedCBSDRootSymptomSeverityPlant15.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant15;
      editPlant15Controller.cmdSystemicityNISControllerPlant15.text =
          editSurvey.cmdSystemicityNISControllerPlant15;
      editPlant15Controller.cmdSystemicityTNSControllerPlant15.text =
          editSurvey.cmdSystemicityTNSControllerPlant15;

      // Vérification et conversion en booléen si nécessaire
      editPlant15Controller.mosaicCMDSymptomsPlant15Checked.value =
          editSurvey.mosaicCMDSymptomsPlant15Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant15Checked
              : editSurvey.mosaicCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant15Controller.leafDiscortionCMDSymptomsPlant15Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant15Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant15Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant15Controller.veinClearingCMDSymptomsPlant15Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant15Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant15Checked
              : editSurvey.veinClearingCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant15Controller.chloroticBlotchCMDSymptomsPlant15Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant15Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant15Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant15Controller.filiformsCMDSymptomsPlant15Checked.value =
          editSurvey.filiformsCMDSymptomsPlant15Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant15Checked
              : editSurvey.filiformsCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant15Controller.diebackCMDSymptomsPlant15Checked.value =
          editSurvey.diebackCMDSymptomsPlant15Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant15Checked
              : editSurvey.diebackCMDSymptomsPlant15Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant15Controller.cbsdAdditionalNotesPlant15Controller.text =
          editSurvey.cbsdAdditionalNotesPlant15Controller;
      editPlant15Controller.sbnPlant15Controller.text =
          editSurvey.sbnPlant15Controller;
      editPlant15Controller.msiPlant15Controller.text =
          editSurvey.msiPlant15Controller;
      editPlant15Controller.cmdAdditionalNotesPlant15Controller.text =
          editSurvey.cmdAdditionalNotesPlant15Controller;
      editImagePickerPlant15Controller.editSelectedImagePlant15Path.value =
          editSurvey.imagePath15;

      //plant16
      editPlant16Controller.selectedPlant16Cultivar.value =
          editSurvey.selectedPlant16Cultivar;
      editPlant16Controller.whiteflyCountChoicePlant16.value =
          editSurvey.whiteflyCountChoicePlant16;
      editPlant16Controller.tnawl1Plant16Controller.text =
          editSurvey.tnawl1Plant16Controller;
      editPlant16Controller.tnawl2Plant16Controller.text =
          editSurvey.tnawl2Plant16Controller;
      editPlant16Controller.tnawl3Plant16Controller.text =
          editSurvey.tnawl3Plant16Controller;
      editPlant16Controller.tnawl4Plant16Controller.text =
          editSurvey.tnawl4Plant16Controller;
      editPlant16Controller.tnawl5Plant16Controller.text =
          editSurvey.tnawl5Plant16Controller;
      editPlant16Controller.selectedCmdSymptomSeverityPlant16.value =
          editSurvey.selectedCmdSymptomSeverityPlant16;
      editPlant16Controller.selectedCmdInfectionSourcePlant16.value =
          editSurvey.selectedCmdInfectionSourcePlant16;
      editPlant16Controller.selectedCmdLeafSymptomLocationPlant16.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant16;
      editPlant16Controller.selectedCBSDLeafSymptomSeverityPlant16.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant16;
      editPlant16Controller.selectCBSDLeafSymptomLocationPlant16.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant16;
      editPlant16Controller.selectedCBSDStemSymptomSeverityPlant16.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant16;
      editPlant16Controller.selectedCBSDRootSymptomSeverityPlant16.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant16;
      editPlant16Controller.cmdSystemicityNISControllerPlant16.text =
          editSurvey.cmdSystemicityNISControllerPlant16;
      editPlant16Controller.cmdSystemicityTNSControllerPlant16.text =
          editSurvey.cmdSystemicityTNSControllerPlant16;

      // Vérification et conversion en booléen si nécessaire
      editPlant16Controller.mosaicCMDSymptomsPlant16Checked.value =
          editSurvey.mosaicCMDSymptomsPlant16Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant16Checked
              : editSurvey.mosaicCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant16Controller.leafDiscortionCMDSymptomsPlant16Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant16Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant16Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant16Controller.veinClearingCMDSymptomsPlant16Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant16Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant16Checked
              : editSurvey.veinClearingCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant16Controller.chloroticBlotchCMDSymptomsPlant16Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant16Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant16Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant16Controller.filiformsCMDSymptomsPlant16Checked.value =
          editSurvey.filiformsCMDSymptomsPlant16Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant16Checked
              : editSurvey.filiformsCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant16Controller.diebackCMDSymptomsPlant16Checked.value =
          editSurvey.diebackCMDSymptomsPlant16Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant16Checked
              : editSurvey.diebackCMDSymptomsPlant16Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant16Controller.cbsdAdditionalNotesPlant16Controller.text =
          editSurvey.cbsdAdditionalNotesPlant16Controller;
      editPlant16Controller.sbnPlant16Controller.text =
          editSurvey.sbnPlant16Controller;
      editPlant16Controller.msiPlant16Controller.text =
          editSurvey.msiPlant16Controller;
      editPlant16Controller.cmdAdditionalNotesPlant16Controller.text =
          editSurvey.cmdAdditionalNotesPlant16Controller;
      editImagePickerPlant16Controller.editSelectedImagePlant16Path.value =
          editSurvey.imagePath16;

      //plant17
      editPlant17Controller.selectedPlant17Cultivar.value =
          editSurvey.selectedPlant17Cultivar;
      editPlant17Controller.whiteflyCountChoicePlant17.value =
          editSurvey.whiteflyCountChoicePlant17;
      editPlant17Controller.tnawl1Plant17Controller.text =
          editSurvey.tnawl1Plant17Controller;
      editPlant17Controller.tnawl2Plant17Controller.text =
          editSurvey.tnawl2Plant17Controller;
      editPlant17Controller.tnawl3Plant17Controller.text =
          editSurvey.tnawl3Plant17Controller;
      editPlant17Controller.tnawl4Plant17Controller.text =
          editSurvey.tnawl4Plant17Controller;
      editPlant17Controller.tnawl5Plant17Controller.text =
          editSurvey.tnawl5Plant17Controller;
      editPlant17Controller.selectedCmdSymptomSeverityPlant17.value =
          editSurvey.selectedCmdSymptomSeverityPlant17;
      editPlant17Controller.selectedCmdInfectionSourcePlant17.value =
          editSurvey.selectedCmdInfectionSourcePlant17;
      editPlant17Controller.selectedCmdLeafSymptomLocationPlant17.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant17;
      editPlant17Controller.selectedCBSDLeafSymptomSeverityPlant17.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant17;
      editPlant17Controller.selectCBSDLeafSymptomLocationPlant17.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant17;
      editPlant17Controller.selectedCBSDStemSymptomSeverityPlant17.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant17;
      editPlant17Controller.selectedCBSDRootSymptomSeverityPlant17.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant17;
      editPlant17Controller.cmdSystemicityNISControllerPlant17.text =
          editSurvey.cmdSystemicityNISControllerPlant17;
      editPlant17Controller.cmdSystemicityTNSControllerPlant17.text =
          editSurvey.cmdSystemicityTNSControllerPlant17;

      // Vérification et conversion en booléen si nécessaire
      editPlant17Controller.mosaicCMDSymptomsPlant17Checked.value =
          editSurvey.mosaicCMDSymptomsPlant17Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant17Checked
              : editSurvey.mosaicCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant17Controller.leafDiscortionCMDSymptomsPlant17Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant17Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant17Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant17Controller.veinClearingCMDSymptomsPlant17Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant17Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant17Checked
              : editSurvey.veinClearingCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant17Controller.chloroticBlotchCMDSymptomsPlant17Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant17Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant17Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant17Controller.filiformsCMDSymptomsPlant17Checked.value =
          editSurvey.filiformsCMDSymptomsPlant17Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant17Checked
              : editSurvey.filiformsCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant17Controller.diebackCMDSymptomsPlant17Checked.value =
          editSurvey.diebackCMDSymptomsPlant17Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant17Checked
              : editSurvey.diebackCMDSymptomsPlant17Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant17Controller.cbsdAdditionalNotesPlant17Controller.text =
          editSurvey.cbsdAdditionalNotesPlant17Controller;
      editPlant17Controller.sbnPlant17Controller.text =
          editSurvey.sbnPlant17Controller;
      editPlant17Controller.msiPlant17Controller.text =
          editSurvey.msiPlant17Controller;
      editPlant17Controller.cmdAdditionalNotesPlant17Controller.text =
          editSurvey.cmdAdditionalNotesPlant17Controller;
      editImagePickerPlant17Controller.editSelectedImagePlant17Path.value =
          editSurvey.imagePath17;

      //plant18
      editPlant18Controller.selectedPlant18Cultivar.value =
          editSurvey.selectedPlant18Cultivar;
      editPlant18Controller.whiteflyCountChoicePlant18.value =
          editSurvey.whiteflyCountChoicePlant18;
      editPlant18Controller.tnawl1Plant18Controller.text =
          editSurvey.tnawl1Plant18Controller;
      editPlant18Controller.tnawl2Plant18Controller.text =
          editSurvey.tnawl2Plant18Controller;
      editPlant18Controller.tnawl3Plant18Controller.text =
          editSurvey.tnawl3Plant18Controller;
      editPlant18Controller.tnawl4Plant18Controller.text =
          editSurvey.tnawl4Plant18Controller;
      editPlant18Controller.tnawl5Plant18Controller.text =
          editSurvey.tnawl5Plant18Controller;
      editPlant18Controller.selectedCmdSymptomSeverityPlant18.value =
          editSurvey.selectedCmdSymptomSeverityPlant18;
      editPlant18Controller.selectedCmdInfectionSourcePlant18.value =
          editSurvey.selectedCmdInfectionSourcePlant18;
      editPlant18Controller.selectedCmdLeafSymptomLocationPlant18.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant18;
      editPlant18Controller.selectedCBSDLeafSymptomSeverityPlant18.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant18 ?? '';
      editPlant18Controller.selectCBSDLeafSymptomLocationPlant18.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant18 ?? '';
      editPlant18Controller.selectedCBSDStemSymptomSeverityPlant18.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant18 ?? '';
      editPlant18Controller.selectedCBSDRootSymptomSeverityPlant18.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant18 ?? '';
      editPlant18Controller.cmdSystemicityNISControllerPlant18.text =
          editSurvey.cmdSystemicityNISControllerPlant18 ?? '';
      editPlant18Controller.cmdSystemicityTNSControllerPlant18.text =
          editSurvey.cmdSystemicityTNSControllerPlant18 ?? '';

      // Vérification et conversion en booléen si nécessaire
      editPlant18Controller.mosaicCMDSymptomsPlant18Checked.value =
          editSurvey.mosaicCMDSymptomsPlant18Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant18Checked
              : editSurvey.mosaicCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant18Controller.leafDiscortionCMDSymptomsPlant18Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant18Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant18Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant18Controller.veinClearingCMDSymptomsPlant18Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant18Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant18Checked
              : editSurvey.veinClearingCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant18Controller.chloroticBlotchCMDSymptomsPlant18Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant18Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant18Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant18Controller.filiformsCMDSymptomsPlant18Checked.value =
          editSurvey.filiformsCMDSymptomsPlant18Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant18Checked
              : editSurvey.filiformsCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant18Controller.diebackCMDSymptomsPlant18Checked.value =
          editSurvey.diebackCMDSymptomsPlant18Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant18Checked
              : editSurvey.diebackCMDSymptomsPlant18Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant18Controller.cbsdAdditionalNotesPlant18Controller.text =
          editSurvey.cbsdAdditionalNotesPlant18Controller ?? '';
      editPlant18Controller.sbnPlant18Controller.text =
          editSurvey.sbnPlant18Controller ?? '';
      editPlant18Controller.msiPlant18Controller.text =
          editSurvey.msiPlant18Controller ?? '';
      editPlant18Controller.cmdAdditionalNotesPlant18Controller.text =
          editSurvey.cmdAdditionalNotesPlant18Controller;
      editImagePickerPlant18Controller.editSelectedImagePlant18Path.value =
          editSurvey.imagePath18;

      //plant19
      editPlant19Controller.selectedPlant19Cultivar.value =
          editSurvey.selectedPlant19Cultivar;
      editPlant19Controller.whiteflyCountChoicePlant19.value =
          editSurvey.whiteflyCountChoicePlant19;
      editPlant19Controller.tnawl1Plant19Controller.text =
          editSurvey.tnawl1Plant19Controller;
      editPlant19Controller.tnawl2Plant19Controller.text =
          editSurvey.tnawl2Plant19Controller;
      editPlant19Controller.tnawl3Plant19Controller.text =
          editSurvey.tnawl3Plant19Controller;
      editPlant19Controller.tnawl4Plant19Controller.text =
          editSurvey.tnawl4Plant19Controller;
      editPlant19Controller.tnawl5Plant19Controller.text =
          editSurvey.tnawl5Plant19Controller;
      editPlant19Controller.selectedCmdSymptomSeverityPlant19.value =
          editSurvey.selectedCmdSymptomSeverityPlant19;
      editPlant19Controller.selectedCmdInfectionSourcePlant19.value =
          editSurvey.selectedCmdInfectionSourcePlant19;
      editPlant19Controller.selectedCmdLeafSymptomLocationPlant19.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant19 ?? '';
      editPlant19Controller.selectedCBSDLeafSymptomSeverityPlant19.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant19 ?? '';
      editPlant19Controller.selectCBSDLeafSymptomLocationPlant19.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant19 ?? 0;
      editPlant19Controller.selectedCBSDStemSymptomSeverityPlant19.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant19 ?? 0;
      editPlant19Controller.selectedCBSDRootSymptomSeverityPlant19.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant19 ?? '';
      editPlant19Controller.cmdSystemicityNISControllerPlant19.text =
          editSurvey.cmdSystemicityNISControllerPlant19 ?? '';
      editPlant19Controller.cmdSystemicityTNSControllerPlant19.text =
          editSurvey.cmdSystemicityTNSControllerPlant19 ?? '';

      // Vérification et conversion en booléen si nécessaire
      editPlant19Controller.mosaicCMDSymptomsPlant19Checked.value =
          editSurvey.mosaicCMDSymptomsPlant19Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant19Checked
              : editSurvey.mosaicCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant19Controller.leafDiscortionCMDSymptomsPlant19Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant19Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant19Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant19Controller.veinClearingCMDSymptomsPlant19Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant19Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant19Checked
              : editSurvey.veinClearingCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant19Controller.chloroticBlotchCMDSymptomsPlant19Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant19Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant19Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant19Controller.filiformsCMDSymptomsPlant19Checked.value =
          editSurvey.filiformsCMDSymptomsPlant19Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant19Checked
              : editSurvey.filiformsCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant19Controller.diebackCMDSymptomsPlant19Checked.value =
          editSurvey.diebackCMDSymptomsPlant19Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant19Checked
              : editSurvey.diebackCMDSymptomsPlant19Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant19Controller.cbsdAdditionalNotesPlant19Controller.text =
          editSurvey.cbsdAdditionalNotesPlant19Controller ?? '';
      editPlant19Controller.sbnPlant19Controller.text =
          editSurvey.sbnPlant19Controller ?? '';
      editPlant19Controller.msiPlant19Controller.text =
          editSurvey.msiPlant19Controller ?? '';
      editPlant19Controller.cmdAdditionalNotesPlant19Controller.text =
          editSurvey.cmdAdditionalNotesPlant19Controller;
      editImagePickerPlant19Controller.editSelectedImagePlant19Path.value =
          editSurvey.imagePath19;

      //plant20
      editPlant20Controller.selectedPlant20Cultivar.value =
          editSurvey.selectedPlant20Cultivar;
      editPlant20Controller.whiteflyCountChoicePlant20.value =
          editSurvey.whiteflyCountChoicePlant20;
      editPlant20Controller.tnawl1Plant20Controller.text =
          editSurvey.tnawl1Plant20Controller;
      editPlant20Controller.tnawl2Plant20Controller.text =
          editSurvey.tnawl2Plant20Controller;
      editPlant20Controller.tnawl3Plant20Controller.text =
          editSurvey.tnawl3Plant20Controller;
      editPlant20Controller.tnawl4Plant20Controller.text =
          editSurvey.tnawl4Plant20Controller;
      editPlant20Controller.tnawl5Plant20Controller.text =
          editSurvey.tnawl5Plant20Controller;
      editPlant20Controller.selectedCmdSymptomSeverityPlant20.value =
          editSurvey.selectedCmdSymptomSeverityPlant20;
      editPlant20Controller.selectedCmdInfectionSourcePlant20.value =
          editSurvey.selectedCmdInfectionSourcePlant20;
      editPlant20Controller.selectedCmdLeafSymptomLocationPlant20.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant20;
      editPlant20Controller.selectedCBSDLeafSymptomSeverityPlant20.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant20;
      editPlant20Controller.selectCBSDLeafSymptomLocationPlant20.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant20;
      editPlant20Controller.selectedCBSDStemSymptomSeverityPlant20.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant20;
      editPlant20Controller.selectedCBSDRootSymptomSeverityPlant20.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant20;
      editPlant20Controller.cmdSystemicityNISControllerPlant20.text =
          editSurvey.cmdSystemicityNISControllerPlant20;
      editPlant20Controller.cmdSystemicityTNSControllerPlant20.text =
          editSurvey.cmdSystemicityTNSControllerPlant20;

      // Vérification et conversion en booléen si nécessaire
      editPlant20Controller.mosaicCMDSymptomsPlant20Checked.value =
          editSurvey.mosaicCMDSymptomsPlant20Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant20Checked
              : editSurvey.mosaicCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant20Controller.leafDiscortionCMDSymptomsPlant20Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant20Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant20Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant20Controller.veinClearingCMDSymptomsPlant20Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant20Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant20Checked
              : editSurvey.veinClearingCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant20Controller.chloroticBlotchCMDSymptomsPlant20Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant20Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant20Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant20Controller.filiformsCMDSymptomsPlant20Checked.value =
          editSurvey.filiformsCMDSymptomsPlant20Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant20Checked
              : editSurvey.filiformsCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant20Controller.diebackCMDSymptomsPlant20Checked.value =
          editSurvey.diebackCMDSymptomsPlant20Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant20Checked
              : editSurvey.diebackCMDSymptomsPlant20Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant20Controller.cbsdAdditionalNotesPlant20Controller.text =
          editSurvey.cbsdAdditionalNotesPlant20Controller;
      editPlant20Controller.sbnPlant20Controller.text =
          editSurvey.sbnPlant20Controller;
      editPlant20Controller.msiPlant20Controller.text =
          editSurvey.msiPlant20Controller;
      editPlant20Controller.cmdAdditionalNotesPlant20Controller.text =
          editSurvey.cmdAdditionalNotesPlant20Controller;
      editImagePickerPlant20Controller.editSelectedImagePlant20Path.value =
          editSurvey.imagePath20;

      //plant21
      editPlant21Controller.selectedPlant21Cultivar.value =
          editSurvey.selectedPlant21Cultivar;
      editPlant21Controller.whiteflyCountChoicePlant21.value =
          editSurvey.whiteflyCountChoicePlant21;
      editPlant21Controller.tnawl1Plant21Controller.text =
          editSurvey.tnawl1Plant21Controller;
      editPlant21Controller.tnawl2Plant21Controller.text =
          editSurvey.tnawl2Plant21Controller;
      editPlant21Controller.tnawl3Plant21Controller.text =
          editSurvey.tnawl3Plant21Controller;
      editPlant21Controller.tnawl4Plant21Controller.text =
          editSurvey.tnawl4Plant21Controller;
      editPlant21Controller.tnawl5Plant21Controller.text =
          editSurvey.tnawl5Plant21Controller;
      editPlant21Controller.selectedCmdSymptomSeverityPlant21.value =
          editSurvey.selectedCmdSymptomSeverityPlant21;
      editPlant21Controller.selectedCmdInfectionSourcePlant21.value =
          editSurvey.selectedCmdInfectionSourcePlant21;
      editPlant21Controller.selectedCmdLeafSymptomLocationPlant21.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant21;
      editPlant21Controller.selectedCBSDLeafSymptomSeverityPlant21.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant21;
      editPlant21Controller.selectCBSDLeafSymptomLocationPlant21.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant21;
      editPlant21Controller.selectedCBSDStemSymptomSeverityPlant21.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant21;
      editPlant21Controller.selectedCBSDRootSymptomSeverityPlant21.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant21;
      editPlant21Controller.cmdSystemicityNISControllerPlant21.text =
          editSurvey.cmdSystemicityNISControllerPlant21;
      editPlant21Controller.cmdSystemicityTNSControllerPlant21.text =
          editSurvey.cmdSystemicityTNSControllerPlant21;

      // Vérification et conversion en booléen si nécessaire
      editPlant21Controller.mosaicCMDSymptomsPlant21Checked.value =
          editSurvey.mosaicCMDSymptomsPlant21Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant21Checked
              : editSurvey.mosaicCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant21Controller.leafDiscortionCMDSymptomsPlant21Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant21Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant21Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant21Controller.veinClearingCMDSymptomsPlant21Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant21Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant21Checked
              : editSurvey.veinClearingCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant21Controller.chloroticBlotchCMDSymptomsPlant21Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant21Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant21Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant21Controller.filiformsCMDSymptomsPlant21Checked.value =
          editSurvey.filiformsCMDSymptomsPlant21Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant21Checked
              : editSurvey.filiformsCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant21Controller.diebackCMDSymptomsPlant21Checked.value =
          editSurvey.diebackCMDSymptomsPlant21Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant21Checked
              : editSurvey.diebackCMDSymptomsPlant21Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant21Controller.cbsdAdditionalNotesPlant21Controller.text =
          editSurvey.cbsdAdditionalNotesPlant21Controller;
      editPlant21Controller.sbnPlant21Controller.text =
          editSurvey.sbnPlant21Controller;
      editPlant21Controller.msiPlant21Controller.text =
          editSurvey.msiPlant21Controller;
      editPlant21Controller.cmdAdditionalNotesPlant21Controller.text =
          editSurvey.cmdAdditionalNotesPlant21Controller;
      editImagePickerPlant21Controller.editSelectedImagePlant21Path.value =
          editSurvey.imagePath21;

      //plan22
      editPlant22Controller.selectedPlant22Cultivar.value =
          editSurvey.selectedPlant22Cultivar;
      editPlant22Controller.whiteflyCountChoicePlant22.value =
          editSurvey.whiteflyCountChoicePlant22;
      editPlant22Controller.tnawl1Plant22Controller.text =
          editSurvey.tnawl1Plant22Controller;
      editPlant22Controller.tnawl2Plant22Controller.text =
          editSurvey.tnawl2Plant22Controller;
      editPlant22Controller.tnawl3Plant22Controller.text =
          editSurvey.tnawl3Plant22Controller;
      editPlant22Controller.tnawl4Plant22Controller.text =
          editSurvey.tnawl4Plant22Controller;
      editPlant22Controller.tnawl5Plant22Controller.text =
          editSurvey.tnawl5Plant22Controller;
      editPlant22Controller.selectedCmdSymptomSeverityPlant22.value =
          editSurvey.selectedCmdSymptomSeverityPlant22;
      editPlant22Controller.selectedCmdInfectionSourcePlant22.value =
          editSurvey.selectedCmdInfectionSourcePlant22;
      editPlant22Controller.selectedCmdLeafSymptomLocationPlant22.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant22;
      editPlant22Controller.selectedCBSDLeafSymptomSeverityPlant22.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant22;
      editPlant22Controller.selectCBSDLeafSymptomLocationPlant22.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant22;
      editPlant22Controller.selectedCBSDStemSymptomSeverityPlant22.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant22;
      editPlant22Controller.selectedCBSDRootSymptomSeverityPlant22.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant22;
      editPlant22Controller.cmdSystemicityNISControllerPlant22.text =
          editSurvey.cmdSystemicityNISControllerPlant22;
      editPlant22Controller.cmdSystemicityTNSControllerPlant22.text =
          editSurvey.cmdSystemicityTNSControllerPlant22;

      // Vérification et conversion en booléen si nécessaire
      editPlant22Controller.mosaicCMDSymptomsPlant22Checked.value =
          editSurvey.mosaicCMDSymptomsPlant22Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant22Checked
              : editSurvey.mosaicCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant22Controller.leafDiscortionCMDSymptomsPlant22Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant22Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant22Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant22Controller.veinClearingCMDSymptomsPlant22Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant22Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant22Checked
              : editSurvey.veinClearingCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant22Controller.chloroticBlotchCMDSymptomsPlant22Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant22Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant22Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant22Controller.filiformsCMDSymptomsPlant22Checked.value =
          editSurvey.filiformsCMDSymptomsPlant22Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant22Checked
              : editSurvey.filiformsCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant22Controller.diebackCMDSymptomsPlant22Checked.value =
          editSurvey.diebackCMDSymptomsPlant22Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant22Checked
              : editSurvey.diebackCMDSymptomsPlant22Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant22Controller.cbsdAdditionalNotesPlant22Controller.text =
          editSurvey.cbsdAdditionalNotesPlant22Controller;
      editPlant22Controller.sbnPlant22Controller.text =
          editSurvey.sbnPlant22Controller;
      editPlant22Controller.msiPlant22Controller.text =
          editSurvey.msiPlant22Controller;
      editPlant22Controller.cmdAdditionalNotesPlant22Controller.text =
          editSurvey.cmdAdditionalNotesPlant22Controller;
      editImagePickerPlant22Controller.editSelectedImagePlant22Path.value =
          editSurvey.imagePath22;

      //plant23
      editPlant23Controller.selectedPlant23Cultivar.value =
          editSurvey.selectedPlant23Cultivar;
      editPlant23Controller.whiteflyCountChoicePlant23.value =
          editSurvey.whiteflyCountChoicePlant23;
      editPlant23Controller.tnawl1Plant23Controller.text =
          editSurvey.tnawl1Plant23Controller;
      editPlant23Controller.tnawl2Plant23Controller.text =
          editSurvey.tnawl2Plant23Controller;
      editPlant23Controller.tnawl3Plant23Controller.text =
          editSurvey.tnawl3Plant23Controller;
      editPlant23Controller.tnawl4Plant23Controller.text =
          editSurvey.tnawl4Plant23Controller;
      editPlant23Controller.tnawl5Plant23Controller.text =
          editSurvey.tnawl5Plant23Controller;
      editPlant23Controller.selectedCmdSymptomSeverityPlant23.value =
          editSurvey.selectedCmdSymptomSeverityPlant23;
      editPlant23Controller.selectedCmdInfectionSourcePlant23.value =
          editSurvey.selectedCmdInfectionSourcePlant23;
      editPlant23Controller.selectedCmdLeafSymptomLocationPlant23.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant23;
      editPlant23Controller.selectedCBSDLeafSymptomSeverityPlant23.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant23 ?? 0;
      editPlant23Controller.selectCBSDLeafSymptomLocationPlant23.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant23 ?? '';
      editPlant23Controller.selectedCBSDStemSymptomSeverityPlant23.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant23 ?? 0;
      editPlant23Controller.selectedCBSDRootSymptomSeverityPlant23.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant23 ?? 0;
      editPlant23Controller.cmdSystemicityNISControllerPlant23.text =
          editSurvey.cmdSystemicityNISControllerPlant23 ?? '';
      editPlant23Controller.cmdSystemicityTNSControllerPlant23.text =
          editSurvey.cmdSystemicityTNSControllerPlant23 ?? '';

      // Vérification et conversion en booléen si nécessaire
      editPlant23Controller.mosaicCMDSymptomsPlant23Checked.value =
          editSurvey.mosaicCMDSymptomsPlant23Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant23Checked
              : editSurvey.mosaicCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant23Controller.leafDiscortionCMDSymptomsPlant23Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant23Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant23Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant23Controller.veinClearingCMDSymptomsPlant23Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant23Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant23Checked
              : editSurvey.veinClearingCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant23Controller.chloroticBlotchCMDSymptomsPlant23Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant23Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant23Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant23Controller.filiformsCMDSymptomsPlant23Checked.value =
          editSurvey.filiformsCMDSymptomsPlant23Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant23Checked
              : editSurvey.filiformsCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant23Controller.diebackCMDSymptomsPlant23Checked.value =
          editSurvey.diebackCMDSymptomsPlant23Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant23Checked
              : editSurvey.diebackCMDSymptomsPlant23Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant23Controller.cbsdAdditionalNotesPlant23Controller.text =
          editSurvey.cbsdAdditionalNotesPlant23Controller ?? '';
      editPlant23Controller.sbnPlant23Controller.text =
          editSurvey.sbnPlant23Controller ?? '';
      editPlant23Controller.msiPlant23Controller.text =
          editSurvey.msiPlant23Controller ?? '';
      editPlant23Controller.cmdAdditionalNotesPlant23Controller.text =
          editSurvey.cmdAdditionalNotesPlant23Controller;
      editImagePickerPlant23Controller.editSelectedImagePlant23Path.value =
          editSurvey.imagePath23;

      //plant24
      editPlant24Controller.selectedPlant24Cultivar.value =
          editSurvey.selectedPlant24Cultivar;
      editPlant24Controller.whiteflyCountChoicePlant24.value =
          editSurvey.whiteflyCountChoicePlant24;
      editPlant24Controller.tnawl1Plant24Controller.text =
          editSurvey.tnawl1Plant24Controller;
      editPlant24Controller.tnawl2Plant24Controller.text =
          editSurvey.tnawl2Plant24Controller;
      editPlant24Controller.tnawl3Plant24Controller.text =
          editSurvey.tnawl3Plant24Controller;
      editPlant24Controller.tnawl4Plant24Controller.text =
          editSurvey.tnawl4Plant24Controller;
      editPlant24Controller.tnawl5Plant24Controller.text =
          editSurvey.tnawl5Plant24Controller;
      editPlant24Controller.selectedCmdSymptomSeverityPlant24.value =
          editSurvey.selectedCmdSymptomSeverityPlant24;
      editPlant24Controller.selectedCmdInfectionSourcePlant24.value =
          editSurvey.selectedCmdInfectionSourcePlant24;
      editPlant24Controller.selectedCmdLeafSymptomLocationPlant24.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant24 ?? '';
      editPlant24Controller.selectedCBSDLeafSymptomSeverityPlant24.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant24 ?? '';
      editPlant24Controller.selectCBSDLeafSymptomLocationPlant24.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant24;
      editPlant24Controller.selectedCBSDStemSymptomSeverityPlant24.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant24 ?? 0;
      editPlant24Controller.selectedCBSDRootSymptomSeverityPlant24.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant24 ?? 0;
      editPlant24Controller.cmdSystemicityNISControllerPlant24.text =
          editSurvey.cmdSystemicityNISControllerPlant24 ?? '';
      editPlant24Controller.cmdSystemicityTNSControllerPlant24.text =
          editSurvey.cmdSystemicityTNSControllerPlant24 ?? '';

      // Vérification et conversion en booléen si nécessaire
      editPlant24Controller.mosaicCMDSymptomsPlant24Checked.value =
          editSurvey.mosaicCMDSymptomsPlant24Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant24Checked
              : editSurvey.mosaicCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant24Controller.leafDiscortionCMDSymptomsPlant24Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant24Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant24Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant24Controller.veinClearingCMDSymptomsPlant24Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant24Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant24Checked
              : editSurvey.veinClearingCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant24Controller.chloroticBlotchCMDSymptomsPlant24Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant24Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant24Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant24Controller.filiformsCMDSymptomsPlant24Checked.value =
          editSurvey.filiformsCMDSymptomsPlant24Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant24Checked
              : editSurvey.filiformsCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant24Controller.diebackCMDSymptomsPlant24Checked.value =
          editSurvey.diebackCMDSymptomsPlant24Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant24Checked
              : editSurvey.diebackCMDSymptomsPlant24Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant24Controller.cbsdAdditionalNotesPlant24Controller.text =
          editSurvey.cbsdAdditionalNotesPlant24Controller;
      editPlant24Controller.sbnPlant24Controller.text =
          editSurvey.sbnPlant24Controller;
      editPlant24Controller.msiPlant24Controller.text =
          editSurvey.msiPlant24Controller;
      editPlant24Controller.cmdAdditionalNotesPlant24Controller.text =
          editSurvey.cmdAdditionalNotesPlant24Controller;
      editImagePickerPlant24Controller.editSelectedImagePlant24Path.value =
          editSurvey.imagePath24;

      //plant25
      editPlant25Controller.selectedPlant25Cultivar.value =
          editSurvey.selectedPlant25Cultivar;
      editPlant25Controller.whiteflyCountChoicePlant25.value =
          editSurvey.whiteflyCountChoicePlant25;
      editPlant25Controller.tnawl1Plant25Controller.text =
          editSurvey.tnawl1Plant25Controller;
      editPlant25Controller.tnawl2Plant25Controller.text =
          editSurvey.tnawl2Plant25Controller;
      editPlant25Controller.tnawl3Plant25Controller.text =
          editSurvey.tnawl3Plant25Controller;
      editPlant25Controller.tnawl4Plant25Controller.text =
          editSurvey.tnawl4Plant25Controller;
      editPlant25Controller.tnawl5Plant25Controller.text =
          editSurvey.tnawl5Plant25Controller;
      editPlant25Controller.selectedCmdSymptomSeverityPlant25.value =
          editSurvey.selectedCmdSymptomSeverityPlant25;
      editPlant25Controller.selectedCmdInfectionSourcePlant25.value =
          editSurvey.selectedCmdInfectionSourcePlant25;
      editPlant25Controller.selectedCmdLeafSymptomLocationPlant25.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant25;
      editPlant25Controller.selectedCBSDLeafSymptomSeverityPlant25.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant25;
      editPlant25Controller.selectCBSDLeafSymptomLocationPlant25.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant25;
      editPlant25Controller.selectedCBSDStemSymptomSeverityPlant25.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant25;
      editPlant25Controller.selectedCBSDRootSymptomSeverityPlant25.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant25;
      editPlant25Controller.cmdSystemicityNISControllerPlant25.text =
          editSurvey.cmdSystemicityNISControllerPlant25;
      editPlant25Controller.cmdSystemicityTNSControllerPlant25.text =
          editSurvey.cmdSystemicityTNSControllerPlant25;

      // Vérification et conversion en booléen si nécessaire
      editPlant25Controller.mosaicCMDSymptomsPlant25Checked.value =
          editSurvey.mosaicCMDSymptomsPlant25Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant25Checked
              : editSurvey.mosaicCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant25Controller.leafDiscortionCMDSymptomsPlant25Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant25Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant25Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant25Controller.veinClearingCMDSymptomsPlant25Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant25Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant25Checked
              : editSurvey.veinClearingCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant25Controller.chloroticBlotchCMDSymptomsPlant25Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant25Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant25Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant25Controller.filiformsCMDSymptomsPlant25Checked.value =
          editSurvey.filiformsCMDSymptomsPlant25Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant25Checked
              : editSurvey.filiformsCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant25Controller.diebackCMDSymptomsPlant25Checked.value =
          editSurvey.diebackCMDSymptomsPlant25Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant25Checked
              : editSurvey.diebackCMDSymptomsPlant25Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant25Controller.cbsdAdditionalNotesPlant25Controller.text =
          editSurvey.cbsdAdditionalNotesPlant25Controller;
      editPlant25Controller.sbnPlant25Controller.text =
          editSurvey.sbnPlant25Controller;
      editPlant25Controller.msiPlant25Controller.text =
          editSurvey.msiPlant25Controller;
      editPlant25Controller.cmdAdditionalNotesPlant25Controller.text =
          editSurvey.cmdAdditionalNotesPlant25Controller;
      editImagePickerPlant25Controller.editSelectedImagePlant25Path.value =
          editSurvey.imagePath25;

      //plant26
      editPlant26Controller.selectedPlant26Cultivar.value =
          editSurvey.selectedPlant26Cultivar;
      editPlant26Controller.whiteflyCountChoicePlant26.value =
          editSurvey.whiteflyCountChoicePlant26;
      editPlant26Controller.tnawl1Plant26Controller.text =
          editSurvey.tnawl1Plant26Controller;
      editPlant26Controller.tnawl2Plant26Controller.text =
          editSurvey.tnawl2Plant26Controller;
      editPlant26Controller.tnawl3Plant26Controller.text =
          editSurvey.tnawl3Plant26Controller;
      editPlant26Controller.tnawl4Plant26Controller.text =
          editSurvey.tnawl4Plant26Controller;
      editPlant26Controller.tnawl5Plant26Controller.text =
          editSurvey.tnawl5Plant26Controller;
      editPlant26Controller.selectedCmdSymptomSeverityPlant26.value =
          editSurvey.selectedCmdSymptomSeverityPlant26;
      editPlant26Controller.selectedCmdInfectionSourcePlant26.value =
          editSurvey.selectedCmdInfectionSourcePlant26;
      editPlant26Controller.selectedCmdLeafSymptomLocationPlant26.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant26;
      editPlant26Controller.selectedCBSDLeafSymptomSeverityPlant26.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant26;
      editPlant26Controller.selectCBSDLeafSymptomLocationPlant26.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant26;
      editPlant26Controller.selectedCBSDStemSymptomSeverityPlant26.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant26;
      editPlant26Controller.selectedCBSDRootSymptomSeverityPlant26.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant26;
      editPlant26Controller.cmdSystemicityNISControllerPlant26.text =
          editSurvey.cmdSystemicityNISControllerPlant26;
      editPlant26Controller.cmdSystemicityTNSControllerPlant26.text =
          editSurvey.cmdSystemicityTNSControllerPlant26;

      // Vérification et conversion en booléen si nécessaire
      editPlant26Controller.mosaicCMDSymptomsPlant26Checked.value =
          editSurvey.mosaicCMDSymptomsPlant26Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant26Checked
              : editSurvey.mosaicCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant26Controller.leafDiscortionCMDSymptomsPlant26Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant26Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant26Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant26Controller.veinClearingCMDSymptomsPlant26Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant26Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant26Checked
              : editSurvey.veinClearingCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant26Controller.chloroticBlotchCMDSymptomsPlant26Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant26Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant26Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant26Controller.filiformsCMDSymptomsPlant26Checked.value =
          editSurvey.filiformsCMDSymptomsPlant26Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant26Checked
              : editSurvey.filiformsCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant26Controller.diebackCMDSymptomsPlant26Checked.value =
          editSurvey.diebackCMDSymptomsPlant26Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant26Checked
              : editSurvey.diebackCMDSymptomsPlant26Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant26Controller.cbsdAdditionalNotesPlant26Controller.text =
          editSurvey.cbsdAdditionalNotesPlant26Controller;
      editPlant26Controller.sbnPlant26Controller.text =
          editSurvey.sbnPlant26Controller;
      editPlant26Controller.msiPlant26Controller.text =
          editSurvey.msiPlant26Controller;
      editPlant26Controller.cmdAdditionalNotesPlant26Controller.text =
          editSurvey.cmdAdditionalNotesPlant26Controller;
      editImagePickerPlant26Controller.editSelectedImagePlant26Path.value =
          editSurvey.imagePath26;

      //plant27
      editPlant27Controller.selectedPlant27Cultivar.value =
          editSurvey.selectedPlant27Cultivar;
      editPlant27Controller.whiteflyCountChoicePlant27.value =
          editSurvey.whiteflyCountChoicePlant27;
      editPlant27Controller.tnawl1Plant27Controller.text =
          editSurvey.tnawl1Plant27Controller;
      editPlant27Controller.tnawl2Plant27Controller.text =
          editSurvey.tnawl2Plant27Controller;
      editPlant27Controller.tnawl3Plant27Controller.text =
          editSurvey.tnawl3Plant27Controller;
      editPlant27Controller.tnawl4Plant27Controller.text =
          editSurvey.tnawl4Plant27Controller;
      editPlant27Controller.tnawl5Plant27Controller.text =
          editSurvey.tnawl5Plant27Controller;
      editPlant27Controller.selectedCmdSymptomSeverityPlant27.value =
          editSurvey.selectedCmdSymptomSeverityPlant27;
      editPlant27Controller.selectedCmdInfectionSourcePlant27.value =
          editSurvey.selectedCmdInfectionSourcePlant27;
      editPlant27Controller.selectedCmdLeafSymptomLocationPlant27.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant27;
      editPlant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant27;
      editPlant27Controller.selectCBSDLeafSymptomLocationPlant27.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant27;
      editPlant27Controller.selectedCBSDStemSymptomSeverityPlant27.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant27;
      editPlant27Controller.selectedCBSDRootSymptomSeverityPlant27.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant27;
      editPlant27Controller.cmdSystemicityNISControllerPlant27.text =
          editSurvey.cmdSystemicityNISControllerPlant27;
      editPlant27Controller.cmdSystemicityTNSControllerPlant27.text =
          editSurvey.cmdSystemicityTNSControllerPlant27;

      // Vérification et conversion en booléen si nécessaire
      editPlant27Controller.mosaicCMDSymptomsPlant27Checked.value =
          editSurvey.mosaicCMDSymptomsPlant27Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant27Checked
              : editSurvey.mosaicCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant27Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant27Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant27Controller.veinClearingCMDSymptomsPlant27Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant27Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant27Checked
              : editSurvey.veinClearingCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant27Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant27Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant27Controller.filiformsCMDSymptomsPlant27Checked.value =
          editSurvey.filiformsCMDSymptomsPlant27Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant27Checked
              : editSurvey.filiformsCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant27Controller.diebackCMDSymptomsPlant27Checked.value =
          editSurvey.diebackCMDSymptomsPlant27Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant27Checked
              : editSurvey.diebackCMDSymptomsPlant27Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant27Controller.cbsdAdditionalNotesPlant27Controller.text =
          editSurvey.cbsdAdditionalNotesPlant27Controller;
      editPlant27Controller.sbnPlant27Controller.text =
          editSurvey.sbnPlant27Controller;
      editPlant27Controller.msiPlant27Controller.text =
          editSurvey.msiPlant27Controller;
      editPlant27Controller.cmdAdditionalNotesPlant27Controller.text =
          editSurvey.cmdAdditionalNotesPlant27Controller;
      editImagePickerPlant27Controller.editSelectedImagePlant27Path.value =
          editSurvey.imagePath27;

      //plant28
      editPlant28Controller.selectedPlant28Cultivar.value =
          editSurvey.selectedPlant28Cultivar;
      editPlant28Controller.whiteflyCountChoicePlant28.value =
          editSurvey.whiteflyCountChoicePlant28;
      editPlant28Controller.tnawl1Plant28Controller.text =
          editSurvey.tnawl1Plant28Controller;
      editPlant28Controller.tnawl2Plant28Controller.text =
          editSurvey.tnawl2Plant28Controller;
      editPlant28Controller.tnawl3Plant28Controller.text =
          editSurvey.tnawl3Plant28Controller;
      editPlant28Controller.tnawl4Plant28Controller.text =
          editSurvey.tnawl4Plant28Controller;
      editPlant28Controller.tnawl5Plant28Controller.text =
          editSurvey.tnawl5Plant28Controller;
      editPlant28Controller.selectedCmdSymptomSeverityPlant28.value =
          editSurvey.selectedCmdSymptomSeverityPlant28;
      editPlant28Controller.selectedCmdInfectionSourcePlant28.value =
          editSurvey.selectedCmdInfectionSourcePlant28;
      editPlant28Controller.selectedCmdLeafSymptomLocationPlant28.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant28;
      editPlant28Controller.selectedCBSDLeafSymptomSeverityPlant28.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant28;
      editPlant28Controller.selectCBSDLeafSymptomLocationPlant28.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant28;
      editPlant28Controller.selectedCBSDStemSymptomSeverityPlant28.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant28;
      editPlant28Controller.selectedCBSDRootSymptomSeverityPlant28.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant28;
      editPlant28Controller.cmdSystemicityNISControllerPlant28.text =
          editSurvey.cmdSystemicityNISControllerPlant28;
      editPlant28Controller.cmdSystemicityTNSControllerPlant28.text =
          editSurvey.cmdSystemicityTNSControllerPlant28;

      // Vérification et conversion en booléen si nécessaire
      editPlant28Controller.mosaicCMDSymptomsPlant28Checked.value =
          editSurvey.mosaicCMDSymptomsPlant28Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant28Checked
              : editSurvey.mosaicCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant28Controller.leafDiscortionCMDSymptomsPlant28Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant28Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant28Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant28Controller.veinClearingCMDSymptomsPlant28Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant28Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant28Checked
              : editSurvey.veinClearingCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant28Controller.chloroticBlotchCMDSymptomsPlant28Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant28Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant28Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant28Controller.filiformsCMDSymptomsPlant28Checked.value =
          editSurvey.filiformsCMDSymptomsPlant28Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant28Checked
              : editSurvey.filiformsCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant28Controller.diebackCMDSymptomsPlant28Checked.value =
          editSurvey.diebackCMDSymptomsPlant28Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant28Checked
              : editSurvey.diebackCMDSymptomsPlant28Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant28Controller.cbsdAdditionalNotesPlant28Controller.text =
          editSurvey.cbsdAdditionalNotesPlant28Controller;
      editPlant28Controller.sbnPlant28Controller.text =
          editSurvey.sbnPlant28Controller;
      editPlant28Controller.msiPlant28Controller.text =
          editSurvey.msiPlant28Controller;
      editPlant28Controller.cmdAdditionalNotesPlant28Controller.text =
          editSurvey.cmdAdditionalNotesPlant28Controller;
      editImagePickerPlant28Controller.editSelectedImagePlant28Path.value =
          editSurvey.imagePath28;

      //plant29
      editPlant29Controller.selectedPlant29Cultivar.value =
          editSurvey.selectedPlant29Cultivar;
      editPlant29Controller.whiteflyCountChoicePlant29.value =
          editSurvey.whiteflyCountChoicePlant29;
      editPlant29Controller.tnawl1Plant29Controller.text =
          editSurvey.tnawl1Plant29Controller;
      editPlant29Controller.tnawl2Plant29Controller.text =
          editSurvey.tnawl2Plant29Controller;
      editPlant29Controller.tnawl3Plant29Controller.text =
          editSurvey.tnawl3Plant29Controller;
      editPlant29Controller.tnawl4Plant29Controller.text =
          editSurvey.tnawl4Plant29Controller;
      editPlant29Controller.tnawl5Plant29Controller.text =
          editSurvey.tnawl5Plant29Controller;
      editPlant29Controller.selectedCmdSymptomSeverityPlant29.value =
          editSurvey.selectedCmdSymptomSeverityPlant29;
      editPlant29Controller.selectedCmdInfectionSourcePlant29.value =
          editSurvey.selectedCmdInfectionSourcePlant29;
      editPlant29Controller.selectedCmdLeafSymptomLocationPlant29.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant29;
      editPlant29Controller.selectedCBSDLeafSymptomSeverityPlant29.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant29;
      editPlant29Controller.selectCBSDLeafSymptomLocationPlant29.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant29;
      editPlant29Controller.selectedCBSDStemSymptomSeverityPlant29.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant29;
      editPlant29Controller.selectedCBSDRootSymptomSeverityPlant29.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant29;
      editPlant29Controller.cmdSystemicityNISControllerPlant29.text =
          editSurvey.cmdSystemicityNISControllerPlant29;
      editPlant29Controller.cmdSystemicityTNSControllerPlant29.text =
          editSurvey.cmdSystemicityTNSControllerPlant29;

      // Vérification et conversion en booléen si nécessaire
      editPlant29Controller.mosaicCMDSymptomsPlant29Checked.value =
          editSurvey.mosaicCMDSymptomsPlant29Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant29Checked
              : editSurvey.mosaicCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant29Controller.leafDiscortionCMDSymptomsPlant29Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant29Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant29Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant29Controller.veinClearingCMDSymptomsPlant29Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant29Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant29Checked
              : editSurvey.veinClearingCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant29Controller.chloroticBlotchCMDSymptomsPlant29Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant29Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant29Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant29Controller.filiformsCMDSymptomsPlant29Checked.value =
          editSurvey.filiformsCMDSymptomsPlant29Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant29Checked
              : editSurvey.filiformsCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant29Controller.diebackCMDSymptomsPlant29Checked.value =
          editSurvey.diebackCMDSymptomsPlant29Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant29Checked
              : editSurvey.diebackCMDSymptomsPlant29Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant29Controller.cbsdAdditionalNotesPlant29Controller.text =
          editSurvey.cbsdAdditionalNotesPlant29Controller;
      editPlant29Controller.sbnPlant29Controller.text =
          editSurvey.sbnPlant29Controller;
      editPlant29Controller.msiPlant29Controller.text =
          editSurvey.msiPlant29Controller;
      editPlant29Controller.cmdAdditionalNotesPlant29Controller.text =
          editSurvey.cmdAdditionalNotesPlant29Controller;
      editImagePickerPlant29Controller.editSelectedImagePlant29Path.value =
          editSurvey.imagePath29;

      //plant30
      editPlant30Controller.selectedPlant30Cultivar.value =
          editSurvey.selectedPlant30Cultivar;
      editPlant30Controller.whiteflyCountChoicePlant30.value =
          editSurvey.whiteflyCountChoicePlant30;
      editPlant30Controller.tnawl1Plant30Controller.text =
          editSurvey.tnawl1Plant30Controller;
      editPlant30Controller.tnawl2Plant30Controller.text =
          editSurvey.tnawl2Plant30Controller;
      editPlant30Controller.tnawl3Plant30Controller.text =
          editSurvey.tnawl3Plant30Controller;
      editPlant30Controller.tnawl4Plant30Controller.text =
          editSurvey.tnawl4Plant30Controller;
      editPlant30Controller.tnawl5Plant30Controller.text =
          editSurvey.tnawl5Plant30Controller;
      editPlant30Controller.selectedCmdSymptomSeverityPlant30.value =
          editSurvey.selectedCmdSymptomSeverityPlant30;
      editPlant30Controller.selectedCmdInfectionSourcePlant30.value =
          editSurvey.selectedCmdInfectionSourcePlant30;
      editPlant30Controller.selectedCmdLeafSymptomLocationPlant30.value =
          editSurvey.selectedCmdLeafSymptomLocationPlant30;
      editPlant30Controller.selectedCBSDLeafSymptomSeverityPlant30.value =
          editSurvey.selectedCBSDLeafSymptomSeverityPlant30;
      editPlant30Controller.selectCBSDLeafSymptomLocationPlant30.value =
          editSurvey.selectCBSDLeafSymptomLocationPlant30;
      editPlant30Controller.selectedCBSDStemSymptomSeverityPlant30.value =
          editSurvey.selectedCBSDStemSymptomSeverityPlant30;
      editPlant30Controller.selectedCBSDRootSymptomSeverityPlant30.value =
          editSurvey.selectedCBSDRootSymptomSeverityPlant30;
      editPlant30Controller.cmdSystemicityNISControllerPlant30.text =
          editSurvey.cmdSystemicityNISControllerPlant30;
      editPlant30Controller.cmdSystemicityTNSControllerPlant30.text =
          editSurvey.cmdSystemicityTNSControllerPlant30;

      // Vérification et conversion en booléen si nécessaire
      editPlant30Controller.mosaicCMDSymptomsPlant30Checked.value =
          editSurvey.mosaicCMDSymptomsPlant30Checked is bool
              ? editSurvey.mosaicCMDSymptomsPlant30Checked
              : editSurvey.mosaicCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant30Controller.leafDiscortionCMDSymptomsPlant30Checked.value =
          editSurvey.leafDiscortionCMDSymptomsPlant30Checked is bool
              ? editSurvey.leafDiscortionCMDSymptomsPlant30Checked
              : editSurvey.leafDiscortionCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant30Controller.veinClearingCMDSymptomsPlant30Checked.value =
          editSurvey.veinClearingCMDSymptomsPlant30Checked is bool
              ? editSurvey.veinClearingCMDSymptomsPlant30Checked
              : editSurvey.veinClearingCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant30Controller.chloroticBlotchCMDSymptomsPlant30Checked.value =
          editSurvey.chloroticBlotchCMDSymptomsPlant30Checked is bool
              ? editSurvey.chloroticBlotchCMDSymptomsPlant30Checked
              : editSurvey.chloroticBlotchCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant30Controller.filiformsCMDSymptomsPlant30Checked.value =
          editSurvey.filiformsCMDSymptomsPlant30Checked is bool
              ? editSurvey.filiformsCMDSymptomsPlant30Checked
              : editSurvey.filiformsCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';
      editPlant30Controller.diebackCMDSymptomsPlant30Checked.value =
          editSurvey.diebackCMDSymptomsPlant30Checked is bool
              ? editSurvey.diebackCMDSymptomsPlant30Checked
              : editSurvey.diebackCMDSymptomsPlant30Checked
                      .toString()
                      .toLowerCase() ==
                  'true';

      editPlant30Controller.cbsdAdditionalNotesPlant30Controller.text =
          editSurvey.cbsdAdditionalNotesPlant30Controller;
      editPlant30Controller.sbnPlant30Controller.text =
          editSurvey.sbnPlant30Controller;
      editPlant30Controller.msiPlant30Controller.text =
          editSurvey.msiPlant30Controller;
      editPlant30Controller.cmdAdditionalNotesPlant30Controller.text =
          editSurvey.cmdAdditionalNotesPlant30Controller;
      editImagePickerPlant30Controller.editSelectedImagePlant30Path.value =
          editSurvey.imagePath30;
    }

    return survey; // Retourne le SurveyModel récupéré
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

  void editSubmitForm() {
    // cmd + Shift + /

    // Très important
    // if (editGeneralInformationController.lfssController.text.isEmpty ||
    //     editGeneralInformationController.fnController.text.isEmpty) {
    //   Get.snackbar('Erreur', 'Veuillez remplir tous les champs obligatoires.');
    //   return;
    // }

    // Créer un objet SurveyModel avec les valeurs du formulaire
    SurveyModel newSurvey = SurveyModel(
        // InfoGeneral
        id: currentSurveyId,
        crop_id: editGeneralInformationController.crop_id,
        disease_id: editGeneralInformationController.disease_id,
        isSynced: false,
        tmController: editGeneralInformationController.tmController.text,
        lfssController: editGeneralInformationController.lfssController.text,
        lfsfController: editGeneralInformationController.lfsfController.text,
        fnController: editGeneralInformationController.fnController.text,
        formattedDatePage1: editGeneralInformationController.formattedDatePage1,
        formattedTime: editGeneralInformationController.formattedTime,
        scController: editGeneralInformationController.scController.text,
        spaGPSAutoController:
            editGeneralInformationController.spaGPSAutoController.value,
        latGPSAutoController:
            editGeneralInformationController.latGPSAutoController.value,
        longGPSAutoController:
            editGeneralInformationController.longGPSAutoController.value,
        altGPSAutoController:
            editGeneralInformationController.altGPSAutoController.value,
        accGPSAutoController:
            editGeneralInformationController.accGPSAutoController.value,
        selectedOptionNorthSouth:
            editGeneralInformationController.selectedOptionNorthSouth.value,
        dlaController: editGeneralInformationController.dlaController.text,
        selectedOptionEastWest:
            editGeneralInformationController.selectedOptionEastWest.value,
        dloController: editGeneralInformationController.dloController.text,
        selectedInstitution:
            editGeneralInformationController.selectedInstitution.value,
        selectedCountry: editGeneralInformationController.selectedCountry.value,
        selectedRegion: editGeneralInformationController.selectedRegion.value,
        selectedDistrict:
            editGeneralInformationController.selectedDistrict.value,
        locationVillageController:
            editGeneralInformationController.locationVillageController.text,
        falGPSController:
            editGeneralInformationController.falGPSController.text,
        dtslfsController:
            editGeneralInformationController.dtslfsController.text,
        ncfpslfsController:
            editGeneralInformationController.ncfpslfsController.text,
        cropAgeController:
            editGeneralInformationController.cropAgeController.text,
        dCulController: editGeneralInformationController.dCulController.text,
        sdCulController: editGeneralInformationController.sdCulController.text,
        thdCulController:
            editGeneralInformationController.thdCulController.text,
        novController: editGeneralInformationController.novController.text,
        afsController: editGeneralInformationController.afsController.text,
        selectedFieldAreaUnit:
            editGeneralInformationController.selectedFieldAreaUnit.value,
        selectedFieldPlantingType:
            editGeneralInformationController.selectedFieldPlantingType.value,
        ninterfieldController:
            editGeneralInformationController.ninterfieldController.text,

        // Plant1
        selectedPlant1Cultivar:
            editPlant1Controller.selectedPlant1Cultivar.value,
        whiteflyCountChoicePlant1:
            editPlant1Controller.whiteflyCountChoicePlant1.value,
        tnawl1Plant1Controller:
            editPlant1Controller.tnawl1Plant1Controller.text,
        tnawl2Plant1Controller: editPlant1Controller.tnawl2Plant1Controller.text,
        tnawl3Plant1Controller: editPlant1Controller.tnawl3Plant1Controller.text,
        tnawl4Plant1Controller: editPlant1Controller.tnawl4Plant1Controller.text,
        tnawl5Plant1Controller: editPlant1Controller.tnawl5Plant1Controller.text,
        selectedCmdSymptomSeverityPlant1: editPlant1Controller.selectedCmdSymptomSeverityPlant1.value,
        selectedCmdInfectionSourcePlant1: editPlant1Controller.selectedCmdInfectionSourcePlant1.value,
        selectedCmdLeafSymptomLocationPlant1: editPlant1Controller.selectedCmdLeafSymptomLocationPlant1.value,
        cmdSystemicityNISControllerPlant1: editPlant1Controller.cmdSystemicityNISControllerPlant1.text,
        cmdSystemicityTNSControllerPlant1: editPlant1Controller.cmdSystemicityTNSControllerPlant1.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant1Checked: editPlant1Controller.mosaicCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant1Checked: editPlant1Controller.leafDiscortionCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant1Checked: editPlant1Controller.veinClearingCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant1Checked: editPlant1Controller.chloroticBlotchCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant1Checked: editPlant1Controller.filiformsCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant1Checked: editPlant1Controller.diebackCMDSymptomsPlant1Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant1Controller: editPlant1Controller.cmdAdditionalNotesPlant1Controller.text,
        selectedCBSDLeafSymptomSeverityPlant1: editPlant1Controller.selectedCBSDLeafSymptomSeverityPlant1.value,
        selectCBSDLeafSymptomLocationPlant1: editPlant1Controller.selectCBSDLeafSymptomLocationPlant1.value,
        selectedCBSDStemSymptomSeverityPlant1: editPlant1Controller.selectedCBSDStemSymptomSeverityPlant1.value,
        selectedCBSDRootSymptomSeverityPlant1: editPlant1Controller.selectedCBSDRootSymptomSeverityPlant1.value,
        cbsdAdditionalNotesPlant1Controller: editPlant1Controller.cbsdAdditionalNotesPlant1Controller.text,
        sbnPlant1Controller: editPlant1Controller.sbnPlant1Controller.text,
        msiPlant1Controller: editPlant1Controller.msiPlant1Controller.text,

        //Plant2
        selectedPlant2Cultivar: editPlant2Controller.selectedPlant2Cultivar.value,
        whiteflyCountChoicePlant2: editPlant2Controller.whiteflyCountChoicePlant2.value,
        tnawl1Plant2Controller: editPlant2Controller.tnawl2Plant2Controller.text,
        tnawl2Plant2Controller: editPlant2Controller.tnawl2Plant2Controller.text,
        tnawl3Plant2Controller: editPlant2Controller.tnawl3Plant2Controller.text,
        tnawl4Plant2Controller: editPlant2Controller.tnawl4Plant2Controller.text,
        tnawl5Plant2Controller: editPlant2Controller.tnawl5Plant2Controller.text,
        selectedCmdSymptomSeverityPlant2: editPlant2Controller.selectedCmdSymptomSeverityPlant2.value,
        selectedCmdInfectionSourcePlant2: editPlant2Controller.selectedCmdInfectionSourcePlant2.value,
        selectedCmdLeafSymptomLocationPlant2: editPlant2Controller.selectedCmdLeafSymptomLocationPlant2.value,
        cmdSystemicityNISControllerPlant2: editPlant2Controller.cmdSystemicityNISControllerPlant2.text,
        cmdSystemicityTNSControllerPlant2: editPlant2Controller.cmdSystemicityTNSControllerPlant2.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant2Checked: editPlant2Controller.mosaicCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant2Checked: editPlant2Controller.leafDiscortionCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant2Checked: editPlant2Controller.veinClearingCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant2Checked: editPlant2Controller.chloroticBlotchCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant2Checked: editPlant2Controller.filiformsCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant2Checked: editPlant2Controller.diebackCMDSymptomsPlant2Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant2Controller: editPlant2Controller.cmdAdditionalNotesPlant2Controller.text,
        selectedCBSDLeafSymptomSeverityPlant2: editPlant2Controller.selectedCBSDLeafSymptomSeverityPlant2.value,
        selectCBSDLeafSymptomLocationPlant2: editPlant2Controller.selectCBSDLeafSymptomLocationPlant2.value,
        selectedCBSDStemSymptomSeverityPlant2: editPlant2Controller.selectedCBSDStemSymptomSeverityPlant2.value,
        selectedCBSDRootSymptomSeverityPlant2: editPlant2Controller.selectedCBSDRootSymptomSeverityPlant2.value,
        cbsdAdditionalNotesPlant2Controller: editPlant2Controller.cbsdAdditionalNotesPlant2Controller.text,
        sbnPlant2Controller: editPlant2Controller.sbnPlant2Controller.text,
        msiPlant2Controller: editPlant2Controller.msiPlant2Controller.text,

        // Plant3
        selectedPlant3Cultivar: editPlant3Controller.selectedPlant3Cultivar.value,
        whiteflyCountChoicePlant3: editPlant3Controller.whiteflyCountChoicePlant3.value,
        tnawl3Plant3Controller: editPlant3Controller.tnawl3Plant3Controller.text,
        tnawl2Plant3Controller: editPlant3Controller.tnawl2Plant3Controller.text,
        tnawl1Plant3Controller: editPlant3Controller.tnawl3Plant3Controller.text,
        tnawl4Plant3Controller: editPlant3Controller.tnawl4Plant3Controller.text,
        tnawl5Plant3Controller: editPlant3Controller.tnawl5Plant3Controller.text,
        selectedCmdSymptomSeverityPlant3: editPlant3Controller.selectedCmdSymptomSeverityPlant3.value,
        selectedCmdInfectionSourcePlant3: editPlant3Controller.selectedCmdInfectionSourcePlant3.value,
        selectedCmdLeafSymptomLocationPlant3: editPlant3Controller.selectedCmdLeafSymptomLocationPlant3.value,
        cmdSystemicityNISControllerPlant3: editPlant3Controller.cmdSystemicityNISControllerPlant3.text,
        cmdSystemicityTNSControllerPlant3: editPlant3Controller.cmdSystemicityTNSControllerPlant3.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant3Checked: editPlant3Controller.mosaicCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant3Checked: editPlant3Controller.leafDiscortionCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant3Checked: editPlant3Controller.veinClearingCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant3Checked: editPlant3Controller.chloroticBlotchCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant3Checked: editPlant3Controller.filiformsCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant3Checked: editPlant3Controller.diebackCMDSymptomsPlant3Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant3Controller: editPlant3Controller.cmdAdditionalNotesPlant3Controller.text,
        selectedCBSDLeafSymptomSeverityPlant3: editPlant3Controller.selectedCBSDLeafSymptomSeverityPlant3.value,
        selectCBSDLeafSymptomLocationPlant3: editPlant3Controller.selectCBSDLeafSymptomLocationPlant3.value,
        selectedCBSDStemSymptomSeverityPlant3: editPlant3Controller.selectedCBSDStemSymptomSeverityPlant3.value,
        selectedCBSDRootSymptomSeverityPlant3: editPlant3Controller.selectedCBSDRootSymptomSeverityPlant3.value,
        cbsdAdditionalNotesPlant3Controller: editPlant3Controller.cbsdAdditionalNotesPlant3Controller.text,
        sbnPlant3Controller: editPlant3Controller.sbnPlant3Controller.text,
        msiPlant3Controller: editPlant3Controller.msiPlant3Controller.text,

        // Plant4
        selectedPlant4Cultivar: editPlant4Controller.selectedPlant4Cultivar.value,
        whiteflyCountChoicePlant4: editPlant4Controller.whiteflyCountChoicePlant4.value,
        tnawl1Plant4Controller: editPlant4Controller.tnawl1Plant4Controller.text,
        tnawl2Plant4Controller: editPlant4Controller.tnawl2Plant4Controller.text,
        tnawl3Plant4Controller: editPlant4Controller.tnawl3Plant4Controller.text,
        tnawl4Plant4Controller: editPlant4Controller.tnawl4Plant4Controller.text,
        tnawl5Plant4Controller: editPlant4Controller.tnawl5Plant4Controller.text,
        selectedCmdSymptomSeverityPlant4: editPlant4Controller.selectedCmdSymptomSeverityPlant4.value,
        selectedCmdInfectionSourcePlant4: editPlant4Controller.selectedCmdInfectionSourcePlant4.value,
        selectedCmdLeafSymptomLocationPlant4: editPlant4Controller.selectedCmdLeafSymptomLocationPlant4.value,
        cmdSystemicityNISControllerPlant4: editPlant4Controller.cmdSystemicityNISControllerPlant4.text,
        cmdSystemicityTNSControllerPlant4: editPlant4Controller.cmdSystemicityTNSControllerPlant4.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant4Checked: editPlant4Controller.mosaicCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant4Checked: editPlant4Controller.leafDiscortionCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant4Checked: editPlant4Controller.veinClearingCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant4Checked: editPlant4Controller.chloroticBlotchCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant4Checked: editPlant4Controller.filiformsCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant4Checked: editPlant4Controller.diebackCMDSymptomsPlant4Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant4Controller: editPlant4Controller.cmdAdditionalNotesPlant4Controller.text,
        selectedCBSDLeafSymptomSeverityPlant4: editPlant4Controller.selectedCBSDLeafSymptomSeverityPlant4.value,
        selectCBSDLeafSymptomLocationPlant4: editPlant4Controller.selectCBSDLeafSymptomLocationPlant4.value,
        selectedCBSDStemSymptomSeverityPlant4: editPlant4Controller.selectedCBSDStemSymptomSeverityPlant4.value,
        selectedCBSDRootSymptomSeverityPlant4: editPlant4Controller.selectedCBSDRootSymptomSeverityPlant4.value,
        cbsdAdditionalNotesPlant4Controller: editPlant4Controller.cbsdAdditionalNotesPlant4Controller.text,
        sbnPlant4Controller: editPlant4Controller.sbnPlant4Controller.text,
        msiPlant4Controller: editPlant4Controller.msiPlant4Controller.text,

        // Plant5
        selectedPlant5Cultivar: editPlant5Controller.selectedPlant5Cultivar.value,
        whiteflyCountChoicePlant5: editPlant5Controller.whiteflyCountChoicePlant5.value,
        tnawl1Plant5Controller: editPlant5Controller.tnawl1Plant5Controller.text,
        tnawl2Plant5Controller: editPlant5Controller.tnawl2Plant5Controller.text,
        tnawl3Plant5Controller: editPlant5Controller.tnawl3Plant5Controller.text,
        tnawl4Plant5Controller: editPlant5Controller.tnawl4Plant5Controller.text,
        tnawl5Plant5Controller: editPlant5Controller.tnawl5Plant5Controller.text,
        selectedCmdSymptomSeverityPlant5: editPlant5Controller.selectedCmdSymptomSeverityPlant5.value,
        selectedCmdInfectionSourcePlant5: editPlant5Controller.selectedCmdInfectionSourcePlant5.value,
        selectedCmdLeafSymptomLocationPlant5: editPlant5Controller.selectedCmdLeafSymptomLocationPlant5.value,
        cmdSystemicityNISControllerPlant5: editPlant5Controller.cmdSystemicityNISControllerPlant5.text,
        cmdSystemicityTNSControllerPlant5: editPlant5Controller.cmdSystemicityTNSControllerPlant5.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant5Checked: editPlant5Controller.mosaicCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant5Checked: editPlant5Controller.leafDiscortionCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant5Checked: editPlant5Controller.veinClearingCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant5Checked: editPlant5Controller.chloroticBlotchCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant5Checked: editPlant5Controller.filiformsCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant5Checked: editPlant5Controller.diebackCMDSymptomsPlant5Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant5Controller: editPlant5Controller.cmdAdditionalNotesPlant5Controller.text,
        selectedCBSDLeafSymptomSeverityPlant5: editPlant5Controller.selectedCBSDLeafSymptomSeverityPlant5.value,
        selectCBSDLeafSymptomLocationPlant5: editPlant5Controller.selectCBSDLeafSymptomLocationPlant5.value,
        selectedCBSDStemSymptomSeverityPlant5: editPlant5Controller.selectedCBSDStemSymptomSeverityPlant5.value,
        selectedCBSDRootSymptomSeverityPlant5: editPlant5Controller.selectedCBSDRootSymptomSeverityPlant5.value,
        cbsdAdditionalNotesPlant5Controller: editPlant5Controller.cbsdAdditionalNotesPlant5Controller.text,
        sbnPlant5Controller: editPlant5Controller.sbnPlant5Controller.text,
        msiPlant5Controller: editPlant5Controller.msiPlant5Controller.text,

        // Plant6
        selectedPlant6Cultivar: editPlant6Controller.selectedPlant6Cultivar.value,
        whiteflyCountChoicePlant6: editPlant6Controller.whiteflyCountChoicePlant6.value,
        tnawl1Plant6Controller: editPlant6Controller.tnawl1Plant6Controller.text,
        tnawl2Plant6Controller: editPlant6Controller.tnawl2Plant6Controller.text,
        tnawl3Plant6Controller: editPlant6Controller.tnawl3Plant6Controller.text,
        tnawl4Plant6Controller: editPlant6Controller.tnawl4Plant6Controller.text,
        tnawl5Plant6Controller: editPlant6Controller.tnawl5Plant6Controller.text,
        selectedCmdSymptomSeverityPlant6: editPlant6Controller.selectedCmdSymptomSeverityPlant6.value,
        selectedCmdInfectionSourcePlant6: editPlant6Controller.selectedCmdInfectionSourcePlant6.value,
        selectedCmdLeafSymptomLocationPlant6: editPlant6Controller.selectedCmdLeafSymptomLocationPlant6.value,
        cmdSystemicityNISControllerPlant6: editPlant6Controller.cmdSystemicityNISControllerPlant6.text,
        cmdSystemicityTNSControllerPlant6: editPlant6Controller.cmdSystemicityTNSControllerPlant6.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant6Checked: editPlant6Controller.mosaicCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant6Checked: editPlant6Controller.leafDiscortionCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant6Checked: editPlant6Controller.veinClearingCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant6Checked: editPlant6Controller.chloroticBlotchCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant6Checked: editPlant6Controller.filiformsCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant6Checked: editPlant6Controller.diebackCMDSymptomsPlant6Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant6Controller: editPlant6Controller.cmdAdditionalNotesPlant6Controller.text,
        selectedCBSDLeafSymptomSeverityPlant6: editPlant6Controller.selectedCBSDLeafSymptomSeverityPlant6.value,
        selectCBSDLeafSymptomLocationPlant6: editPlant6Controller.selectCBSDLeafSymptomLocationPlant6.value,
        selectedCBSDStemSymptomSeverityPlant6: editPlant6Controller.selectedCBSDStemSymptomSeverityPlant6.value,
        selectedCBSDRootSymptomSeverityPlant6: editPlant6Controller.selectedCBSDRootSymptomSeverityPlant6.value,
        cbsdAdditionalNotesPlant6Controller: editPlant6Controller.cbsdAdditionalNotesPlant6Controller.text,
        sbnPlant6Controller: editPlant6Controller.sbnPlant6Controller.text,
        msiPlant6Controller: editPlant6Controller.msiPlant6Controller.text,

        // Plant7
        selectedPlant7Cultivar: editPlant7Controller.selectedPlant7Cultivar.value,
        whiteflyCountChoicePlant7: editPlant7Controller.whiteflyCountChoicePlant7.value,
        tnawl1Plant7Controller: editPlant7Controller.tnawl1Plant7Controller.text,
        tnawl2Plant7Controller: editPlant7Controller.tnawl2Plant7Controller.text,
        tnawl3Plant7Controller: editPlant7Controller.tnawl3Plant7Controller.text,
        tnawl4Plant7Controller: editPlant7Controller.tnawl4Plant7Controller.text,
        tnawl5Plant7Controller: editPlant7Controller.tnawl5Plant7Controller.text,
        selectedCmdSymptomSeverityPlant7: editPlant7Controller.selectedCmdSymptomSeverityPlant7.value,
        selectedCmdInfectionSourcePlant7: editPlant7Controller.selectedCmdInfectionSourcePlant7.value,
        selectedCmdLeafSymptomLocationPlant7: editPlant7Controller.selectedCmdLeafSymptomLocationPlant7.value,
        cmdSystemicityNISControllerPlant7: editPlant7Controller.cmdSystemicityNISControllerPlant7.text,
        cmdSystemicityTNSControllerPlant7: editPlant7Controller.cmdSystemicityTNSControllerPlant7.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant7Checked: editPlant7Controller.mosaicCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant7Checked: editPlant7Controller.leafDiscortionCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant7Checked: editPlant7Controller.veinClearingCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant7Checked: editPlant7Controller.chloroticBlotchCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant7Checked: editPlant7Controller.filiformsCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant7Checked: editPlant7Controller.diebackCMDSymptomsPlant7Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant7Controller: editPlant7Controller.cmdAdditionalNotesPlant7Controller.text,
        selectedCBSDLeafSymptomSeverityPlant7: editPlant7Controller.selectedCBSDLeafSymptomSeverityPlant7.value,
        selectCBSDLeafSymptomLocationPlant7: editPlant7Controller.selectCBSDLeafSymptomLocationPlant7.value,
        selectedCBSDStemSymptomSeverityPlant7: editPlant7Controller.selectedCBSDStemSymptomSeverityPlant7.value,
        selectedCBSDRootSymptomSeverityPlant7: editPlant7Controller.selectedCBSDRootSymptomSeverityPlant7.value,
        cbsdAdditionalNotesPlant7Controller: editPlant7Controller.cbsdAdditionalNotesPlant7Controller.text,
        sbnPlant7Controller: editPlant7Controller.sbnPlant7Controller.text,
        msiPlant7Controller: editPlant7Controller.msiPlant7Controller.text,

        // Plant8
        selectedPlant8Cultivar: editPlant8Controller.selectedPlant8Cultivar.value,
        whiteflyCountChoicePlant8: editPlant8Controller.whiteflyCountChoicePlant8.value,
        tnawl1Plant8Controller: editPlant8Controller.tnawl1Plant8Controller.text,
        tnawl2Plant8Controller: editPlant8Controller.tnawl2Plant8Controller.text,
        tnawl3Plant8Controller: editPlant8Controller.tnawl3Plant8Controller.text,
        tnawl4Plant8Controller: editPlant8Controller.tnawl4Plant8Controller.text,
        tnawl5Plant8Controller: editPlant8Controller.tnawl5Plant8Controller.text,
        selectedCmdSymptomSeverityPlant8: editPlant8Controller.selectedCmdSymptomSeverityPlant8.value,
        selectedCmdInfectionSourcePlant8: editPlant8Controller.selectedCmdInfectionSourcePlant8.value,
        selectedCmdLeafSymptomLocationPlant8: editPlant8Controller.selectedCmdLeafSymptomLocationPlant8.value,
        cmdSystemicityNISControllerPlant8: editPlant8Controller.cmdSystemicityNISControllerPlant8.text,
        cmdSystemicityTNSControllerPlant8: editPlant8Controller.cmdSystemicityTNSControllerPlant8.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant8Checked: editPlant8Controller.mosaicCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant8Checked: editPlant8Controller.leafDiscortionCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant8Checked: editPlant8Controller.veinClearingCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant8Checked: editPlant8Controller.chloroticBlotchCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant8Checked: editPlant8Controller.filiformsCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant8Checked: editPlant8Controller.diebackCMDSymptomsPlant8Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant8Controller: editPlant8Controller.cmdAdditionalNotesPlant8Controller.text,
        selectedCBSDLeafSymptomSeverityPlant8: editPlant8Controller.selectedCBSDLeafSymptomSeverityPlant8.value,
        selectCBSDLeafSymptomLocationPlant8: editPlant8Controller.selectCBSDLeafSymptomLocationPlant8.value,
        selectedCBSDStemSymptomSeverityPlant8: editPlant8Controller.selectedCBSDStemSymptomSeverityPlant8.value,
        selectedCBSDRootSymptomSeverityPlant8: editPlant8Controller.selectedCBSDRootSymptomSeverityPlant8.value,
        cbsdAdditionalNotesPlant8Controller: editPlant8Controller.cbsdAdditionalNotesPlant8Controller.text,
        sbnPlant8Controller: editPlant8Controller.sbnPlant8Controller.text,
        msiPlant8Controller: editPlant8Controller.msiPlant8Controller.text,

        // Plant9
        selectedPlant9Cultivar: editPlant9Controller.selectedPlant9Cultivar.value,
        whiteflyCountChoicePlant9: editPlant9Controller.whiteflyCountChoicePlant9.value,
        tnawl1Plant9Controller: editPlant9Controller.tnawl1Plant9Controller.text,
        tnawl2Plant9Controller: editPlant9Controller.tnawl2Plant9Controller.text,
        tnawl3Plant9Controller: editPlant9Controller.tnawl3Plant9Controller.text,
        tnawl4Plant9Controller: editPlant9Controller.tnawl4Plant9Controller.text,
        tnawl5Plant9Controller: editPlant9Controller.tnawl5Plant9Controller.text,
        selectedCmdSymptomSeverityPlant9: editPlant9Controller.selectedCmdSymptomSeverityPlant9.value,
        selectedCmdInfectionSourcePlant9: editPlant9Controller.selectedCmdInfectionSourcePlant9.value,
        selectedCmdLeafSymptomLocationPlant9: editPlant9Controller.selectedCmdLeafSymptomLocationPlant9.value,
        cmdSystemicityNISControllerPlant9: editPlant9Controller.cmdSystemicityNISControllerPlant9.text,
        cmdSystemicityTNSControllerPlant9: editPlant9Controller.cmdSystemicityTNSControllerPlant9.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant9Checked: editPlant9Controller.mosaicCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant9Checked: editPlant9Controller.leafDiscortionCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant9Checked: editPlant9Controller.veinClearingCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant9Checked: editPlant9Controller.chloroticBlotchCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant9Checked: editPlant9Controller.filiformsCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant9Checked: editPlant9Controller.diebackCMDSymptomsPlant9Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant9Controller: editPlant9Controller.cmdAdditionalNotesPlant9Controller.text,
        selectedCBSDLeafSymptomSeverityPlant9: editPlant9Controller.selectedCBSDLeafSymptomSeverityPlant9.value,
        selectCBSDLeafSymptomLocationPlant9: editPlant9Controller.selectCBSDLeafSymptomLocationPlant9.value,
        selectedCBSDStemSymptomSeverityPlant9: editPlant9Controller.selectedCBSDStemSymptomSeverityPlant9.value,
        selectedCBSDRootSymptomSeverityPlant9: editPlant9Controller.selectedCBSDRootSymptomSeverityPlant9.value,
        cbsdAdditionalNotesPlant9Controller: editPlant9Controller.cbsdAdditionalNotesPlant9Controller.text,
        sbnPlant9Controller: editPlant9Controller.sbnPlant9Controller.text,
        msiPlant9Controller: editPlant9Controller.msiPlant9Controller.text,

        // Plant10
        selectedPlant10Cultivar: editPlant10Controller.selectedPlant10Cultivar.value,
        whiteflyCountChoicePlant10: editPlant10Controller.whiteflyCountChoicePlant10.value,
        tnawl1Plant10Controller: editPlant10Controller.tnawl1Plant10Controller.text,
        tnawl2Plant10Controller: editPlant10Controller.tnawl2Plant10Controller.text,
        tnawl3Plant10Controller: editPlant10Controller.tnawl3Plant10Controller.text,
        tnawl4Plant10Controller: editPlant10Controller.tnawl4Plant10Controller.text,
        tnawl5Plant10Controller: editPlant10Controller.tnawl5Plant10Controller.text,
        selectedCmdSymptomSeverityPlant10: editPlant10Controller.selectedCmdSymptomSeverityPlant10.value,
        selectedCmdInfectionSourcePlant10: editPlant10Controller.selectedCmdInfectionSourcePlant10.value,
        selectedCmdLeafSymptomLocationPlant10: editPlant10Controller.selectedCmdLeafSymptomLocationPlant10.value,
        cmdSystemicityNISControllerPlant10: editPlant10Controller.cmdSystemicityNISControllerPlant10.text,
        cmdSystemicityTNSControllerPlant10: editPlant10Controller.cmdSystemicityTNSControllerPlant10.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant10Checked: editPlant10Controller.mosaicCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant10Checked: editPlant10Controller.leafDiscortionCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant10Checked: editPlant10Controller.veinClearingCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant10Checked: editPlant10Controller.chloroticBlotchCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant10Checked: editPlant10Controller.filiformsCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant10Checked: editPlant10Controller.diebackCMDSymptomsPlant10Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant10Controller: editPlant10Controller.cmdAdditionalNotesPlant10Controller.text,
        selectedCBSDLeafSymptomSeverityPlant10: editPlant10Controller.selectedCBSDLeafSymptomSeverityPlant10.value,
        selectCBSDLeafSymptomLocationPlant10: editPlant10Controller.selectCBSDLeafSymptomLocationPlant10.value,
        selectedCBSDStemSymptomSeverityPlant10: editPlant10Controller.selectedCBSDStemSymptomSeverityPlant10.value,
        selectedCBSDRootSymptomSeverityPlant10: editPlant10Controller.selectedCBSDRootSymptomSeverityPlant10.value,
        cbsdAdditionalNotesPlant10Controller: editPlant10Controller.cbsdAdditionalNotesPlant10Controller.text,
        sbnPlant10Controller: editPlant10Controller.sbnPlant10Controller.text,
        msiPlant10Controller: editPlant10Controller.msiPlant10Controller.text,

        // Plant11
        selectedPlant11Cultivar: editPlant11Controller.selectedPlant11Cultivar.value,
        whiteflyCountChoicePlant11: editPlant11Controller.whiteflyCountChoicePlant11.value,
        tnawl1Plant11Controller: editPlant11Controller.tnawl1Plant11Controller.text,
        tnawl2Plant11Controller: editPlant11Controller.tnawl2Plant11Controller.text,
        tnawl3Plant11Controller: editPlant11Controller.tnawl3Plant11Controller.text,
        tnawl4Plant11Controller: editPlant11Controller.tnawl4Plant11Controller.text,
        tnawl5Plant11Controller: editPlant11Controller.tnawl5Plant11Controller.text,
        selectedCmdSymptomSeverityPlant11: editPlant11Controller.selectedCmdSymptomSeverityPlant11.value,
        selectedCmdInfectionSourcePlant11: editPlant11Controller.selectedCmdInfectionSourcePlant11.value,
        selectedCmdLeafSymptomLocationPlant11: editPlant11Controller.selectedCmdLeafSymptomLocationPlant11.value,
        cmdSystemicityNISControllerPlant11: editPlant11Controller.cmdSystemicityNISControllerPlant11.text,
        cmdSystemicityTNSControllerPlant11: editPlant11Controller.cmdSystemicityTNSControllerPlant11.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant11Checked: editPlant11Controller.mosaicCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant11Checked: editPlant11Controller.leafDiscortionCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant11Checked: editPlant11Controller.veinClearingCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant11Checked: editPlant11Controller.chloroticBlotchCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant11Checked: editPlant11Controller.filiformsCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant11Checked: editPlant11Controller.diebackCMDSymptomsPlant11Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant11Controller: editPlant11Controller.cmdAdditionalNotesPlant11Controller.text,
        selectedCBSDLeafSymptomSeverityPlant11: editPlant11Controller.selectedCBSDLeafSymptomSeverityPlant11.value,
        selectCBSDLeafSymptomLocationPlant11: editPlant11Controller.selectCBSDLeafSymptomLocationPlant11.value,
        selectedCBSDStemSymptomSeverityPlant11: editPlant11Controller.selectedCBSDStemSymptomSeverityPlant11.value,
        selectedCBSDRootSymptomSeverityPlant11: editPlant11Controller.selectedCBSDRootSymptomSeverityPlant11.value,
        cbsdAdditionalNotesPlant11Controller: editPlant11Controller.cbsdAdditionalNotesPlant11Controller.text,
        sbnPlant11Controller: editPlant11Controller.sbnPlant11Controller.text,
        msiPlant11Controller: editPlant11Controller.msiPlant11Controller.text,

        // Plant12
        selectedPlant12Cultivar: editPlant12Controller.selectedPlant12Cultivar.value,
        whiteflyCountChoicePlant12: editPlant12Controller.whiteflyCountChoicePlant12.value,
        tnawl1Plant12Controller: editPlant12Controller.tnawl1Plant12Controller.text,
        tnawl2Plant12Controller: editPlant12Controller.tnawl2Plant12Controller.text,
        tnawl3Plant12Controller: editPlant12Controller.tnawl3Plant12Controller.text,
        tnawl4Plant12Controller: editPlant12Controller.tnawl4Plant12Controller.text,
        tnawl5Plant12Controller: editPlant12Controller.tnawl5Plant12Controller.text,
        selectedCmdSymptomSeverityPlant12: editPlant12Controller.selectedCmdSymptomSeverityPlant12.value,
        selectedCmdInfectionSourcePlant12: editPlant12Controller.selectedCmdInfectionSourcePlant12.value,
        selectedCmdLeafSymptomLocationPlant12: editPlant12Controller.selectedCmdLeafSymptomLocationPlant12.value,
        cmdSystemicityNISControllerPlant12: editPlant12Controller.cmdSystemicityNISControllerPlant12.text,
        cmdSystemicityTNSControllerPlant12: editPlant12Controller.cmdSystemicityTNSControllerPlant12.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant12Checked: editPlant12Controller.mosaicCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant12Checked: editPlant12Controller.leafDiscortionCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant12Checked: editPlant12Controller.veinClearingCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant12Checked: editPlant12Controller.chloroticBlotchCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant12Checked: editPlant12Controller.filiformsCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant12Checked: editPlant12Controller.diebackCMDSymptomsPlant12Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant12Controller: editPlant12Controller.cmdAdditionalNotesPlant12Controller.text,
        selectedCBSDLeafSymptomSeverityPlant12: editPlant12Controller.selectedCBSDLeafSymptomSeverityPlant12.value,
        selectCBSDLeafSymptomLocationPlant12: editPlant12Controller.selectCBSDLeafSymptomLocationPlant12.value,
        selectedCBSDStemSymptomSeverityPlant12: editPlant12Controller.selectedCBSDStemSymptomSeverityPlant12.value,
        selectedCBSDRootSymptomSeverityPlant12: editPlant12Controller.selectedCBSDRootSymptomSeverityPlant12.value,
        cbsdAdditionalNotesPlant12Controller: editPlant12Controller.cbsdAdditionalNotesPlant12Controller.text,
        sbnPlant12Controller: editPlant12Controller.sbnPlant12Controller.text,
        msiPlant12Controller: editPlant12Controller.msiPlant12Controller.text,

        // Plant13
        selectedPlant13Cultivar: editPlant13Controller.selectedPlant13Cultivar.value,
        whiteflyCountChoicePlant13: editPlant13Controller.whiteflyCountChoicePlant13.value,
        tnawl1Plant13Controller: editPlant13Controller.tnawl1Plant13Controller.text,
        tnawl2Plant13Controller: editPlant13Controller.tnawl2Plant13Controller.text,
        tnawl3Plant13Controller: editPlant13Controller.tnawl3Plant13Controller.text,
        tnawl4Plant13Controller: editPlant13Controller.tnawl4Plant13Controller.text,
        tnawl5Plant13Controller: editPlant13Controller.tnawl5Plant13Controller.text,
        selectedCmdSymptomSeverityPlant13: editPlant13Controller.selectedCmdSymptomSeverityPlant13.value,
        selectedCmdInfectionSourcePlant13: editPlant13Controller.selectedCmdInfectionSourcePlant13.value,
        selectedCmdLeafSymptomLocationPlant13: editPlant13Controller.selectedCmdLeafSymptomLocationPlant13.value,
        cmdSystemicityNISControllerPlant13: editPlant13Controller.cmdSystemicityNISControllerPlant13.text,
        cmdSystemicityTNSControllerPlant13: editPlant13Controller.cmdSystemicityTNSControllerPlant13.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant13Checked: editPlant13Controller.mosaicCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant13Checked: editPlant13Controller.leafDiscortionCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant13Checked: editPlant13Controller.veinClearingCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant13Checked: editPlant13Controller.chloroticBlotchCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant13Checked: editPlant13Controller.filiformsCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant13Checked: editPlant13Controller.diebackCMDSymptomsPlant13Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant13Controller: editPlant13Controller.cmdAdditionalNotesPlant13Controller.text,
        selectedCBSDLeafSymptomSeverityPlant13: editPlant13Controller.selectedCBSDLeafSymptomSeverityPlant13.value,
        selectCBSDLeafSymptomLocationPlant13: editPlant13Controller.selectCBSDLeafSymptomLocationPlant13.value,
        selectedCBSDStemSymptomSeverityPlant13: editPlant13Controller.selectedCBSDStemSymptomSeverityPlant13.value,
        selectedCBSDRootSymptomSeverityPlant13: editPlant13Controller.selectedCBSDRootSymptomSeverityPlant13.value,
        cbsdAdditionalNotesPlant13Controller: editPlant13Controller.cbsdAdditionalNotesPlant13Controller.text,
        sbnPlant13Controller: editPlant13Controller.sbnPlant13Controller.text,
        msiPlant13Controller: editPlant13Controller.msiPlant13Controller.text,

        // Plant14
        selectedPlant14Cultivar: editPlant14Controller.selectedPlant14Cultivar.value,
        whiteflyCountChoicePlant14: editPlant14Controller.whiteflyCountChoicePlant14.value,
        tnawl1Plant14Controller: editPlant14Controller.tnawl1Plant14Controller.text,
        tnawl2Plant14Controller: editPlant14Controller.tnawl2Plant14Controller.text,
        tnawl3Plant14Controller: editPlant14Controller.tnawl3Plant14Controller.text,
        tnawl4Plant14Controller: editPlant14Controller.tnawl4Plant14Controller.text,
        tnawl5Plant14Controller: editPlant14Controller.tnawl5Plant14Controller.text,
        selectedCmdSymptomSeverityPlant14: editPlant14Controller.selectedCmdSymptomSeverityPlant14.value,
        selectedCmdInfectionSourcePlant14: editPlant14Controller.selectedCmdInfectionSourcePlant14.value,
        selectedCmdLeafSymptomLocationPlant14: editPlant14Controller.selectedCmdLeafSymptomLocationPlant14.value,
        cmdSystemicityNISControllerPlant14: editPlant14Controller.cmdSystemicityNISControllerPlant14.text,
        cmdSystemicityTNSControllerPlant14: editPlant14Controller.cmdSystemicityTNSControllerPlant14.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant14Checked: editPlant14Controller.mosaicCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant14Checked: editPlant14Controller.leafDiscortionCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant14Checked: editPlant14Controller.veinClearingCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant14Checked: editPlant14Controller.chloroticBlotchCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant14Checked: editPlant14Controller.filiformsCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant14Checked: editPlant14Controller.diebackCMDSymptomsPlant14Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant14Controller: editPlant14Controller.cmdAdditionalNotesPlant14Controller.text,
        selectedCBSDLeafSymptomSeverityPlant14: editPlant14Controller.selectedCBSDLeafSymptomSeverityPlant14.value,
        selectCBSDLeafSymptomLocationPlant14: editPlant14Controller.selectCBSDLeafSymptomLocationPlant14.value,
        selectedCBSDStemSymptomSeverityPlant14: editPlant14Controller.selectedCBSDStemSymptomSeverityPlant14.value,
        selectedCBSDRootSymptomSeverityPlant14: editPlant14Controller.selectedCBSDRootSymptomSeverityPlant14.value,
        cbsdAdditionalNotesPlant14Controller: editPlant14Controller.cbsdAdditionalNotesPlant14Controller.text,
        sbnPlant14Controller: editPlant14Controller.sbnPlant14Controller.text,
        msiPlant14Controller: editPlant14Controller.msiPlant14Controller.text,

        // Plant15
        selectedPlant15Cultivar: editPlant15Controller.selectedPlant15Cultivar.value,
        whiteflyCountChoicePlant15: editPlant15Controller.whiteflyCountChoicePlant15.value,
        tnawl1Plant15Controller: editPlant15Controller.tnawl1Plant15Controller.text,
        tnawl2Plant15Controller: editPlant15Controller.tnawl2Plant15Controller.text,
        tnawl3Plant15Controller: editPlant15Controller.tnawl3Plant15Controller.text,
        tnawl4Plant15Controller: editPlant15Controller.tnawl4Plant15Controller.text,
        tnawl5Plant15Controller: editPlant15Controller.tnawl5Plant15Controller.text,
        selectedCmdSymptomSeverityPlant15: editPlant15Controller.selectedCmdSymptomSeverityPlant15.value,
        selectedCmdInfectionSourcePlant15: editPlant15Controller.selectedCmdInfectionSourcePlant15.value,
        selectedCmdLeafSymptomLocationPlant15: editPlant15Controller.selectedCmdLeafSymptomLocationPlant15.value,
        cmdSystemicityNISControllerPlant15: editPlant15Controller.cmdSystemicityNISControllerPlant15.text,
        cmdSystemicityTNSControllerPlant15: editPlant15Controller.cmdSystemicityTNSControllerPlant15.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant15Checked: editPlant15Controller.mosaicCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant15Checked: editPlant15Controller.leafDiscortionCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant15Checked: editPlant15Controller.veinClearingCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant15Checked: editPlant15Controller.chloroticBlotchCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant15Checked: editPlant15Controller.filiformsCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant15Checked: editPlant15Controller.diebackCMDSymptomsPlant15Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant15Controller: editPlant15Controller.cmdAdditionalNotesPlant15Controller.text,
        selectedCBSDLeafSymptomSeverityPlant15: editPlant15Controller.selectedCBSDLeafSymptomSeverityPlant15.value,
        selectCBSDLeafSymptomLocationPlant15: editPlant15Controller.selectCBSDLeafSymptomLocationPlant15.value,
        selectedCBSDStemSymptomSeverityPlant15: editPlant15Controller.selectedCBSDStemSymptomSeverityPlant15.value,
        selectedCBSDRootSymptomSeverityPlant15: editPlant15Controller.selectedCBSDRootSymptomSeverityPlant15.value,
        cbsdAdditionalNotesPlant15Controller: editPlant15Controller.cbsdAdditionalNotesPlant15Controller.text,
        sbnPlant15Controller: editPlant15Controller.sbnPlant15Controller.text,
        msiPlant15Controller: editPlant15Controller.msiPlant15Controller.text,
        // Plant16
        selectedPlant16Cultivar: editPlant16Controller.selectedPlant16Cultivar.value,
        whiteflyCountChoicePlant16: editPlant16Controller.whiteflyCountChoicePlant16.value,
        tnawl1Plant16Controller: editPlant16Controller.tnawl1Plant16Controller.text,
        tnawl2Plant16Controller: editPlant16Controller.tnawl2Plant16Controller.text,
        tnawl3Plant16Controller: editPlant16Controller.tnawl3Plant16Controller.text,
        tnawl4Plant16Controller: editPlant16Controller.tnawl4Plant16Controller.text,
        tnawl5Plant16Controller: editPlant16Controller.tnawl5Plant16Controller.text,
        selectedCmdSymptomSeverityPlant16: editPlant16Controller.selectedCmdSymptomSeverityPlant16.value,
        selectedCmdInfectionSourcePlant16: editPlant16Controller.selectedCmdInfectionSourcePlant16.value,
        selectedCmdLeafSymptomLocationPlant16: editPlant16Controller.selectedCmdLeafSymptomLocationPlant16.value,
        cmdSystemicityNISControllerPlant16: editPlant16Controller.cmdSystemicityNISControllerPlant16.text,
        cmdSystemicityTNSControllerPlant16: editPlant16Controller.cmdSystemicityTNSControllerPlant16.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant16Checked: editPlant16Controller.mosaicCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant16Checked: editPlant16Controller.leafDiscortionCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant16Checked: editPlant16Controller.veinClearingCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant16Checked: editPlant16Controller.chloroticBlotchCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant16Checked: editPlant16Controller.filiformsCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant16Checked: editPlant16Controller.diebackCMDSymptomsPlant16Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant16Controller: editPlant16Controller.cmdAdditionalNotesPlant16Controller.text,
        selectedCBSDLeafSymptomSeverityPlant16: editPlant16Controller.selectedCBSDLeafSymptomSeverityPlant16.value,
        selectCBSDLeafSymptomLocationPlant16: editPlant16Controller.selectCBSDLeafSymptomLocationPlant16.value,
        selectedCBSDStemSymptomSeverityPlant16: editPlant16Controller.selectedCBSDStemSymptomSeverityPlant16.value,
        selectedCBSDRootSymptomSeverityPlant16: editPlant16Controller.selectedCBSDRootSymptomSeverityPlant16.value,
        cbsdAdditionalNotesPlant16Controller: editPlant16Controller.cbsdAdditionalNotesPlant16Controller.text,
        sbnPlant16Controller: editPlant16Controller.sbnPlant16Controller.text,
        msiPlant16Controller: editPlant16Controller.msiPlant16Controller.text,

        // Plant17
        selectedPlant17Cultivar: editPlant17Controller.selectedPlant17Cultivar.value,
        whiteflyCountChoicePlant17: editPlant17Controller.whiteflyCountChoicePlant17.value,
        tnawl1Plant17Controller: editPlant17Controller.tnawl1Plant17Controller.text,
        tnawl2Plant17Controller: editPlant17Controller.tnawl2Plant17Controller.text,
        tnawl3Plant17Controller: editPlant17Controller.tnawl3Plant17Controller.text,
        tnawl4Plant17Controller: editPlant17Controller.tnawl4Plant17Controller.text,
        tnawl5Plant17Controller: editPlant17Controller.tnawl5Plant17Controller.text,
        selectedCmdSymptomSeverityPlant17: editPlant17Controller.selectedCmdSymptomSeverityPlant17.value,
        selectedCmdInfectionSourcePlant17: editPlant17Controller.selectedCmdInfectionSourcePlant17.value,
        selectedCmdLeafSymptomLocationPlant17: editPlant17Controller.selectedCmdLeafSymptomLocationPlant17.value,
        cmdSystemicityNISControllerPlant17: editPlant17Controller.cmdSystemicityNISControllerPlant17.text,
        cmdSystemicityTNSControllerPlant17: editPlant17Controller.cmdSystemicityTNSControllerPlant17.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant17Checked: editPlant17Controller.mosaicCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant17Checked: editPlant17Controller.leafDiscortionCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant17Checked: editPlant17Controller.veinClearingCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant17Checked: editPlant17Controller.chloroticBlotchCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant17Checked: editPlant17Controller.filiformsCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant17Checked: editPlant17Controller.diebackCMDSymptomsPlant17Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant17Controller: editPlant17Controller.cmdAdditionalNotesPlant17Controller.text,
        selectedCBSDLeafSymptomSeverityPlant17: editPlant17Controller.selectedCBSDLeafSymptomSeverityPlant17.value,
        selectCBSDLeafSymptomLocationPlant17: editPlant17Controller.selectCBSDLeafSymptomLocationPlant17.value,
        selectedCBSDStemSymptomSeverityPlant17: editPlant17Controller.selectedCBSDStemSymptomSeverityPlant17.value,
        selectedCBSDRootSymptomSeverityPlant17: editPlant17Controller.selectedCBSDRootSymptomSeverityPlant17.value,
        cbsdAdditionalNotesPlant17Controller: editPlant17Controller.cbsdAdditionalNotesPlant17Controller.text,
        sbnPlant17Controller: editPlant17Controller.sbnPlant17Controller.text,
        msiPlant17Controller: editPlant17Controller.msiPlant17Controller.text,

        // Plant18
        selectedPlant18Cultivar: editPlant18Controller.selectedPlant18Cultivar.value,
        whiteflyCountChoicePlant18: editPlant18Controller.whiteflyCountChoicePlant18.value,
        tnawl1Plant18Controller: editPlant18Controller.tnawl1Plant18Controller.text,
        tnawl2Plant18Controller: editPlant18Controller.tnawl2Plant18Controller.text,
        tnawl3Plant18Controller: editPlant18Controller.tnawl3Plant18Controller.text,
        tnawl4Plant18Controller: editPlant18Controller.tnawl4Plant18Controller.text,
        tnawl5Plant18Controller: editPlant18Controller.tnawl5Plant18Controller.text,
        selectedCmdSymptomSeverityPlant18: editPlant18Controller.selectedCmdSymptomSeverityPlant18.value,
        selectedCmdInfectionSourcePlant18: editPlant18Controller.selectedCmdInfectionSourcePlant18.value,
        selectedCmdLeafSymptomLocationPlant18: editPlant18Controller.selectedCmdLeafSymptomLocationPlant18.value,
        cmdSystemicityNISControllerPlant18: editPlant18Controller.cmdSystemicityNISControllerPlant18.text,
        cmdSystemicityTNSControllerPlant18: editPlant18Controller.cmdSystemicityTNSControllerPlant18.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant18Checked: editPlant18Controller.mosaicCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant18Checked: editPlant18Controller.leafDiscortionCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant18Checked: editPlant18Controller.veinClearingCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant18Checked: editPlant18Controller.chloroticBlotchCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant18Checked: editPlant18Controller.filiformsCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant18Checked: editPlant18Controller.diebackCMDSymptomsPlant18Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant18Controller: editPlant18Controller.cmdAdditionalNotesPlant18Controller.text,
        selectedCBSDLeafSymptomSeverityPlant18: editPlant18Controller.selectedCBSDLeafSymptomSeverityPlant18.value,
        selectCBSDLeafSymptomLocationPlant18: editPlant18Controller.selectCBSDLeafSymptomLocationPlant18.value,
        selectedCBSDStemSymptomSeverityPlant18: editPlant18Controller.selectedCBSDStemSymptomSeverityPlant18.value,
        selectedCBSDRootSymptomSeverityPlant18: editPlant18Controller.selectedCBSDRootSymptomSeverityPlant18.value,
        cbsdAdditionalNotesPlant18Controller: editPlant18Controller.cbsdAdditionalNotesPlant18Controller.text,
        sbnPlant18Controller: editPlant18Controller.sbnPlant18Controller.text,
        msiPlant18Controller: editPlant18Controller.msiPlant18Controller.text,

        // Plant18
        selectedPlant19Cultivar: editPlant19Controller.selectedPlant19Cultivar.value,
        whiteflyCountChoicePlant19: editPlant19Controller.whiteflyCountChoicePlant19.value,
        tnawl1Plant19Controller: editPlant19Controller.tnawl1Plant19Controller.text,
        tnawl2Plant19Controller: editPlant19Controller.tnawl2Plant19Controller.text,
        tnawl3Plant19Controller: editPlant19Controller.tnawl3Plant19Controller.text,
        tnawl4Plant19Controller: editPlant19Controller.tnawl4Plant19Controller.text,
        tnawl5Plant19Controller: editPlant19Controller.tnawl5Plant19Controller.text,
        selectedCmdSymptomSeverityPlant19: editPlant19Controller.selectedCmdSymptomSeverityPlant19.value,
        selectedCmdInfectionSourcePlant19: editPlant19Controller.selectedCmdInfectionSourcePlant19.value,
        selectedCmdLeafSymptomLocationPlant19: editPlant19Controller.selectedCmdLeafSymptomLocationPlant19.value,
        cmdSystemicityNISControllerPlant19: editPlant19Controller.cmdSystemicityNISControllerPlant19.text,
        cmdSystemicityTNSControllerPlant19: editPlant19Controller.cmdSystemicityTNSControllerPlant19.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant19Checked: editPlant19Controller.mosaicCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant19Checked: editPlant19Controller.leafDiscortionCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant19Checked: editPlant19Controller.veinClearingCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant19Checked: editPlant19Controller.chloroticBlotchCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant19Checked: editPlant19Controller.filiformsCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant19Checked: editPlant19Controller.diebackCMDSymptomsPlant19Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant19Controller: editPlant19Controller.cmdAdditionalNotesPlant19Controller.text,
        selectedCBSDLeafSymptomSeverityPlant19: editPlant19Controller.selectedCBSDLeafSymptomSeverityPlant19.value,
        selectCBSDLeafSymptomLocationPlant19: editPlant19Controller.selectCBSDLeafSymptomLocationPlant19.value,
        selectedCBSDStemSymptomSeverityPlant19: editPlant19Controller.selectedCBSDStemSymptomSeverityPlant19.value,
        selectedCBSDRootSymptomSeverityPlant19: editPlant19Controller.selectedCBSDRootSymptomSeverityPlant19.value,
        cbsdAdditionalNotesPlant19Controller: editPlant19Controller.cbsdAdditionalNotesPlant19Controller.text,
        sbnPlant19Controller: editPlant19Controller.sbnPlant19Controller.text,
        msiPlant19Controller: editPlant19Controller.msiPlant19Controller.text,

        // Plant20
        selectedPlant20Cultivar: editPlant20Controller.selectedPlant20Cultivar.value,
        whiteflyCountChoicePlant20: editPlant20Controller.whiteflyCountChoicePlant20.value,
        tnawl1Plant20Controller: editPlant20Controller.tnawl1Plant20Controller.text,
        tnawl2Plant20Controller: editPlant20Controller.tnawl2Plant20Controller.text,
        tnawl3Plant20Controller: editPlant20Controller.tnawl3Plant20Controller.text,
        tnawl4Plant20Controller: editPlant20Controller.tnawl4Plant20Controller.text,
        tnawl5Plant20Controller: editPlant20Controller.tnawl5Plant20Controller.text,
        selectedCmdSymptomSeverityPlant20: editPlant20Controller.selectedCmdSymptomSeverityPlant20.value,
        selectedCmdInfectionSourcePlant20: editPlant20Controller.selectedCmdInfectionSourcePlant20.value,
        selectedCmdLeafSymptomLocationPlant20: editPlant20Controller.selectedCmdLeafSymptomLocationPlant20.value,
        cmdSystemicityNISControllerPlant20: editPlant20Controller.cmdSystemicityNISControllerPlant20.text,
        cmdSystemicityTNSControllerPlant20: editPlant20Controller.cmdSystemicityTNSControllerPlant20.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant20Checked: editPlant20Controller.mosaicCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant20Checked: editPlant20Controller.leafDiscortionCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant20Checked: editPlant20Controller.veinClearingCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant20Checked: editPlant20Controller.chloroticBlotchCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant20Checked: editPlant20Controller.filiformsCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant20Checked: editPlant20Controller.diebackCMDSymptomsPlant20Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant20Controller: editPlant20Controller.cmdAdditionalNotesPlant20Controller.text,
        selectedCBSDLeafSymptomSeverityPlant20: editPlant20Controller.selectedCBSDLeafSymptomSeverityPlant20.value,
        selectCBSDLeafSymptomLocationPlant20: editPlant20Controller.selectCBSDLeafSymptomLocationPlant20.value,
        selectedCBSDStemSymptomSeverityPlant20: editPlant20Controller.selectedCBSDStemSymptomSeverityPlant20.value,
        selectedCBSDRootSymptomSeverityPlant20: editPlant20Controller.selectedCBSDRootSymptomSeverityPlant20.value,
        cbsdAdditionalNotesPlant20Controller: editPlant20Controller.cbsdAdditionalNotesPlant20Controller.text,
        sbnPlant20Controller: editPlant20Controller.sbnPlant20Controller.text,
        msiPlant20Controller: editPlant20Controller.msiPlant20Controller.text,

        // Plant21
        selectedPlant21Cultivar: editPlant21Controller.selectedPlant21Cultivar.value,
        whiteflyCountChoicePlant21: editPlant21Controller.whiteflyCountChoicePlant21.value,
        tnawl1Plant21Controller: editPlant21Controller.tnawl1Plant21Controller.text,
        tnawl2Plant21Controller: editPlant21Controller.tnawl2Plant21Controller.text,
        tnawl3Plant21Controller: editPlant21Controller.tnawl3Plant21Controller.text,
        tnawl4Plant21Controller: editPlant21Controller.tnawl4Plant21Controller.text,
        tnawl5Plant21Controller: editPlant21Controller.tnawl5Plant21Controller.text,
        selectedCmdSymptomSeverityPlant21: editPlant21Controller.selectedCmdSymptomSeverityPlant21.value,
        selectedCmdInfectionSourcePlant21: editPlant21Controller.selectedCmdInfectionSourcePlant21.value,
        selectedCmdLeafSymptomLocationPlant21: editPlant21Controller.selectedCmdLeafSymptomLocationPlant21.value,
        cmdSystemicityNISControllerPlant21: editPlant21Controller.cmdSystemicityNISControllerPlant21.text,
        cmdSystemicityTNSControllerPlant21: editPlant21Controller.cmdSystemicityTNSControllerPlant21.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant21Checked: editPlant21Controller.mosaicCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant21Checked: editPlant21Controller.leafDiscortionCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant21Checked: editPlant21Controller.veinClearingCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant21Checked: editPlant21Controller.chloroticBlotchCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant21Checked: editPlant21Controller.filiformsCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant21Checked: editPlant21Controller.diebackCMDSymptomsPlant21Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant21Controller: editPlant21Controller.cmdAdditionalNotesPlant21Controller.text,
        selectedCBSDLeafSymptomSeverityPlant21: editPlant21Controller.selectedCBSDLeafSymptomSeverityPlant21.value,
        selectCBSDLeafSymptomLocationPlant21: editPlant21Controller.selectCBSDLeafSymptomLocationPlant21.value,
        selectedCBSDStemSymptomSeverityPlant21: editPlant21Controller.selectedCBSDStemSymptomSeverityPlant21.value,
        selectedCBSDRootSymptomSeverityPlant21: editPlant21Controller.selectedCBSDRootSymptomSeverityPlant21.value,
        cbsdAdditionalNotesPlant21Controller: editPlant21Controller.cbsdAdditionalNotesPlant21Controller.text,
        sbnPlant21Controller: editPlant21Controller.sbnPlant21Controller.text,
        msiPlant21Controller: editPlant21Controller.msiPlant21Controller.text,

        // Plant22
        selectedPlant22Cultivar: editPlant22Controller.selectedPlant22Cultivar.value,
        whiteflyCountChoicePlant22: editPlant22Controller.whiteflyCountChoicePlant22.value,
        tnawl1Plant22Controller: editPlant22Controller.tnawl1Plant22Controller.text,
        tnawl2Plant22Controller: editPlant22Controller.tnawl2Plant22Controller.text,
        tnawl3Plant22Controller: editPlant22Controller.tnawl3Plant22Controller.text,
        tnawl4Plant22Controller: editPlant22Controller.tnawl4Plant22Controller.text,
        tnawl5Plant22Controller: editPlant22Controller.tnawl5Plant22Controller.text,
        selectedCmdSymptomSeverityPlant22: editPlant22Controller.selectedCmdSymptomSeverityPlant22.value,
        selectedCmdInfectionSourcePlant22: editPlant22Controller.selectedCmdInfectionSourcePlant22.value,
        selectedCmdLeafSymptomLocationPlant22: editPlant22Controller.selectedCmdLeafSymptomLocationPlant22.value,
        cmdSystemicityNISControllerPlant22: editPlant22Controller.cmdSystemicityNISControllerPlant22.text,
        cmdSystemicityTNSControllerPlant22: editPlant22Controller.cmdSystemicityTNSControllerPlant22.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant22Checked: editPlant22Controller.mosaicCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant22Checked: editPlant22Controller.leafDiscortionCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant22Checked: editPlant22Controller.veinClearingCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant22Checked: editPlant22Controller.chloroticBlotchCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant22Checked: editPlant22Controller.filiformsCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant22Checked: editPlant22Controller.diebackCMDSymptomsPlant22Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant22Controller: editPlant22Controller.cmdAdditionalNotesPlant22Controller.text,
        selectedCBSDLeafSymptomSeverityPlant22: editPlant22Controller.selectedCBSDLeafSymptomSeverityPlant22.value,
        selectCBSDLeafSymptomLocationPlant22: editPlant22Controller.selectCBSDLeafSymptomLocationPlant22.value,
        selectedCBSDStemSymptomSeverityPlant22: editPlant22Controller.selectedCBSDStemSymptomSeverityPlant22.value,
        selectedCBSDRootSymptomSeverityPlant22: editPlant22Controller.selectedCBSDRootSymptomSeverityPlant22.value,
        cbsdAdditionalNotesPlant22Controller: editPlant22Controller.cbsdAdditionalNotesPlant22Controller.text,
        sbnPlant22Controller: editPlant22Controller.sbnPlant22Controller.text,
        msiPlant22Controller: editPlant22Controller.msiPlant22Controller.text,

        // Plant23
        selectedPlant23Cultivar: editPlant23Controller.selectedPlant23Cultivar.value,
        whiteflyCountChoicePlant23: editPlant23Controller.whiteflyCountChoicePlant23.value,
        tnawl1Plant23Controller: editPlant23Controller.tnawl1Plant23Controller.text,
        tnawl2Plant23Controller: editPlant23Controller.tnawl2Plant23Controller.text,
        tnawl3Plant23Controller: editPlant23Controller.tnawl3Plant23Controller.text,
        tnawl4Plant23Controller: editPlant23Controller.tnawl4Plant23Controller.text,
        tnawl5Plant23Controller: editPlant23Controller.tnawl5Plant23Controller.text,
        selectedCmdSymptomSeverityPlant23: editPlant23Controller.selectedCmdSymptomSeverityPlant23.value,
        selectedCmdInfectionSourcePlant23: editPlant23Controller.selectedCmdInfectionSourcePlant23.value,
        selectedCmdLeafSymptomLocationPlant23: editPlant23Controller.selectedCmdLeafSymptomLocationPlant23.value,
        cmdSystemicityNISControllerPlant23: editPlant23Controller.cmdSystemicityNISControllerPlant23.text,
        cmdSystemicityTNSControllerPlant23: editPlant23Controller.cmdSystemicityTNSControllerPlant23.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant23Checked: editPlant23Controller.mosaicCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant23Checked: editPlant23Controller.leafDiscortionCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant23Checked: editPlant23Controller.veinClearingCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant23Checked: editPlant23Controller.chloroticBlotchCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant23Checked: editPlant23Controller.filiformsCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant23Checked: editPlant23Controller.diebackCMDSymptomsPlant23Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant23Controller: editPlant23Controller.cmdAdditionalNotesPlant23Controller.text,
        selectedCBSDLeafSymptomSeverityPlant23: editPlant23Controller.selectedCBSDLeafSymptomSeverityPlant23.value,
        selectCBSDLeafSymptomLocationPlant23: editPlant23Controller.selectCBSDLeafSymptomLocationPlant23.value,
        selectedCBSDStemSymptomSeverityPlant23: editPlant23Controller.selectedCBSDStemSymptomSeverityPlant23.value,
        selectedCBSDRootSymptomSeverityPlant23: editPlant23Controller.selectedCBSDRootSymptomSeverityPlant23.value,
        cbsdAdditionalNotesPlant23Controller: editPlant23Controller.cbsdAdditionalNotesPlant23Controller.text,
        sbnPlant23Controller: editPlant23Controller.sbnPlant23Controller.text,
        msiPlant23Controller: editPlant23Controller.msiPlant23Controller.text,

        // Plant24
        selectedPlant24Cultivar: editPlant24Controller.selectedPlant24Cultivar.value,
        whiteflyCountChoicePlant24: editPlant24Controller.whiteflyCountChoicePlant24.value,
        tnawl1Plant24Controller: editPlant24Controller.tnawl1Plant24Controller.text,
        tnawl2Plant24Controller: editPlant24Controller.tnawl2Plant24Controller.text,
        tnawl3Plant24Controller: editPlant24Controller.tnawl3Plant24Controller.text,
        tnawl4Plant24Controller: editPlant24Controller.tnawl4Plant24Controller.text,
        tnawl5Plant24Controller: editPlant24Controller.tnawl5Plant24Controller.text,
        selectedCmdSymptomSeverityPlant24: editPlant24Controller.selectedCmdSymptomSeverityPlant24.value,
        selectedCmdInfectionSourcePlant24: editPlant24Controller.selectedCmdInfectionSourcePlant24.value,
        selectedCmdLeafSymptomLocationPlant24: editPlant24Controller.selectedCmdLeafSymptomLocationPlant24.value,
        cmdSystemicityNISControllerPlant24: editPlant24Controller.cmdSystemicityNISControllerPlant24.text,
        cmdSystemicityTNSControllerPlant24: editPlant24Controller.cmdSystemicityTNSControllerPlant24.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant24Checked: editPlant24Controller.mosaicCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant24Checked: editPlant24Controller.leafDiscortionCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant24Checked: editPlant24Controller.veinClearingCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant24Checked: editPlant24Controller.chloroticBlotchCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant24Checked: editPlant24Controller.filiformsCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant24Checked: editPlant24Controller.diebackCMDSymptomsPlant24Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant24Controller: editPlant24Controller.cmdAdditionalNotesPlant24Controller.text,
        selectedCBSDLeafSymptomSeverityPlant24: editPlant24Controller.selectedCBSDLeafSymptomSeverityPlant24.value,
        selectCBSDLeafSymptomLocationPlant24: editPlant24Controller.selectCBSDLeafSymptomLocationPlant24.value,
        selectedCBSDStemSymptomSeverityPlant24: editPlant24Controller.selectedCBSDStemSymptomSeverityPlant24.value,
        selectedCBSDRootSymptomSeverityPlant24: editPlant24Controller.selectedCBSDRootSymptomSeverityPlant24.value,
        cbsdAdditionalNotesPlant24Controller: editPlant24Controller.cbsdAdditionalNotesPlant24Controller.text,
        sbnPlant24Controller: editPlant24Controller.sbnPlant24Controller.text,
        msiPlant24Controller: editPlant24Controller.msiPlant24Controller.text,

        // Plant25
        selectedPlant25Cultivar: editPlant25Controller.selectedPlant25Cultivar.value,
        whiteflyCountChoicePlant25: editPlant25Controller.whiteflyCountChoicePlant25.value,
        tnawl1Plant25Controller: editPlant25Controller.tnawl1Plant25Controller.text,
        tnawl2Plant25Controller: editPlant25Controller.tnawl2Plant25Controller.text,
        tnawl3Plant25Controller: editPlant25Controller.tnawl3Plant25Controller.text,
        tnawl4Plant25Controller: editPlant25Controller.tnawl4Plant25Controller.text,
        tnawl5Plant25Controller: editPlant25Controller.tnawl5Plant25Controller.text,
        selectedCmdSymptomSeverityPlant25: editPlant25Controller.selectedCmdSymptomSeverityPlant25.value,
        selectedCmdInfectionSourcePlant25: editPlant25Controller.selectedCmdInfectionSourcePlant25.value,
        selectedCmdLeafSymptomLocationPlant25: editPlant25Controller.selectedCmdLeafSymptomLocationPlant25.value,
        cmdSystemicityNISControllerPlant25: editPlant25Controller.cmdSystemicityNISControllerPlant25.text,
        cmdSystemicityTNSControllerPlant25: editPlant25Controller.cmdSystemicityTNSControllerPlant25.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant25Checked: editPlant25Controller.mosaicCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant25Checked: editPlant25Controller.leafDiscortionCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant25Checked: editPlant25Controller.veinClearingCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant25Checked: editPlant25Controller.chloroticBlotchCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant25Checked: editPlant25Controller.filiformsCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant25Checked: editPlant25Controller.diebackCMDSymptomsPlant25Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant25Controller: editPlant25Controller.cmdAdditionalNotesPlant25Controller.text,
        selectedCBSDLeafSymptomSeverityPlant25: editPlant25Controller.selectedCBSDLeafSymptomSeverityPlant25.value,
        selectCBSDLeafSymptomLocationPlant25: editPlant25Controller.selectCBSDLeafSymptomLocationPlant25.value,
        selectedCBSDStemSymptomSeverityPlant25: editPlant25Controller.selectedCBSDStemSymptomSeverityPlant25.value,
        selectedCBSDRootSymptomSeverityPlant25: editPlant25Controller.selectedCBSDRootSymptomSeverityPlant25.value,
        cbsdAdditionalNotesPlant25Controller: editPlant25Controller.cbsdAdditionalNotesPlant25Controller.text,
        sbnPlant25Controller: editPlant25Controller.sbnPlant25Controller.text,
        msiPlant25Controller: editPlant25Controller.msiPlant25Controller.text,

        // Plant26
        selectedPlant26Cultivar: editPlant26Controller.selectedPlant26Cultivar.value,
        whiteflyCountChoicePlant26: editPlant26Controller.whiteflyCountChoicePlant26.value,
        tnawl1Plant26Controller: editPlant26Controller.tnawl1Plant26Controller.text,
        tnawl2Plant26Controller: editPlant26Controller.tnawl2Plant26Controller.text,
        tnawl3Plant26Controller: editPlant26Controller.tnawl3Plant26Controller.text,
        tnawl4Plant26Controller: editPlant26Controller.tnawl4Plant26Controller.text,
        tnawl5Plant26Controller: editPlant26Controller.tnawl5Plant26Controller.text,
        selectedCmdSymptomSeverityPlant26: editPlant26Controller.selectedCmdSymptomSeverityPlant26.value,
        selectedCmdInfectionSourcePlant26: editPlant26Controller.selectedCmdInfectionSourcePlant26.value,
        selectedCmdLeafSymptomLocationPlant26: editPlant26Controller.selectedCmdLeafSymptomLocationPlant26.value,
        cmdSystemicityNISControllerPlant26: editPlant26Controller.cmdSystemicityNISControllerPlant26.text,
        cmdSystemicityTNSControllerPlant26: editPlant26Controller.cmdSystemicityTNSControllerPlant26.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant26Checked: editPlant26Controller.mosaicCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant26Checked: editPlant26Controller.leafDiscortionCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant26Checked: editPlant26Controller.veinClearingCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant26Checked: editPlant26Controller.chloroticBlotchCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant26Checked: editPlant26Controller.filiformsCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant26Checked: editPlant26Controller.diebackCMDSymptomsPlant26Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant26Controller: editPlant26Controller.cmdAdditionalNotesPlant26Controller.text,
        selectedCBSDLeafSymptomSeverityPlant26: editPlant26Controller.selectedCBSDLeafSymptomSeverityPlant26.value,
        selectCBSDLeafSymptomLocationPlant26: editPlant26Controller.selectCBSDLeafSymptomLocationPlant26.value,
        selectedCBSDStemSymptomSeverityPlant26: editPlant26Controller.selectedCBSDStemSymptomSeverityPlant26.value,
        selectedCBSDRootSymptomSeverityPlant26: editPlant26Controller.selectedCBSDRootSymptomSeverityPlant26.value,
        cbsdAdditionalNotesPlant26Controller: editPlant26Controller.cbsdAdditionalNotesPlant26Controller.text,
        sbnPlant26Controller: editPlant26Controller.sbnPlant26Controller.text,
        msiPlant26Controller: editPlant26Controller.msiPlant26Controller.text,

        // Plant27
        selectedPlant27Cultivar: editPlant27Controller.selectedPlant27Cultivar.value,
        whiteflyCountChoicePlant27: editPlant27Controller.whiteflyCountChoicePlant27.value,
        tnawl1Plant27Controller: editPlant27Controller.tnawl1Plant27Controller.text,
        tnawl2Plant27Controller: editPlant27Controller.tnawl2Plant27Controller.text,
        tnawl3Plant27Controller: editPlant27Controller.tnawl3Plant27Controller.text,
        tnawl4Plant27Controller: editPlant27Controller.tnawl4Plant27Controller.text,
        tnawl5Plant27Controller: editPlant27Controller.tnawl5Plant27Controller.text,
        selectedCmdSymptomSeverityPlant27: editPlant27Controller.selectedCmdSymptomSeverityPlant27.value,
        selectedCmdInfectionSourcePlant27: editPlant27Controller.selectedCmdInfectionSourcePlant27.value,
        selectedCmdLeafSymptomLocationPlant27: editPlant27Controller.selectedCmdLeafSymptomLocationPlant27.value,
        cmdSystemicityNISControllerPlant27: editPlant27Controller.cmdSystemicityNISControllerPlant27.text,
        cmdSystemicityTNSControllerPlant27: editPlant27Controller.cmdSystemicityTNSControllerPlant27.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant27Checked: editPlant27Controller.mosaicCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant27Checked: editPlant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant27Checked: editPlant27Controller.veinClearingCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant27Checked: editPlant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant27Checked: editPlant27Controller.filiformsCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant27Checked: editPlant27Controller.diebackCMDSymptomsPlant27Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant27Controller: editPlant27Controller.cmdAdditionalNotesPlant27Controller.text,
        selectedCBSDLeafSymptomSeverityPlant27: editPlant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value,
        selectCBSDLeafSymptomLocationPlant27: editPlant27Controller.selectCBSDLeafSymptomLocationPlant27.value,
        selectedCBSDStemSymptomSeverityPlant27: editPlant27Controller.selectedCBSDStemSymptomSeverityPlant27.value,
        selectedCBSDRootSymptomSeverityPlant27: editPlant27Controller.selectedCBSDRootSymptomSeverityPlant27.value,
        cbsdAdditionalNotesPlant27Controller: editPlant27Controller.cbsdAdditionalNotesPlant27Controller.text,
        sbnPlant27Controller: editPlant27Controller.sbnPlant27Controller.text,
        msiPlant27Controller: editPlant27Controller.msiPlant27Controller.text,

        // Plant28
        selectedPlant28Cultivar: editPlant28Controller.selectedPlant28Cultivar.value,
        whiteflyCountChoicePlant28: editPlant28Controller.whiteflyCountChoicePlant28.value,
        tnawl1Plant28Controller: editPlant28Controller.tnawl1Plant28Controller.text,
        tnawl2Plant28Controller: editPlant28Controller.tnawl2Plant28Controller.text,
        tnawl3Plant28Controller: editPlant28Controller.tnawl3Plant28Controller.text,
        tnawl4Plant28Controller: editPlant28Controller.tnawl4Plant28Controller.text,
        tnawl5Plant28Controller: editPlant28Controller.tnawl5Plant28Controller.text,
        selectedCmdSymptomSeverityPlant28: editPlant28Controller.selectedCmdSymptomSeverityPlant28.value,
        selectedCmdInfectionSourcePlant28: editPlant28Controller.selectedCmdInfectionSourcePlant28.value,
        selectedCmdLeafSymptomLocationPlant28: editPlant28Controller.selectedCmdLeafSymptomLocationPlant28.value,
        cmdSystemicityNISControllerPlant28: editPlant28Controller.cmdSystemicityNISControllerPlant28.text,
        cmdSystemicityTNSControllerPlant28: editPlant28Controller.cmdSystemicityTNSControllerPlant28.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant28Checked: editPlant28Controller.mosaicCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant28Checked: editPlant28Controller.leafDiscortionCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant28Checked: editPlant28Controller.veinClearingCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant28Checked: editPlant28Controller.chloroticBlotchCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant28Checked: editPlant28Controller.filiformsCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant28Checked: editPlant28Controller.diebackCMDSymptomsPlant28Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant28Controller: editPlant28Controller.cmdAdditionalNotesPlant28Controller.text,
        selectedCBSDLeafSymptomSeverityPlant28: editPlant28Controller.selectedCBSDLeafSymptomSeverityPlant28.value,
        selectCBSDLeafSymptomLocationPlant28: editPlant28Controller.selectCBSDLeafSymptomLocationPlant28.value,
        selectedCBSDStemSymptomSeverityPlant28: editPlant28Controller.selectedCBSDStemSymptomSeverityPlant28.value,
        selectedCBSDRootSymptomSeverityPlant28: editPlant28Controller.selectedCBSDRootSymptomSeverityPlant28.value,
        cbsdAdditionalNotesPlant28Controller: editPlant28Controller.cbsdAdditionalNotesPlant28Controller.text,
        sbnPlant28Controller: editPlant28Controller.sbnPlant28Controller.text,
        msiPlant28Controller: editPlant28Controller.msiPlant28Controller.text,

        // Plant29
        selectedPlant29Cultivar: editPlant29Controller.selectedPlant29Cultivar.value,
        whiteflyCountChoicePlant29: editPlant29Controller.whiteflyCountChoicePlant29.value,
        tnawl1Plant29Controller: editPlant29Controller.tnawl1Plant29Controller.text,
        tnawl2Plant29Controller: editPlant29Controller.tnawl2Plant29Controller.text,
        tnawl3Plant29Controller: editPlant29Controller.tnawl3Plant29Controller.text,
        tnawl4Plant29Controller: editPlant29Controller.tnawl4Plant29Controller.text,
        tnawl5Plant29Controller: editPlant29Controller.tnawl5Plant29Controller.text,
        selectedCmdSymptomSeverityPlant29: editPlant29Controller.selectedCmdSymptomSeverityPlant29.value,
        selectedCmdInfectionSourcePlant29: editPlant29Controller.selectedCmdInfectionSourcePlant29.value,
        selectedCmdLeafSymptomLocationPlant29: editPlant29Controller.selectedCmdLeafSymptomLocationPlant29.value,
        cmdSystemicityNISControllerPlant29: editPlant29Controller.cmdSystemicityNISControllerPlant29.text,
        cmdSystemicityTNSControllerPlant29: editPlant29Controller.cmdSystemicityTNSControllerPlant29.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant29Checked: editPlant29Controller.mosaicCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant29Checked: editPlant29Controller.leafDiscortionCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant29Checked: editPlant29Controller.veinClearingCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant29Checked: editPlant29Controller.chloroticBlotchCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant29Checked: editPlant29Controller.filiformsCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant29Checked: editPlant29Controller.diebackCMDSymptomsPlant29Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant29Controller: editPlant29Controller.cmdAdditionalNotesPlant29Controller.text,
        selectedCBSDLeafSymptomSeverityPlant29: editPlant29Controller.selectedCBSDLeafSymptomSeverityPlant29.value,
        selectCBSDLeafSymptomLocationPlant29: editPlant29Controller.selectCBSDLeafSymptomLocationPlant29.value,
        selectedCBSDStemSymptomSeverityPlant29: editPlant29Controller.selectedCBSDStemSymptomSeverityPlant29.value,
        selectedCBSDRootSymptomSeverityPlant29: editPlant29Controller.selectedCBSDRootSymptomSeverityPlant29.value,
        cbsdAdditionalNotesPlant29Controller: editPlant29Controller.cbsdAdditionalNotesPlant29Controller.text,
        sbnPlant29Controller: editPlant29Controller.sbnPlant29Controller.text,
        msiPlant29Controller: editPlant29Controller.msiPlant29Controller.text,

        // Plant30
        selectedPlant30Cultivar: editPlant30Controller.selectedPlant30Cultivar.value,
        whiteflyCountChoicePlant30: editPlant30Controller.whiteflyCountChoicePlant30.value,
        tnawl1Plant30Controller: editPlant30Controller.tnawl1Plant30Controller.text,
        tnawl2Plant30Controller: editPlant30Controller.tnawl2Plant30Controller.text,
        tnawl3Plant30Controller: editPlant30Controller.tnawl3Plant30Controller.text,
        tnawl4Plant30Controller: editPlant30Controller.tnawl4Plant30Controller.text,
        tnawl5Plant30Controller: editPlant30Controller.tnawl5Plant30Controller.text,
        selectedCmdSymptomSeverityPlant30: editPlant30Controller.selectedCmdSymptomSeverityPlant30.value,
        selectedCmdInfectionSourcePlant30: editPlant30Controller.selectedCmdInfectionSourcePlant30.value,
        selectedCmdLeafSymptomLocationPlant30: editPlant30Controller.selectedCmdLeafSymptomLocationPlant30.value,
        cmdSystemicityNISControllerPlant30: editPlant30Controller.cmdSystemicityNISControllerPlant30.text,
        cmdSystemicityTNSControllerPlant30: editPlant30Controller.cmdSystemicityTNSControllerPlant30.text,

        // Conversion des booléens en int
        mosaicCMDSymptomsPlant30Checked: editPlant30Controller.mosaicCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        leafDiscortionCMDSymptomsPlant30Checked: editPlant30Controller.leafDiscortionCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        veinClearingCMDSymptomsPlant30Checked: editPlant30Controller.veinClearingCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        chloroticBlotchCMDSymptomsPlant30Checked: editPlant30Controller.chloroticBlotchCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        filiformsCMDSymptomsPlant30Checked: editPlant30Controller.filiformsCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        diebackCMDSymptomsPlant30Checked: editPlant30Controller.diebackCMDSymptomsPlant30Checked.value ? 'true' : 'false',
        cmdAdditionalNotesPlant30Controller: editPlant30Controller.cmdAdditionalNotesPlant30Controller.text,
        selectedCBSDLeafSymptomSeverityPlant30: editPlant30Controller.selectedCBSDLeafSymptomSeverityPlant30.value,
        selectCBSDLeafSymptomLocationPlant30: editPlant30Controller.selectCBSDLeafSymptomLocationPlant30.value,
        selectedCBSDStemSymptomSeverityPlant30: editPlant30Controller.selectedCBSDStemSymptomSeverityPlant30.value,
        selectedCBSDRootSymptomSeverityPlant30: editPlant30Controller.selectedCBSDRootSymptomSeverityPlant30.value,
        cbsdAdditionalNotesPlant30Controller: editPlant30Controller.cbsdAdditionalNotesPlant30Controller.text,
        sbnPlant30Controller: editPlant30Controller.sbnPlant30Controller.text,
        msiPlant30Controller: editPlant30Controller.msiPlant30Controller.text);
    print('****************************************');
    print('pendant l\'édition de l\'objet');
    print('****************************************');
    // Ajouter à la base de données via le SurveyController
    updateSurvey(newSurvey).then((_) {
      Get.snackbar(
        'Modification',
        'Modification soumis avec succès !',
        snackPosition:
            SnackPosition.BOTTOM, // Optionnel : Afficher la notification en bas
        backgroundColor: Colors.yellow.withOpacity(0.8),
        colorText: Colors.white,
      );

      // Réinitialiser les champs après soumission
      clearAllFields();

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
    // Clear tous les champs liés à editGeneralInformationController
    editGeneralInformationController.lfssController.clear();
    editGeneralInformationController.lfsfController.clear();
    editGeneralInformationController.fnController.clear();
    editGeneralInformationController.scController.clear();
    editGeneralInformationController.spaGPSAutoController.value = '';
    editGeneralInformationController.latGPSAutoController.value = '';
    editGeneralInformationController.longGPSAutoController.value = '';
    editGeneralInformationController.spaGPSAutoController.value = '';
    editGeneralInformationController.dlaController.clear();
    editGeneralInformationController.dloController.clear();
    editGeneralInformationController.falGPSController.clear();
    editGeneralInformationController.dtslfsController.clear();
    editGeneralInformationController.ncfpslfsController.clear();
    editGeneralInformationController.cropAgeController.clear();
    editGeneralInformationController.dCulController.clear();
    editGeneralInformationController.sdCulController.clear();
    editGeneralInformationController.thdCulController.clear();
    editGeneralInformationController.novController.clear();
    editGeneralInformationController.afsController.clear();
    editGeneralInformationController.ninterfieldController.clear();
// Clear les champs sélectionnés (réinitialisation des valeurs sélectionnées)
    editGeneralInformationController.selectedOptionNorthSouth.value = null;
    editGeneralInformationController.selectedOptionEastWest.value = null;
    editGeneralInformationController.selectedFieldAreaUnit.value = '';
    editGeneralInformationController.selectedFieldPlantingType.value = '';

//Plant1
// Clear tous les champs liés à editPlant1Controller
    editPlant1Controller.tnawl1Plant1Controller.clear();
    editPlant1Controller.tnawl2Plant1Controller.clear();
    editPlant1Controller.tnawl3Plant1Controller.clear();
    editPlant1Controller.tnawl4Plant1Controller.clear();
    editPlant1Controller.tnawl5Plant1Controller.clear();
    editPlant1Controller.cmdSystemicityNISControllerPlant1.clear();
    editPlant1Controller.cmdSystemicityTNSControllerPlant1.clear();
    editPlant1Controller.cmdAdditionalNotesPlant1Controller.clear();
    editPlant1Controller.cbsdAdditionalNotesPlant1Controller.clear();
    editPlant1Controller.sbnPlant1Controller.clear();
    editPlant1Controller.msiPlant1Controller.clear();
    editPlant1Controller.selectedPlant1Cultivar.value = '';
    editPlant1Controller.whiteflyCountChoicePlant1.value = '';
    editPlant1Controller.selectedCmdSymptomSeverityPlant1.value = 0;
    editPlant1Controller.selectedCmdInfectionSourcePlant1.value = '';
    editPlant1Controller.selectedCmdLeafSymptomLocationPlant1.value = '';
    editPlant1Controller.selectedCBSDLeafSymptomSeverityPlant1.value = 0;
    editPlant1Controller.selectCBSDLeafSymptomLocationPlant1.value = '';
    editPlant1Controller.selectedCBSDStemSymptomSeverityPlant1.value = 0;
    editPlant1Controller.selectedCBSDRootSymptomSeverityPlant1.value = 0;
// Clear les booléens ou listes de choix
    editPlant1Controller.mosaicCMDSymptomsPlant1Checked.value = false;
    editPlant1Controller.leafDiscortionCMDSymptomsPlant1Checked.value = false;
    editPlant1Controller.veinClearingCMDSymptomsPlant1Checked.value = false;
    editPlant1Controller.chloroticBlotchCMDSymptomsPlant1Checked.value = false;
    editPlant1Controller.filiformsCMDSymptomsPlant1Checked.value = false;
    editPlant1Controller.diebackCMDSymptomsPlant1Checked.value = false;

    //Plant2
// Clear tous les champs liés à editPlant2Controller
    editPlant2Controller.tnawl2Plant2Controller.clear();
    editPlant2Controller.tnawl2Plant2Controller.clear();
    editPlant2Controller.tnawl3Plant2Controller.clear();
    editPlant2Controller.tnawl4Plant2Controller.clear();
    editPlant2Controller.tnawl5Plant2Controller.clear();
    editPlant2Controller.cmdSystemicityNISControllerPlant2.clear();
    editPlant2Controller.cmdSystemicityTNSControllerPlant2.clear();
    editPlant2Controller.cmdAdditionalNotesPlant2Controller.clear();
    editPlant2Controller.cbsdAdditionalNotesPlant2Controller.clear();
    editPlant2Controller.sbnPlant2Controller.clear();
    editPlant2Controller.msiPlant2Controller.clear();
    editPlant2Controller.selectedPlant2Cultivar.value = '';
    editPlant2Controller.whiteflyCountChoicePlant2.value = '';
    editPlant2Controller.selectedCmdSymptomSeverityPlant2.value = 0;
    editPlant2Controller.selectedCmdInfectionSourcePlant2.value = '';
    editPlant2Controller.selectedCmdLeafSymptomLocationPlant2.value = '';
    editPlant2Controller.selectedCBSDLeafSymptomSeverityPlant2.value = 0;
    editPlant2Controller.selectCBSDLeafSymptomLocationPlant2.value = '';
    editPlant2Controller.selectedCBSDStemSymptomSeverityPlant2.value = 0;
    editPlant2Controller.selectedCBSDRootSymptomSeverityPlant2.value = 0;

// Clear les booléens ou listes de choix
    editPlant2Controller.mosaicCMDSymptomsPlant2Checked.value = false;
    editPlant2Controller.leafDiscortionCMDSymptomsPlant2Checked.value = false;
    editPlant2Controller.veinClearingCMDSymptomsPlant2Checked.value = false;
    editPlant2Controller.chloroticBlotchCMDSymptomsPlant2Checked.value = false;
    editPlant2Controller.filiformsCMDSymptomsPlant2Checked.value = false;
    editPlant2Controller.diebackCMDSymptomsPlant2Checked.value = false;

    //Plant3
// Clear tous les champs liés à editPlant3Controller
    editPlant3Controller.tnawl3Plant3Controller.clear();
    editPlant3Controller.tnawl2Plant3Controller.clear();
    editPlant3Controller.tnawl3Plant3Controller.clear();
    editPlant3Controller.tnawl4Plant3Controller.clear();
    editPlant3Controller.tnawl5Plant3Controller.clear();
    editPlant3Controller.cmdSystemicityNISControllerPlant3.clear();
    editPlant3Controller.cmdSystemicityTNSControllerPlant3.clear();
    editPlant3Controller.cmdAdditionalNotesPlant3Controller.clear();
    editPlant3Controller.cbsdAdditionalNotesPlant3Controller.clear();
    editPlant3Controller.sbnPlant3Controller.clear();
    editPlant3Controller.msiPlant3Controller.clear();
    editPlant3Controller.selectedPlant3Cultivar.value = '';
    editPlant3Controller.whiteflyCountChoicePlant3.value = '';
    editPlant3Controller.selectedCmdSymptomSeverityPlant3.value = 0;
    editPlant3Controller.selectedCmdInfectionSourcePlant3.value = '';
    editPlant3Controller.selectedCmdLeafSymptomLocationPlant3.value = '';
    editPlant3Controller.selectedCBSDLeafSymptomSeverityPlant3.value = 0;
    editPlant3Controller.selectCBSDLeafSymptomLocationPlant3.value = '';
    editPlant3Controller.selectedCBSDStemSymptomSeverityPlant3.value = 0;
    editPlant3Controller.selectedCBSDRootSymptomSeverityPlant3.value = 0;
// Clear les booléens ou listes de choix
    editPlant3Controller.mosaicCMDSymptomsPlant3Checked.value = false;
    editPlant3Controller.leafDiscortionCMDSymptomsPlant3Checked.value = false;
    editPlant3Controller.veinClearingCMDSymptomsPlant3Checked.value = false;
    editPlant3Controller.chloroticBlotchCMDSymptomsPlant3Checked.value = false;
    editPlant3Controller.filiformsCMDSymptomsPlant3Checked.value = false;
    editPlant3Controller.diebackCMDSymptomsPlant3Checked.value = false;

    //Plant4
// Clear tous les champs liés à editPlant4Controller
    editPlant4Controller.tnawl4Plant4Controller.clear();
    editPlant4Controller.tnawl2Plant4Controller.clear();
    editPlant4Controller.tnawl3Plant4Controller.clear();
    editPlant4Controller.tnawl4Plant4Controller.clear();
    editPlant4Controller.tnawl5Plant4Controller.clear();
    editPlant4Controller.cmdSystemicityNISControllerPlant4.clear();
    editPlant4Controller.cmdSystemicityTNSControllerPlant4.clear();
    editPlant4Controller.cmdAdditionalNotesPlant4Controller.clear();
    editPlant4Controller.cbsdAdditionalNotesPlant4Controller.clear();
    editPlant4Controller.sbnPlant4Controller.clear();
    editPlant4Controller.msiPlant4Controller.clear();
    editPlant4Controller.selectedPlant4Cultivar.value = '';
    editPlant4Controller.whiteflyCountChoicePlant4.value = '';
    editPlant4Controller.selectedCmdSymptomSeverityPlant4.value = 0;
    editPlant4Controller.selectedCmdInfectionSourcePlant4.value = '';
    editPlant4Controller.selectedCmdLeafSymptomLocationPlant4.value = '';
    editPlant4Controller.selectedCBSDLeafSymptomSeverityPlant4.value = 0;
    editPlant4Controller.selectCBSDLeafSymptomLocationPlant4.value = '';
    editPlant4Controller.selectedCBSDStemSymptomSeverityPlant4.value = 0;
    editPlant4Controller.selectedCBSDRootSymptomSeverityPlant4.value = 0;
// Clear les booléens ou listes de choix
    editPlant4Controller.mosaicCMDSymptomsPlant4Checked.value = false;
    editPlant4Controller.leafDiscortionCMDSymptomsPlant4Checked.value = false;
    editPlant4Controller.veinClearingCMDSymptomsPlant4Checked.value = false;
    editPlant4Controller.chloroticBlotchCMDSymptomsPlant4Checked.value = false;
    editPlant4Controller.filiformsCMDSymptomsPlant4Checked.value = false;
    editPlant4Controller.diebackCMDSymptomsPlant4Checked.value = false;

    //Plant5
// Clear tous les champs liés à editPlant5Controller
    editPlant5Controller.tnawl5Plant5Controller.clear();
    editPlant5Controller.tnawl2Plant5Controller.clear();
    editPlant5Controller.tnawl3Plant5Controller.clear();
    editPlant5Controller.tnawl4Plant5Controller.clear();
    editPlant5Controller.tnawl5Plant5Controller.clear();
    editPlant5Controller.cmdSystemicityNISControllerPlant5.clear();
    editPlant5Controller.cmdSystemicityTNSControllerPlant5.clear();
    editPlant5Controller.cmdAdditionalNotesPlant5Controller.clear();
    editPlant5Controller.cbsdAdditionalNotesPlant5Controller.clear();
    editPlant5Controller.sbnPlant5Controller.clear();
    editPlant5Controller.msiPlant5Controller.clear();
    editPlant5Controller.selectedPlant5Cultivar.value = '';
    editPlant5Controller.whiteflyCountChoicePlant5.value = '';
    editPlant5Controller.selectedCmdSymptomSeverityPlant5.value = 0;
    editPlant5Controller.selectedCmdInfectionSourcePlant5.value = '';
    editPlant5Controller.selectedCmdLeafSymptomLocationPlant5.value = '';
    editPlant5Controller.selectedCBSDLeafSymptomSeverityPlant5.value = 0;
    editPlant5Controller.selectCBSDLeafSymptomLocationPlant5.value = '';
    editPlant5Controller.selectedCBSDStemSymptomSeverityPlant5.value = 0;
    editPlant5Controller.selectedCBSDRootSymptomSeverityPlant5.value = 0;
// Clear les booléens ou listes de choix
    editPlant5Controller.mosaicCMDSymptomsPlant5Checked.value = false;
    editPlant5Controller.leafDiscortionCMDSymptomsPlant5Checked.value = false;
    editPlant5Controller.veinClearingCMDSymptomsPlant5Checked.value = false;
    editPlant5Controller.chloroticBlotchCMDSymptomsPlant5Checked.value = false;
    editPlant5Controller.filiformsCMDSymptomsPlant5Checked.value = false;
    editPlant5Controller.diebackCMDSymptomsPlant5Checked.value = false;

    //Plant6
// Clear tous les champs liés à editPlant6Controller
    editPlant6Controller.tnawl1Plant6Controller.clear();
    editPlant6Controller.tnawl2Plant6Controller.clear();
    editPlant6Controller.tnawl3Plant6Controller.clear();
    editPlant6Controller.tnawl4Plant6Controller.clear();
    editPlant6Controller.tnawl5Plant6Controller.clear();
    editPlant6Controller.cmdSystemicityNISControllerPlant6.clear();
    editPlant6Controller.cmdSystemicityTNSControllerPlant6.clear();
    editPlant6Controller.cmdAdditionalNotesPlant6Controller.clear();
    editPlant6Controller.cbsdAdditionalNotesPlant6Controller.clear();
    editPlant6Controller.sbnPlant6Controller.clear();
    editPlant6Controller.msiPlant6Controller.clear();
    editPlant6Controller.selectedPlant6Cultivar.value = '';
    editPlant6Controller.whiteflyCountChoicePlant6.value = '';
    editPlant6Controller.selectedCmdSymptomSeverityPlant6.value = 0;
    editPlant6Controller.selectedCmdInfectionSourcePlant6.value = '';
    editPlant6Controller.selectedCmdLeafSymptomLocationPlant6.value = '';
    editPlant6Controller.selectedCBSDLeafSymptomSeverityPlant6.value = 0;
    editPlant6Controller.selectCBSDLeafSymptomLocationPlant6.value = '';
    editPlant6Controller.selectedCBSDStemSymptomSeverityPlant6.value = 0;
    editPlant6Controller.selectedCBSDRootSymptomSeverityPlant6.value = 0;
// Clear les booléens ou listes de choix
    editPlant6Controller.mosaicCMDSymptomsPlant6Checked.value = false;
    editPlant6Controller.leafDiscortionCMDSymptomsPlant6Checked.value = false;
    editPlant6Controller.veinClearingCMDSymptomsPlant6Checked.value = false;
    editPlant6Controller.chloroticBlotchCMDSymptomsPlant6Checked.value = false;
    editPlant6Controller.filiformsCMDSymptomsPlant6Checked.value = false;
    editPlant6Controller.diebackCMDSymptomsPlant6Checked.value = false;

    //Plant7
// Clear tous les champs liés à editPlant7Controller
    editPlant7Controller.tnawl1Plant7Controller.clear();
    editPlant7Controller.tnawl2Plant7Controller.clear();
    editPlant7Controller.tnawl3Plant7Controller.clear();
    editPlant7Controller.tnawl4Plant7Controller.clear();
    editPlant7Controller.tnawl5Plant7Controller.clear();
    editPlant7Controller.cmdSystemicityNISControllerPlant7.clear();
    editPlant7Controller.cmdSystemicityTNSControllerPlant7.clear();
    editPlant7Controller.cmdAdditionalNotesPlant7Controller.clear();
    editPlant7Controller.cbsdAdditionalNotesPlant7Controller.clear();
    editPlant7Controller.sbnPlant7Controller.clear();
    editPlant7Controller.msiPlant7Controller.clear();
    editPlant7Controller.selectedPlant7Cultivar.value = '';
    editPlant7Controller.whiteflyCountChoicePlant7.value = '';
    editPlant7Controller.selectedCmdSymptomSeverityPlant7.value = 0;
    editPlant7Controller.selectedCmdInfectionSourcePlant7.value = '';
    editPlant7Controller.selectedCmdLeafSymptomLocationPlant7.value = '';
    editPlant7Controller.selectedCBSDLeafSymptomSeverityPlant7.value = 0;
    editPlant7Controller.selectCBSDLeafSymptomLocationPlant7.value = '';
    editPlant7Controller.selectedCBSDStemSymptomSeverityPlant7.value = 0;
    editPlant7Controller.selectedCBSDRootSymptomSeverityPlant7.value = 0;
// Clear les booléens ou listes de choix
    editPlant7Controller.mosaicCMDSymptomsPlant7Checked.value = false;
    editPlant7Controller.leafDiscortionCMDSymptomsPlant7Checked.value = false;
    editPlant7Controller.veinClearingCMDSymptomsPlant7Checked.value = false;
    editPlant7Controller.chloroticBlotchCMDSymptomsPlant7Checked.value = false;
    editPlant7Controller.filiformsCMDSymptomsPlant7Checked.value = false;
    editPlant7Controller.diebackCMDSymptomsPlant7Checked.value = false;

    //Plant8
// Clear tous les champs liés à editPlant8Controller
    editPlant8Controller.tnawl1Plant8Controller.clear();
    editPlant8Controller.tnawl2Plant8Controller.clear();
    editPlant8Controller.tnawl3Plant8Controller.clear();
    editPlant8Controller.tnawl4Plant8Controller.clear();
    editPlant8Controller.tnawl5Plant8Controller.clear();
    editPlant8Controller.cmdSystemicityNISControllerPlant8.clear();
    editPlant8Controller.cmdSystemicityTNSControllerPlant8.clear();
    editPlant8Controller.cmdAdditionalNotesPlant8Controller.clear();
    editPlant8Controller.cbsdAdditionalNotesPlant8Controller.clear();
    editPlant8Controller.sbnPlant8Controller.clear();
    editPlant8Controller.msiPlant8Controller.clear();
    editPlant8Controller.selectedPlant8Cultivar.value = '';
    editPlant8Controller.whiteflyCountChoicePlant8.value = '';
    editPlant8Controller.selectedCmdSymptomSeverityPlant8.value = 0;
    editPlant8Controller.selectedCmdInfectionSourcePlant8.value = '';
    editPlant8Controller.selectedCmdLeafSymptomLocationPlant8.value = '';
    editPlant8Controller.selectedCBSDLeafSymptomSeverityPlant8.value = 0;
    editPlant8Controller.selectCBSDLeafSymptomLocationPlant8.value = '';
    editPlant8Controller.selectedCBSDStemSymptomSeverityPlant8.value = 0;
    editPlant8Controller.selectedCBSDRootSymptomSeverityPlant8.value = 0;

// Clear les booléens ou listes de choix
    editPlant8Controller.mosaicCMDSymptomsPlant8Checked.value = false;
    editPlant8Controller.leafDiscortionCMDSymptomsPlant8Checked.value = false;
    editPlant8Controller.veinClearingCMDSymptomsPlant8Checked.value = false;
    editPlant8Controller.chloroticBlotchCMDSymptomsPlant8Checked.value = false;
    editPlant8Controller.filiformsCMDSymptomsPlant8Checked.value = false;
    editPlant8Controller.diebackCMDSymptomsPlant8Checked.value = false;

    //Plant9
// Clear tous les champs liés à editPlant9Controller
    editPlant9Controller.tnawl1Plant9Controller.clear();
    editPlant9Controller.tnawl2Plant9Controller.clear();
    editPlant9Controller.tnawl3Plant9Controller.clear();
    editPlant9Controller.tnawl4Plant9Controller.clear();
    editPlant9Controller.tnawl5Plant9Controller.clear();
    editPlant9Controller.cmdSystemicityNISControllerPlant9.clear();
    editPlant9Controller.cmdSystemicityTNSControllerPlant9.clear();
    editPlant9Controller.cmdAdditionalNotesPlant9Controller.clear();
    editPlant9Controller.cbsdAdditionalNotesPlant9Controller.clear();
    editPlant9Controller.sbnPlant9Controller.clear();
    editPlant9Controller.msiPlant9Controller.clear();
    editPlant9Controller.selectedPlant9Cultivar.value = '';
    editPlant9Controller.whiteflyCountChoicePlant9.value = '';
    editPlant9Controller.selectedCmdSymptomSeverityPlant9.value = 0;
    editPlant9Controller.selectedCmdInfectionSourcePlant9.value = '';
    editPlant9Controller.selectedCmdLeafSymptomLocationPlant9.value = '';
    editPlant9Controller.selectedCBSDLeafSymptomSeverityPlant9.value = 0;
    editPlant9Controller.selectCBSDLeafSymptomLocationPlant9.value = '';
    editPlant9Controller.selectedCBSDStemSymptomSeverityPlant9.value = 0;
    editPlant9Controller.selectedCBSDRootSymptomSeverityPlant9.value = 0;
// Clear les booléens ou listes de choix
    editPlant9Controller.mosaicCMDSymptomsPlant9Checked.value = false;
    editPlant9Controller.leafDiscortionCMDSymptomsPlant9Checked.value = false;
    editPlant9Controller.veinClearingCMDSymptomsPlant9Checked.value = false;
    editPlant9Controller.chloroticBlotchCMDSymptomsPlant9Checked.value = false;
    editPlant9Controller.filiformsCMDSymptomsPlant9Checked.value = false;
    editPlant9Controller.diebackCMDSymptomsPlant9Checked.value = false;

    //Plant10
// Clear tous les champs liés à editPlant10Controller
    editPlant10Controller.tnawl1Plant10Controller.clear();
    editPlant10Controller.tnawl2Plant10Controller.clear();
    editPlant10Controller.tnawl3Plant10Controller.clear();
    editPlant10Controller.tnawl4Plant10Controller.clear();
    editPlant10Controller.tnawl5Plant10Controller.clear();
    editPlant10Controller.cmdSystemicityNISControllerPlant10.clear();
    editPlant10Controller.cmdSystemicityTNSControllerPlant10.clear();
    editPlant10Controller.cmdAdditionalNotesPlant10Controller.clear();
    editPlant10Controller.cbsdAdditionalNotesPlant10Controller.clear();
    editPlant10Controller.sbnPlant10Controller.clear();
    editPlant10Controller.msiPlant10Controller.clear();
    editPlant10Controller.selectedPlant10Cultivar.value = '';
    editPlant10Controller.whiteflyCountChoicePlant10.value = '';
    editPlant10Controller.selectedCmdSymptomSeverityPlant10.value = 0;
    editPlant10Controller.selectedCmdInfectionSourcePlant10.value = '';
    editPlant10Controller.selectedCmdLeafSymptomLocationPlant10.value = '';
    editPlant10Controller.selectedCBSDLeafSymptomSeverityPlant10.value = 0;
    editPlant10Controller.selectCBSDLeafSymptomLocationPlant10.value = '';
    editPlant10Controller.selectedCBSDStemSymptomSeverityPlant10.value = 0;
    editPlant10Controller.selectedCBSDRootSymptomSeverityPlant10.value = 0;
// Clear les booléens ou listes de choix
    editPlant10Controller.mosaicCMDSymptomsPlant10Checked.value = false;
    editPlant10Controller.leafDiscortionCMDSymptomsPlant10Checked.value = false;
    editPlant10Controller.veinClearingCMDSymptomsPlant10Checked.value = false;
    editPlant10Controller.chloroticBlotchCMDSymptomsPlant10Checked.value =
        false;
    editPlant10Controller.filiformsCMDSymptomsPlant10Checked.value = false;
    editPlant10Controller.diebackCMDSymptomsPlant10Checked.value = false;

    //Plant11
// Clear tous les champs liés à editPlant11Controller
    editPlant11Controller.tnawl1Plant11Controller.clear();
    editPlant11Controller.tnawl2Plant11Controller.clear();
    editPlant11Controller.tnawl3Plant11Controller.clear();
    editPlant11Controller.tnawl4Plant11Controller.clear();
    editPlant11Controller.tnawl5Plant11Controller.clear();
    editPlant11Controller.cmdSystemicityNISControllerPlant11.clear();
    editPlant11Controller.cmdSystemicityTNSControllerPlant11.clear();
    editPlant11Controller.cmdAdditionalNotesPlant11Controller.clear();
    editPlant11Controller.cbsdAdditionalNotesPlant11Controller.clear();
    editPlant11Controller.sbnPlant11Controller.clear();
    editPlant11Controller.msiPlant11Controller.clear();
    editPlant11Controller.selectedPlant11Cultivar.value = '';
    editPlant11Controller.whiteflyCountChoicePlant11.value = '';
    editPlant11Controller.selectedCmdSymptomSeverityPlant11.value = 0;
    editPlant11Controller.selectedCmdInfectionSourcePlant11.value = '';
    editPlant11Controller.selectedCmdLeafSymptomLocationPlant11.value = '';
    editPlant11Controller.selectedCBSDLeafSymptomSeverityPlant11.value = 0;
    editPlant11Controller.selectCBSDLeafSymptomLocationPlant11.value = '';
    editPlant11Controller.selectedCBSDStemSymptomSeverityPlant11.value = 0;
    editPlant11Controller.selectedCBSDRootSymptomSeverityPlant11.value = 0;
// Clear les booléens ou listes de choix
    editPlant11Controller.mosaicCMDSymptomsPlant11Checked.value = false;
    editPlant11Controller.leafDiscortionCMDSymptomsPlant11Checked.value = false;
    editPlant11Controller.veinClearingCMDSymptomsPlant11Checked.value = false;
    editPlant11Controller.chloroticBlotchCMDSymptomsPlant11Checked.value =
        false;
    editPlant11Controller.filiformsCMDSymptomsPlant11Checked.value = false;
    editPlant11Controller.diebackCMDSymptomsPlant11Checked.value = false;

    //Plant12
// Clear tous les champs liés à editPlant12Controller
    editPlant12Controller.tnawl1Plant12Controller.clear();
    editPlant12Controller.tnawl2Plant12Controller.clear();
    editPlant12Controller.tnawl3Plant12Controller.clear();
    editPlant12Controller.tnawl4Plant12Controller.clear();
    editPlant12Controller.tnawl5Plant12Controller.clear();
    editPlant12Controller.cmdSystemicityNISControllerPlant12.clear();
    editPlant12Controller.cmdSystemicityTNSControllerPlant12.clear();
    editPlant12Controller.cmdAdditionalNotesPlant12Controller.clear();
    editPlant12Controller.cbsdAdditionalNotesPlant12Controller.clear();
    editPlant12Controller.sbnPlant12Controller.clear();
    editPlant12Controller.msiPlant12Controller.clear();
    editPlant12Controller.selectedPlant12Cultivar.value = '';
    editPlant12Controller.whiteflyCountChoicePlant12.value = '';
    editPlant12Controller.selectedCmdSymptomSeverityPlant12.value = 0;
    editPlant12Controller.selectedCmdInfectionSourcePlant12.value = '';
    editPlant12Controller.selectedCmdLeafSymptomLocationPlant12.value = '';
    editPlant12Controller.selectedCBSDLeafSymptomSeverityPlant12.value = 0;
    editPlant12Controller.selectCBSDLeafSymptomLocationPlant12.value = '';
    editPlant12Controller.selectedCBSDStemSymptomSeverityPlant12.value = 0;
    editPlant12Controller.selectedCBSDRootSymptomSeverityPlant12.value = 0;
// Clear les booléens ou listes de choix
    editPlant12Controller.mosaicCMDSymptomsPlant12Checked.value = false;
    editPlant12Controller.leafDiscortionCMDSymptomsPlant12Checked.value = false;
    editPlant12Controller.veinClearingCMDSymptomsPlant12Checked.value = false;
    editPlant12Controller.chloroticBlotchCMDSymptomsPlant12Checked.value =
        false;
    editPlant12Controller.filiformsCMDSymptomsPlant12Checked.value = false;
    editPlant12Controller.diebackCMDSymptomsPlant12Checked.value = false;

    //Plant13
// Clear tous les champs liés à editPlant13Controller
    editPlant13Controller.tnawl1Plant13Controller.clear();
    editPlant13Controller.tnawl2Plant13Controller.clear();
    editPlant13Controller.tnawl3Plant13Controller.clear();
    editPlant13Controller.tnawl4Plant13Controller.clear();
    editPlant13Controller.tnawl5Plant13Controller.clear();
    editPlant13Controller.cmdSystemicityNISControllerPlant13.clear();
    editPlant13Controller.cmdSystemicityTNSControllerPlant13.clear();
    editPlant13Controller.cmdAdditionalNotesPlant13Controller.clear();
    editPlant13Controller.cbsdAdditionalNotesPlant13Controller.clear();
    editPlant13Controller.sbnPlant13Controller.clear();
    editPlant13Controller.msiPlant13Controller.clear();
    editPlant13Controller.selectedPlant13Cultivar.value = '';
    editPlant13Controller.whiteflyCountChoicePlant13.value = '';
    editPlant13Controller.selectedCmdSymptomSeverityPlant13.value = 0;
    editPlant13Controller.selectedCmdInfectionSourcePlant13.value = '';
    editPlant13Controller.selectedCmdLeafSymptomLocationPlant13.value = '';
    editPlant13Controller.selectedCBSDLeafSymptomSeverityPlant13.value = 0;
    editPlant13Controller.selectCBSDLeafSymptomLocationPlant13.value = '';
    editPlant13Controller.selectedCBSDStemSymptomSeverityPlant13.value = 0;
    editPlant13Controller.selectedCBSDRootSymptomSeverityPlant13.value = 0;
// Clear les booléens ou listes de choix
    editPlant13Controller.mosaicCMDSymptomsPlant13Checked.value = false;
    editPlant13Controller.leafDiscortionCMDSymptomsPlant13Checked.value = false;
    editPlant13Controller.veinClearingCMDSymptomsPlant13Checked.value = false;
    editPlant13Controller.chloroticBlotchCMDSymptomsPlant13Checked.value =
        false;
    editPlant13Controller.filiformsCMDSymptomsPlant13Checked.value = false;
    editPlant13Controller.diebackCMDSymptomsPlant13Checked.value = false;

    //Plant14
// Clear tous les champs liés à editPlant14Controller
    editPlant14Controller.tnawl1Plant14Controller.clear();
    editPlant14Controller.tnawl2Plant14Controller.clear();
    editPlant14Controller.tnawl3Plant14Controller.clear();
    editPlant14Controller.tnawl4Plant14Controller.clear();
    editPlant14Controller.tnawl5Plant14Controller.clear();
    editPlant14Controller.cmdSystemicityNISControllerPlant14.clear();
    editPlant14Controller.cmdSystemicityTNSControllerPlant14.clear();
    editPlant14Controller.cmdAdditionalNotesPlant14Controller.clear();
    editPlant14Controller.cbsdAdditionalNotesPlant14Controller.clear();
    editPlant14Controller.sbnPlant14Controller.clear();
    editPlant14Controller.msiPlant14Controller.clear();
    editPlant14Controller.selectedPlant14Cultivar.value = '';
    editPlant14Controller.whiteflyCountChoicePlant14.value = '';
    editPlant14Controller.selectedCmdSymptomSeverityPlant14.value = 0;
    editPlant14Controller.selectedCmdInfectionSourcePlant14.value = '';
    editPlant14Controller.selectedCmdLeafSymptomLocationPlant14.value = '';
    editPlant14Controller.selectedCBSDLeafSymptomSeverityPlant14.value = 0;
    editPlant14Controller.selectCBSDLeafSymptomLocationPlant14.value = '';
    editPlant14Controller.selectedCBSDStemSymptomSeverityPlant14.value = 0;
    editPlant14Controller.selectedCBSDRootSymptomSeverityPlant14.value = 0;

// Clear les booléens ou listes de choix
    editPlant14Controller.mosaicCMDSymptomsPlant14Checked.value = false;
    editPlant14Controller.leafDiscortionCMDSymptomsPlant14Checked.value = false;
    editPlant14Controller.veinClearingCMDSymptomsPlant14Checked.value = false;
    editPlant14Controller.chloroticBlotchCMDSymptomsPlant14Checked.value =
        false;
    editPlant14Controller.filiformsCMDSymptomsPlant14Checked.value = false;
    editPlant14Controller.diebackCMDSymptomsPlant14Checked.value = false;

    //Plant15
// Clear tous les champs liés à editPlant15Controller
    editPlant15Controller.tnawl1Plant15Controller.clear();
    editPlant15Controller.tnawl2Plant15Controller.clear();
    editPlant15Controller.tnawl3Plant15Controller.clear();
    editPlant15Controller.tnawl4Plant15Controller.clear();
    editPlant15Controller.tnawl5Plant15Controller.clear();
    editPlant15Controller.cmdSystemicityNISControllerPlant15.clear();
    editPlant15Controller.cmdSystemicityTNSControllerPlant15.clear();
    editPlant15Controller.cmdAdditionalNotesPlant15Controller.clear();
    editPlant15Controller.cbsdAdditionalNotesPlant15Controller.clear();
    editPlant15Controller.sbnPlant15Controller.clear();
    editPlant15Controller.msiPlant15Controller.clear();
    editPlant15Controller.selectedPlant15Cultivar.value = '';
    editPlant15Controller.whiteflyCountChoicePlant15.value = '';
    editPlant15Controller.selectedCmdSymptomSeverityPlant15.value = 0;
    editPlant15Controller.selectedCmdInfectionSourcePlant15.value = '';
    editPlant15Controller.selectedCmdLeafSymptomLocationPlant15.value = '';
    editPlant15Controller.selectedCBSDLeafSymptomSeverityPlant15.value = 0;
    editPlant15Controller.selectCBSDLeafSymptomLocationPlant15.value = '';
    editPlant15Controller.selectedCBSDStemSymptomSeverityPlant15.value = 0;
    editPlant15Controller.selectedCBSDRootSymptomSeverityPlant15.value = 0;
// Clear les booléens ou listes de choix
    editPlant15Controller.mosaicCMDSymptomsPlant15Checked.value = false;
    editPlant15Controller.leafDiscortionCMDSymptomsPlant15Checked.value = false;
    editPlant15Controller.veinClearingCMDSymptomsPlant15Checked.value = false;
    editPlant15Controller.chloroticBlotchCMDSymptomsPlant15Checked.value =
        false;
    editPlant15Controller.filiformsCMDSymptomsPlant15Checked.value = false;
    editPlant15Controller.diebackCMDSymptomsPlant15Checked.value = false;

    //Plant16
// Clear tous les champs liés à editPlant16Controller
    editPlant16Controller.tnawl1Plant16Controller.clear();
    editPlant16Controller.tnawl2Plant16Controller.clear();
    editPlant16Controller.tnawl3Plant16Controller.clear();
    editPlant16Controller.tnawl4Plant16Controller.clear();
    editPlant16Controller.tnawl5Plant16Controller.clear();
    editPlant16Controller.cmdSystemicityNISControllerPlant16.clear();
    editPlant16Controller.cmdSystemicityTNSControllerPlant16.clear();
    editPlant16Controller.cmdAdditionalNotesPlant16Controller.clear();
    editPlant16Controller.cbsdAdditionalNotesPlant16Controller.clear();
    editPlant16Controller.sbnPlant16Controller.clear();
    editPlant16Controller.msiPlant16Controller.clear();
    editPlant16Controller.selectedPlant16Cultivar.value = '';
    editPlant16Controller.whiteflyCountChoicePlant16.value = '';
    editPlant16Controller.selectedCmdSymptomSeverityPlant16.value = 0;
    editPlant16Controller.selectedCmdInfectionSourcePlant16.value = '';
    editPlant16Controller.selectedCmdLeafSymptomLocationPlant16.value = '';
    editPlant16Controller.selectedCBSDLeafSymptomSeverityPlant16.value = 0;
    editPlant16Controller.selectCBSDLeafSymptomLocationPlant16.value = '';
    editPlant16Controller.selectedCBSDStemSymptomSeverityPlant16.value = 0;
    editPlant16Controller.selectedCBSDRootSymptomSeverityPlant16.value = 0;
// Clear les booléens ou listes de choix
    editPlant16Controller.mosaicCMDSymptomsPlant16Checked.value = false;
    editPlant16Controller.leafDiscortionCMDSymptomsPlant16Checked.value = false;
    editPlant16Controller.veinClearingCMDSymptomsPlant16Checked.value = false;
    editPlant16Controller.chloroticBlotchCMDSymptomsPlant16Checked.value =
        false;
    editPlant16Controller.filiformsCMDSymptomsPlant16Checked.value = false;
    editPlant16Controller.diebackCMDSymptomsPlant16Checked.value = false;

    //Plant17
// Clear tous les champs liés à editPlant17Controller
    editPlant17Controller.tnawl1Plant17Controller.clear();
    editPlant17Controller.tnawl2Plant17Controller.clear();
    editPlant17Controller.tnawl3Plant17Controller.clear();
    editPlant17Controller.tnawl4Plant17Controller.clear();
    editPlant17Controller.tnawl5Plant17Controller.clear();
    editPlant17Controller.cmdSystemicityNISControllerPlant17.clear();
    editPlant17Controller.cmdSystemicityTNSControllerPlant17.clear();
    editPlant17Controller.cmdAdditionalNotesPlant17Controller.clear();
    editPlant17Controller.cbsdAdditionalNotesPlant17Controller.clear();
    editPlant17Controller.sbnPlant17Controller.clear();
    editPlant17Controller.msiPlant17Controller.clear();
    editPlant17Controller.selectedPlant17Cultivar.value = '';
    editPlant17Controller.whiteflyCountChoicePlant17.value = '';
    editPlant17Controller.selectedCmdSymptomSeverityPlant17.value = 0;
    editPlant17Controller.selectedCmdInfectionSourcePlant17.value = '';
    editPlant17Controller.selectedCmdLeafSymptomLocationPlant17.value = '';
    editPlant17Controller.selectedCBSDLeafSymptomSeverityPlant17.value = 0;
    editPlant17Controller.selectCBSDLeafSymptomLocationPlant17.value = '';
    editPlant17Controller.selectedCBSDStemSymptomSeverityPlant17.value = 0;
    editPlant17Controller.selectedCBSDRootSymptomSeverityPlant17.value = 0;
// Clear les booléens ou listes de choix
    editPlant17Controller.mosaicCMDSymptomsPlant17Checked.value = false;
    editPlant17Controller.leafDiscortionCMDSymptomsPlant17Checked.value = false;
    editPlant17Controller.veinClearingCMDSymptomsPlant17Checked.value = false;
    editPlant17Controller.chloroticBlotchCMDSymptomsPlant17Checked.value =
        false;
    editPlant17Controller.filiformsCMDSymptomsPlant17Checked.value = false;
    editPlant17Controller.diebackCMDSymptomsPlant17Checked.value = false;

    //Plant18
// Clear tous les champs liés à editPlant18Controller
    editPlant18Controller.tnawl1Plant18Controller.clear();
    editPlant18Controller.tnawl2Plant18Controller.clear();
    editPlant18Controller.tnawl3Plant18Controller.clear();
    editPlant18Controller.tnawl4Plant18Controller.clear();
    editPlant18Controller.tnawl5Plant18Controller.clear();
    editPlant18Controller.cmdSystemicityNISControllerPlant18.clear();
    editPlant18Controller.cmdSystemicityTNSControllerPlant18.clear();
    editPlant18Controller.cmdAdditionalNotesPlant18Controller.clear();
    editPlant18Controller.cbsdAdditionalNotesPlant18Controller.clear();
    editPlant18Controller.sbnPlant18Controller.clear();
    editPlant18Controller.msiPlant18Controller.clear();
    editPlant18Controller.selectedPlant18Cultivar.value = '';
    editPlant18Controller.whiteflyCountChoicePlant18.value = '';
    editPlant18Controller.selectedCmdSymptomSeverityPlant18.value = 0;
    editPlant18Controller.selectedCmdInfectionSourcePlant18.value = '';
    editPlant18Controller.selectedCmdLeafSymptomLocationPlant18.value = '';
    editPlant18Controller.selectedCBSDLeafSymptomSeverityPlant18.value = 0;
    editPlant18Controller.selectCBSDLeafSymptomLocationPlant18.value = '';
    editPlant18Controller.selectedCBSDStemSymptomSeverityPlant18.value = 0;
    editPlant18Controller.selectedCBSDRootSymptomSeverityPlant18.value = 0;

// Clear les booléens ou listes de choix
    editPlant18Controller.mosaicCMDSymptomsPlant18Checked.value = false;
    editPlant18Controller.leafDiscortionCMDSymptomsPlant18Checked.value = false;
    editPlant18Controller.veinClearingCMDSymptomsPlant18Checked.value = false;
    editPlant18Controller.chloroticBlotchCMDSymptomsPlant18Checked.value =
        false;
    editPlant18Controller.filiformsCMDSymptomsPlant18Checked.value = false;
    editPlant18Controller.diebackCMDSymptomsPlant18Checked.value = false;

    //Plant19
// Clear tous les champs liés à editPlant19Controller
    editPlant19Controller.tnawl1Plant19Controller.clear();
    editPlant19Controller.tnawl2Plant19Controller.clear();
    editPlant19Controller.tnawl3Plant19Controller.clear();
    editPlant19Controller.tnawl4Plant19Controller.clear();
    editPlant19Controller.tnawl5Plant19Controller.clear();
    editPlant19Controller.cmdSystemicityNISControllerPlant19.clear();
    editPlant19Controller.cmdSystemicityTNSControllerPlant19.clear();
    editPlant19Controller.cmdAdditionalNotesPlant19Controller.clear();
    editPlant19Controller.cbsdAdditionalNotesPlant19Controller.clear();
    editPlant19Controller.sbnPlant19Controller.clear();
    editPlant19Controller.msiPlant19Controller.clear();
    editPlant19Controller.selectedPlant19Cultivar.value = '';
    editPlant19Controller.whiteflyCountChoicePlant19.value = '';
    editPlant19Controller.selectedCmdSymptomSeverityPlant19.value = 0;
    editPlant19Controller.selectedCmdInfectionSourcePlant19.value = '';
    editPlant19Controller.selectedCmdLeafSymptomLocationPlant19.value = '';
    editPlant19Controller.selectedCBSDLeafSymptomSeverityPlant19.value = 0;
    editPlant19Controller.selectCBSDLeafSymptomLocationPlant19.value = '';
    editPlant19Controller.selectedCBSDStemSymptomSeverityPlant19.value = 0;
    editPlant19Controller.selectedCBSDRootSymptomSeverityPlant19.value = 0;
// Clear les booléens ou listes de choix
    editPlant19Controller.mosaicCMDSymptomsPlant19Checked.value = false;
    editPlant19Controller.leafDiscortionCMDSymptomsPlant19Checked.value = false;
    editPlant19Controller.veinClearingCMDSymptomsPlant19Checked.value = false;
    editPlant19Controller.chloroticBlotchCMDSymptomsPlant19Checked.value =
        false;
    editPlant19Controller.filiformsCMDSymptomsPlant19Checked.value = false;
    editPlant19Controller.diebackCMDSymptomsPlant19Checked.value = false;

    //Plant20
// Clear tous les champs liés à editPlant20Controller
    editPlant20Controller.tnawl1Plant20Controller.clear();
    editPlant20Controller.tnawl2Plant20Controller.clear();
    editPlant20Controller.tnawl3Plant20Controller.clear();
    editPlant20Controller.tnawl4Plant20Controller.clear();
    editPlant20Controller.tnawl5Plant20Controller.clear();
    editPlant20Controller.cmdSystemicityNISControllerPlant20.clear();
    editPlant20Controller.cmdSystemicityTNSControllerPlant20.clear();
    editPlant20Controller.cmdAdditionalNotesPlant20Controller.clear();
    editPlant20Controller.cbsdAdditionalNotesPlant20Controller.clear();
    editPlant20Controller.sbnPlant20Controller.clear();
    editPlant20Controller.msiPlant20Controller.clear();
    editPlant20Controller.selectedPlant20Cultivar.value = '';
    editPlant20Controller.whiteflyCountChoicePlant20.value = '';
    editPlant20Controller.selectedCmdSymptomSeverityPlant20.value = 0;
    editPlant20Controller.selectedCmdInfectionSourcePlant20.value = '';
    editPlant20Controller.selectedCmdLeafSymptomLocationPlant20.value = '';
    editPlant20Controller.selectedCBSDLeafSymptomSeverityPlant20.value = 0;
    editPlant20Controller.selectCBSDLeafSymptomLocationPlant20.value = '';
    editPlant20Controller.selectedCBSDStemSymptomSeverityPlant20.value = 0;
    editPlant20Controller.selectedCBSDRootSymptomSeverityPlant20.value = 0;
// Clear les booléens ou listes de choix
    editPlant20Controller.mosaicCMDSymptomsPlant20Checked.value = false;
    editPlant20Controller.leafDiscortionCMDSymptomsPlant20Checked.value = false;
    editPlant20Controller.veinClearingCMDSymptomsPlant20Checked.value = false;
    editPlant20Controller.chloroticBlotchCMDSymptomsPlant20Checked.value =
        false;
    editPlant20Controller.filiformsCMDSymptomsPlant20Checked.value = false;
    editPlant20Controller.diebackCMDSymptomsPlant20Checked.value = false;

    //Plant21
// Clear tous les champs liés à editPlant21Controller
    editPlant21Controller.tnawl1Plant21Controller.clear();
    editPlant21Controller.tnawl2Plant21Controller.clear();
    editPlant21Controller.tnawl3Plant21Controller.clear();
    editPlant21Controller.tnawl4Plant21Controller.clear();
    editPlant21Controller.tnawl5Plant21Controller.clear();
    editPlant21Controller.cmdSystemicityNISControllerPlant21.clear();
    editPlant21Controller.cmdSystemicityTNSControllerPlant21.clear();
    editPlant21Controller.cmdAdditionalNotesPlant21Controller.clear();
    editPlant21Controller.cbsdAdditionalNotesPlant21Controller.clear();
    editPlant21Controller.sbnPlant21Controller.clear();
    editPlant21Controller.msiPlant21Controller.clear();
    editPlant21Controller.selectedPlant21Cultivar.value = '';
    editPlant21Controller.whiteflyCountChoicePlant21.value = '';
    editPlant21Controller.selectedCmdSymptomSeverityPlant21.value = 0;
    editPlant21Controller.selectedCmdInfectionSourcePlant21.value = '';
    editPlant21Controller.selectedCmdLeafSymptomLocationPlant21.value = '';
    editPlant21Controller.selectedCBSDLeafSymptomSeverityPlant21.value = 0;
    editPlant21Controller.selectCBSDLeafSymptomLocationPlant21.value = '';
    editPlant21Controller.selectedCBSDStemSymptomSeverityPlant21.value = 0;
    editPlant21Controller.selectedCBSDRootSymptomSeverityPlant21.value = 0;
// Clear les booléens ou listes de choix
    editPlant21Controller.mosaicCMDSymptomsPlant21Checked.value = false;
    editPlant21Controller.leafDiscortionCMDSymptomsPlant21Checked.value = false;
    editPlant21Controller.veinClearingCMDSymptomsPlant21Checked.value = false;
    editPlant21Controller.chloroticBlotchCMDSymptomsPlant21Checked.value =
        false;
    editPlant21Controller.filiformsCMDSymptomsPlant21Checked.value = false;
    editPlant21Controller.diebackCMDSymptomsPlant21Checked.value = false;

    //Plant22
// Clear tous les champs liés à editPlant22Controller
    editPlant22Controller.tnawl1Plant22Controller.clear();
    editPlant22Controller.tnawl2Plant22Controller.clear();
    editPlant22Controller.tnawl3Plant22Controller.clear();
    editPlant22Controller.tnawl4Plant22Controller.clear();
    editPlant22Controller.tnawl5Plant22Controller.clear();
    editPlant22Controller.cmdSystemicityNISControllerPlant22.clear();
    editPlant22Controller.cmdSystemicityTNSControllerPlant22.clear();
    editPlant22Controller.cmdAdditionalNotesPlant22Controller.clear();
    editPlant22Controller.cbsdAdditionalNotesPlant22Controller.clear();
    editPlant22Controller.sbnPlant22Controller.clear();
    editPlant22Controller.msiPlant22Controller.clear();
    editPlant22Controller.selectedPlant22Cultivar.value = '';
    editPlant22Controller.whiteflyCountChoicePlant22.value = '';
    editPlant22Controller.selectedCmdSymptomSeverityPlant22.value = 0;
    editPlant22Controller.selectedCmdInfectionSourcePlant22.value = '';
    editPlant22Controller.selectedCmdLeafSymptomLocationPlant22.value = '';
    editPlant22Controller.selectedCBSDLeafSymptomSeverityPlant22.value = 0;
    editPlant22Controller.selectCBSDLeafSymptomLocationPlant22.value = '';
    editPlant22Controller.selectedCBSDStemSymptomSeverityPlant22.value = 0;
    editPlant22Controller.selectedCBSDRootSymptomSeverityPlant22.value = 0;
// Clear les booléens ou listes de choix
    editPlant22Controller.mosaicCMDSymptomsPlant22Checked.value = false;
    editPlant22Controller.leafDiscortionCMDSymptomsPlant22Checked.value = false;
    editPlant22Controller.veinClearingCMDSymptomsPlant22Checked.value = false;
    editPlant22Controller.chloroticBlotchCMDSymptomsPlant22Checked.value =
        false;
    editPlant22Controller.filiformsCMDSymptomsPlant22Checked.value = false;
    editPlant22Controller.diebackCMDSymptomsPlant22Checked.value = false;

    //Plant23
// Clear tous les champs liés à editPlant23Controller
    editPlant23Controller.tnawl1Plant23Controller.clear();
    editPlant23Controller.tnawl2Plant23Controller.clear();
    editPlant23Controller.tnawl3Plant23Controller.clear();
    editPlant23Controller.tnawl4Plant23Controller.clear();
    editPlant23Controller.tnawl5Plant23Controller.clear();
    editPlant23Controller.cmdSystemicityNISControllerPlant23.clear();
    editPlant23Controller.cmdSystemicityTNSControllerPlant23.clear();
    editPlant23Controller.cmdAdditionalNotesPlant23Controller.clear();
    editPlant23Controller.cbsdAdditionalNotesPlant23Controller.clear();
    editPlant23Controller.sbnPlant23Controller.clear();
    editPlant23Controller.msiPlant23Controller.clear();
    editPlant23Controller.selectedPlant23Cultivar.value = '';
    editPlant23Controller.whiteflyCountChoicePlant23.value = '';
    editPlant23Controller.selectedCmdSymptomSeverityPlant23.value = 0;
    editPlant23Controller.selectedCmdInfectionSourcePlant23.value = '';
    editPlant23Controller.selectedCmdLeafSymptomLocationPlant23.value = '';
    editPlant23Controller.selectedCBSDLeafSymptomSeverityPlant23.value = 0;
    editPlant23Controller.selectCBSDLeafSymptomLocationPlant23.value = '';
    editPlant23Controller.selectedCBSDStemSymptomSeverityPlant23.value = 0;
    editPlant23Controller.selectedCBSDRootSymptomSeverityPlant23.value = 0;
// Clear les booléens ou listes de choix
    editPlant23Controller.mosaicCMDSymptomsPlant23Checked.value = false;
    editPlant23Controller.leafDiscortionCMDSymptomsPlant23Checked.value = false;
    editPlant23Controller.veinClearingCMDSymptomsPlant23Checked.value = false;
    editPlant23Controller.chloroticBlotchCMDSymptomsPlant23Checked.value =
        false;
    editPlant23Controller.filiformsCMDSymptomsPlant23Checked.value = false;
    editPlant23Controller.diebackCMDSymptomsPlant23Checked.value = false;

    //Plant24
// Clear tous les champs liés à editPlant24Controller
    editPlant24Controller.tnawl1Plant24Controller.clear();
    editPlant24Controller.tnawl2Plant24Controller.clear();
    editPlant24Controller.tnawl3Plant24Controller.clear();
    editPlant24Controller.tnawl4Plant24Controller.clear();
    editPlant24Controller.tnawl5Plant24Controller.clear();
    editPlant24Controller.cmdSystemicityNISControllerPlant24.clear();
    editPlant24Controller.cmdSystemicityTNSControllerPlant24.clear();
    editPlant24Controller.cmdAdditionalNotesPlant24Controller.clear();
    editPlant24Controller.cbsdAdditionalNotesPlant24Controller.clear();
    editPlant24Controller.sbnPlant24Controller.clear();
    editPlant24Controller.msiPlant24Controller.clear();
    editPlant24Controller.selectedPlant24Cultivar.value = '';
    editPlant24Controller.whiteflyCountChoicePlant24.value = '';
    editPlant24Controller.selectedCmdSymptomSeverityPlant24.value = 0;
    editPlant24Controller.selectedCmdInfectionSourcePlant24.value = '';
    editPlant24Controller.selectedCmdLeafSymptomLocationPlant24.value = '';
    editPlant24Controller.selectedCBSDLeafSymptomSeverityPlant24.value = 0;
    editPlant24Controller.selectCBSDLeafSymptomLocationPlant24.value = '';
    editPlant24Controller.selectedCBSDStemSymptomSeverityPlant24.value = 0;
    editPlant24Controller.selectedCBSDRootSymptomSeverityPlant24.value = 0;
// Clear les booléens ou listes de choix
    editPlant24Controller.mosaicCMDSymptomsPlant24Checked.value = false;
    editPlant24Controller.leafDiscortionCMDSymptomsPlant24Checked.value = false;
    editPlant24Controller.veinClearingCMDSymptomsPlant24Checked.value = false;
    editPlant24Controller.chloroticBlotchCMDSymptomsPlant24Checked.value =
        false;
    editPlant24Controller.filiformsCMDSymptomsPlant24Checked.value = false;
    editPlant24Controller.diebackCMDSymptomsPlant24Checked.value = false;

    //Plant25
// Clear tous les champs liés à editPlant25Controller
    editPlant25Controller.tnawl1Plant25Controller.clear();
    editPlant25Controller.tnawl2Plant25Controller.clear();
    editPlant25Controller.tnawl3Plant25Controller.clear();
    editPlant25Controller.tnawl4Plant25Controller.clear();
    editPlant25Controller.tnawl5Plant25Controller.clear();
    editPlant25Controller.cmdSystemicityNISControllerPlant25.clear();
    editPlant25Controller.cmdSystemicityTNSControllerPlant25.clear();
    editPlant25Controller.cmdAdditionalNotesPlant25Controller.clear();
    editPlant25Controller.cbsdAdditionalNotesPlant25Controller.clear();
    editPlant25Controller.sbnPlant25Controller.clear();
    editPlant25Controller.msiPlant25Controller.clear();
    editPlant25Controller.selectedPlant25Cultivar.value = '';
    editPlant25Controller.whiteflyCountChoicePlant25.value = '';
    editPlant25Controller.selectedCmdSymptomSeverityPlant25.value = 0;
    editPlant25Controller.selectedCmdInfectionSourcePlant25.value = '';
    editPlant25Controller.selectedCmdLeafSymptomLocationPlant25.value = '';
    editPlant25Controller.selectedCBSDLeafSymptomSeverityPlant25.value = 0;
    editPlant25Controller.selectCBSDLeafSymptomLocationPlant25.value = '';
    editPlant25Controller.selectedCBSDStemSymptomSeverityPlant25.value = 0;
    editPlant25Controller.selectedCBSDRootSymptomSeverityPlant25.value = 0;

    //Plant26
// Clear tous les champs liés à editPlant26Controller
    editPlant26Controller.tnawl1Plant26Controller.clear();
    editPlant26Controller.tnawl2Plant26Controller.clear();
    editPlant26Controller.tnawl3Plant26Controller.clear();
    editPlant26Controller.tnawl4Plant26Controller.clear();
    editPlant26Controller.tnawl5Plant26Controller.clear();
    editPlant26Controller.cmdSystemicityNISControllerPlant26.clear();
    editPlant26Controller.cmdSystemicityTNSControllerPlant26.clear();
    editPlant26Controller.cmdAdditionalNotesPlant26Controller.clear();
    editPlant26Controller.cbsdAdditionalNotesPlant26Controller.clear();
    editPlant26Controller.sbnPlant26Controller.clear();
    editPlant26Controller.msiPlant26Controller.clear();
    editPlant26Controller.selectedPlant26Cultivar.value = '';
    editPlant26Controller.whiteflyCountChoicePlant26.value = '';
    editPlant26Controller.selectedCmdSymptomSeverityPlant26.value = 0;
    editPlant26Controller.selectedCmdInfectionSourcePlant26.value = '';
    editPlant26Controller.selectedCmdLeafSymptomLocationPlant26.value = '';
    editPlant26Controller.selectedCBSDLeafSymptomSeverityPlant26.value = 0;
    editPlant26Controller.selectCBSDLeafSymptomLocationPlant26.value = '';
    editPlant26Controller.selectedCBSDStemSymptomSeverityPlant26.value = 0;
    editPlant26Controller.selectedCBSDRootSymptomSeverityPlant26.value = 0;
// Clear les booléens ou listes de choix
    editPlant26Controller.mosaicCMDSymptomsPlant26Checked.value = false;
    editPlant26Controller.leafDiscortionCMDSymptomsPlant26Checked.value = false;
    editPlant26Controller.veinClearingCMDSymptomsPlant26Checked.value = false;
    editPlant26Controller.chloroticBlotchCMDSymptomsPlant26Checked.value =
        false;
    editPlant26Controller.filiformsCMDSymptomsPlant26Checked.value = false;
    editPlant26Controller.diebackCMDSymptomsPlant26Checked.value = false;

    //Plant27
// Clear tous les champs liés à editPlant27Controller
    editPlant27Controller.tnawl1Plant27Controller.clear();
    editPlant27Controller.tnawl2Plant27Controller.clear();
    editPlant27Controller.tnawl3Plant27Controller.clear();
    editPlant27Controller.tnawl4Plant27Controller.clear();
    editPlant27Controller.tnawl5Plant27Controller.clear();
    editPlant27Controller.cmdSystemicityNISControllerPlant27.clear();
    editPlant27Controller.cmdSystemicityTNSControllerPlant27.clear();
    editPlant27Controller.cmdAdditionalNotesPlant27Controller.clear();
    editPlant27Controller.cbsdAdditionalNotesPlant27Controller.clear();
    editPlant27Controller.sbnPlant27Controller.clear();
    editPlant27Controller.msiPlant27Controller.clear();
    editPlant27Controller.selectedPlant27Cultivar.value = '';
    editPlant27Controller.whiteflyCountChoicePlant27.value = '';
    editPlant27Controller.selectedCmdSymptomSeverityPlant27.value = 0;
    editPlant27Controller.selectedCmdInfectionSourcePlant27.value = '';
    editPlant27Controller.selectedCmdLeafSymptomLocationPlant27.value = '';
    editPlant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value = 0;
    editPlant27Controller.selectCBSDLeafSymptomLocationPlant27.value = '';
    editPlant27Controller.selectedCBSDStemSymptomSeverityPlant27.value = 0;
    editPlant27Controller.selectedCBSDRootSymptomSeverityPlant27.value = 0;
// Clear les booléens ou listes de choix
    editPlant27Controller.mosaicCMDSymptomsPlant27Checked.value = false;
    editPlant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value = false;
    editPlant27Controller.veinClearingCMDSymptomsPlant27Checked.value = false;
    editPlant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value =
        false;
    editPlant27Controller.filiformsCMDSymptomsPlant27Checked.value = false;
    editPlant27Controller.diebackCMDSymptomsPlant27Checked.value = false;

    //Plant27
// Clear tous les champs liés à editPlant27Controller
    editPlant27Controller.tnawl1Plant27Controller.clear();
    editPlant27Controller.tnawl2Plant27Controller.clear();
    editPlant27Controller.tnawl3Plant27Controller.clear();
    editPlant27Controller.tnawl4Plant27Controller.clear();
    editPlant27Controller.tnawl5Plant27Controller.clear();
    editPlant27Controller.cmdSystemicityNISControllerPlant27.clear();
    editPlant27Controller.cmdSystemicityTNSControllerPlant27.clear();
    editPlant27Controller.cmdAdditionalNotesPlant27Controller.clear();
    editPlant27Controller.cbsdAdditionalNotesPlant27Controller.clear();
    editPlant27Controller.sbnPlant27Controller.clear();
    editPlant27Controller.msiPlant27Controller.clear();
    editPlant27Controller.selectedPlant27Cultivar.value = '';
    editPlant27Controller.whiteflyCountChoicePlant27.value = '';
    editPlant27Controller.selectedCmdSymptomSeverityPlant27.value = 0;
    editPlant27Controller.selectedCmdInfectionSourcePlant27.value = '';
    editPlant27Controller.selectedCmdLeafSymptomLocationPlant27.value = '';
    editPlant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value = 0;
    editPlant27Controller.selectCBSDLeafSymptomLocationPlant27.value = '';
    editPlant27Controller.selectedCBSDStemSymptomSeverityPlant27.value = 0;
    editPlant27Controller.selectedCBSDRootSymptomSeverityPlant27.value = 0;
// Clear les booléens ou listes de choix
    editPlant27Controller.mosaicCMDSymptomsPlant27Checked.value = false;
    editPlant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value = false;
    editPlant27Controller.veinClearingCMDSymptomsPlant27Checked.value = false;
    editPlant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value =
        false;
    editPlant27Controller.filiformsCMDSymptomsPlant27Checked.value = false;
    editPlant27Controller.diebackCMDSymptomsPlant27Checked.value = false;

    //Plant28
// Clear tous les champs liés à editPlant28Controller
    editPlant28Controller.tnawl1Plant28Controller.clear();
    editPlant28Controller.tnawl2Plant28Controller.clear();
    editPlant28Controller.tnawl3Plant28Controller.clear();
    editPlant28Controller.tnawl4Plant28Controller.clear();
    editPlant28Controller.tnawl5Plant28Controller.clear();
    editPlant28Controller.cmdSystemicityNISControllerPlant28.clear();
    editPlant28Controller.cmdSystemicityTNSControllerPlant28.clear();
    editPlant28Controller.cmdAdditionalNotesPlant28Controller.clear();
    editPlant28Controller.cbsdAdditionalNotesPlant28Controller.clear();
    editPlant28Controller.sbnPlant28Controller.clear();
    editPlant28Controller.msiPlant28Controller.clear();
    editPlant28Controller.selectedPlant28Cultivar.value = '';
    editPlant28Controller.whiteflyCountChoicePlant28.value = '';
    editPlant28Controller.selectedCmdSymptomSeverityPlant28.value = 0;
    editPlant28Controller.selectedCmdInfectionSourcePlant28.value = '';
    editPlant28Controller.selectedCmdLeafSymptomLocationPlant28.value = '';
    editPlant28Controller.selectedCBSDLeafSymptomSeverityPlant28.value = 0;
    editPlant28Controller.selectCBSDLeafSymptomLocationPlant28.value = '';
    editPlant28Controller.selectedCBSDStemSymptomSeverityPlant28.value = 0;
    editPlant28Controller.selectedCBSDRootSymptomSeverityPlant28.value = 0;
// Clear les booléens ou listes de choix
    editPlant28Controller.mosaicCMDSymptomsPlant28Checked.value = false;
    editPlant28Controller.leafDiscortionCMDSymptomsPlant28Checked.value = false;
    editPlant28Controller.veinClearingCMDSymptomsPlant28Checked.value = false;
    editPlant28Controller.chloroticBlotchCMDSymptomsPlant28Checked.value =
        false;
    editPlant28Controller.filiformsCMDSymptomsPlant28Checked.value = false;
    editPlant28Controller.diebackCMDSymptomsPlant28Checked.value = false;

    //Plant29
// Clear tous les champs liés à editPlant29Controller
    editPlant29Controller.tnawl1Plant29Controller.clear();
    editPlant29Controller.tnawl2Plant29Controller.clear();
    editPlant29Controller.tnawl3Plant29Controller.clear();
    editPlant29Controller.tnawl4Plant29Controller.clear();
    editPlant29Controller.tnawl5Plant29Controller.clear();
    editPlant29Controller.cmdSystemicityNISControllerPlant29.clear();
    editPlant29Controller.cmdSystemicityTNSControllerPlant29.clear();
    editPlant29Controller.cmdAdditionalNotesPlant29Controller.clear();
    editPlant29Controller.cbsdAdditionalNotesPlant29Controller.clear();
    editPlant29Controller.sbnPlant29Controller.clear();
    editPlant29Controller.msiPlant29Controller.clear();
    editPlant29Controller.selectedPlant29Cultivar.value = '';
    editPlant29Controller.whiteflyCountChoicePlant29.value = '';
    editPlant29Controller.selectedCmdSymptomSeverityPlant29.value = 0;
    editPlant29Controller.selectedCmdInfectionSourcePlant29.value = '';
    editPlant29Controller.selectedCmdLeafSymptomLocationPlant29.value = '';
    editPlant29Controller.selectedCBSDLeafSymptomSeverityPlant29.value = 0;
    editPlant29Controller.selectCBSDLeafSymptomLocationPlant29.value = '';
    editPlant29Controller.selectedCBSDStemSymptomSeverityPlant29.value = 0;
    editPlant29Controller.selectedCBSDRootSymptomSeverityPlant29.value = 0;
// Clear les booléens ou listes de choix
    editPlant29Controller.mosaicCMDSymptomsPlant29Checked.value = false;
    editPlant29Controller.leafDiscortionCMDSymptomsPlant29Checked.value = false;
    editPlant29Controller.veinClearingCMDSymptomsPlant29Checked.value = false;
    editPlant29Controller.chloroticBlotchCMDSymptomsPlant29Checked.value =
        false;
    editPlant29Controller.filiformsCMDSymptomsPlant29Checked.value = false;
    editPlant29Controller.diebackCMDSymptomsPlant29Checked.value = false;

    //Plant30
// Clear tous les champs liés à editPlant30Controller
    editPlant30Controller.tnawl1Plant30Controller.clear();
    editPlant30Controller.tnawl2Plant30Controller.clear();
    editPlant30Controller.tnawl3Plant30Controller.clear();
    editPlant30Controller.tnawl4Plant30Controller.clear();
    editPlant30Controller.tnawl5Plant30Controller.clear();
    editPlant30Controller.cmdSystemicityNISControllerPlant30.clear();
    editPlant30Controller.cmdSystemicityTNSControllerPlant30.clear();
    editPlant30Controller.cmdAdditionalNotesPlant30Controller.clear();
    editPlant30Controller.cbsdAdditionalNotesPlant30Controller.clear();
    editPlant30Controller.sbnPlant30Controller.clear();
    editPlant30Controller.msiPlant30Controller.clear();
    editPlant30Controller.selectedPlant30Cultivar.value = '';
    editPlant30Controller.whiteflyCountChoicePlant30.value = '';
    editPlant30Controller.selectedCmdSymptomSeverityPlant30.value = 0;
    editPlant30Controller.selectedCmdInfectionSourcePlant30.value = '';
    editPlant30Controller.selectedCmdLeafSymptomLocationPlant30.value = '';
    editPlant30Controller.selectedCBSDLeafSymptomSeverityPlant30.value = 0;
    editPlant30Controller.selectCBSDLeafSymptomLocationPlant30.value = '';
    editPlant30Controller.selectedCBSDStemSymptomSeverityPlant30.value = 0;
    editPlant30Controller.selectedCBSDRootSymptomSeverityPlant30.value = 0;
// Clear les booléens ou listes de choix
    editPlant30Controller.mosaicCMDSymptomsPlant30Checked.value = false;
    editPlant30Controller.leafDiscortionCMDSymptomsPlant30Checked.value = false;
    editPlant30Controller.veinClearingCMDSymptomsPlant30Checked.value = false;
    editPlant30Controller.chloroticBlotchCMDSymptomsPlant30Checked.value =
        false;
    editPlant30Controller.filiformsCMDSymptomsPlant30Checked.value = false;
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_farm.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant01.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant02.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant03.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant04.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant05.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant06.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant07.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant08.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant09.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant10.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant11.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant12.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant13.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant14.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant15.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant16.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant17.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant18.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant19.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant20.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant21.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant22.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant23.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant24.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant25.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant26.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant27.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant28.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant29.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant30.dart';
import 'package:wave_center/app/data/databases/db_local_cassava.dart';
import 'package:wave_center/app/data/models/cassava/survey_cassava_model.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/addSurveysCassava/controllers/general_information_controller.dart';
import 'package:wave_center/app/routes/app_pages.dart';
import 'survey_general_plant10_controller.dart';
import 'survey_general_plant11_controller.dart';
import 'survey_general_plant12_controller.dart';
import 'survey_general_plant13_controller.dart';
import 'survey_general_plant14_controller.dart';
import 'survey_general_plant15_controller.dart';
import 'survey_general_plant16_controller.dart';
import 'survey_general_plant17_controller.dart';
import 'survey_general_plant18_controller.dart';
import 'survey_general_plant19_controller.dart';
import 'survey_general_plant1_controller.dart';
import 'survey_general_plant20_controller.dart';
import 'survey_general_plant21_controller.dart';
import 'survey_general_plant22_controller.dart';
import 'survey_general_plant23_controller.dart';
import 'survey_general_plant24_controller.dart';
import 'survey_general_plant25_controller.dart';
import 'survey_general_plant26_controller.dart';
import 'survey_general_plant27_controller.dart';
import 'survey_general_plant28_controller.dart';
import 'survey_general_plant29_controller.dart';
import 'survey_general_plant2_controller.dart';
import 'survey_general_plant30_controller.dart';
import 'survey_general_plant3_controller.dart';
import 'survey_general_plant4_controller.dart';
import 'survey_general_plant5_controller.dart';
import 'survey_general_plant6_controller.dart';
import 'survey_general_plant7_controller.dart';
import 'survey_general_plant8_controller.dart';
import 'survey_general_plant9_controller.dart';

class SurveyController extends GetxController {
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

  var surveys = <SurveyModel>[].obs;
  final DatabaseLocal dbLocal = DatabaseLocal();

  Future<void> fetchedSurveys() async {
    try {
      final fetchedSurveys = await dbLocal.getSurveys();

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

  Future<void> addSurvey(SurveyModel survey) async {
    await dbLocal.insertSurvey(survey);
    fetchedSurveys();
  }

  Future<void> deleteSurvey(int id) async {
    await dbLocal.deleteSurvey(id);
    fetchedSurveys();
  }

  //TODO: Implement SurveyController
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GeneralInformationController generalInformationController =
      Get.put(GeneralInformationController());
  final Plant1Controller plant1Controller = Get.put(Plant1Controller());
  final Plant2Controller plant2Controller = Get.put(
    Plant2Controller(),
  );
  final Plant3Controller plant3Controller = Get.put(
    Plant3Controller(),
  );
  final Plant4Controller plant4Controller = Get.put(
    Plant4Controller(),
  );
  final Plant5Controller plant5Controller = Get.put(
    Plant5Controller(),
  );
  final Plant6Controller plant6Controller = Get.put(
    Plant6Controller(),
  );
  final Plant7Controller plant7Controller = Get.put(
    Plant7Controller(),
  );
  final Plant8Controller plant8Controller = Get.put(
    Plant8Controller(),
  );
  final Plant9Controller plant9Controller = Get.put(
    Plant9Controller(),
  );
  final Plant10Controller plant10Controller = Get.put(
    Plant10Controller(),
  );
  final Plant11Controller plant11Controller = Get.put(
    Plant11Controller(),
  );
  final Plant12Controller plant12Controller = Get.put(
    Plant12Controller(),
  );
  final Plant13Controller plant13Controller = Get.put(
    Plant13Controller(),
  );
  final Plant14Controller plant14Controller = Get.put(
    Plant14Controller(),
  );
  final Plant15Controller plant15Controller = Get.put(
    Plant15Controller(),
  );
  final Plant16Controller plant16Controller = Get.put(
    Plant16Controller(),
  );
  final Plant17Controller plant17Controller = Get.put(
    Plant17Controller(),
  );
  final Plant18Controller plant18Controller = Get.put(
    Plant18Controller(),
  );
  final Plant19Controller plant19Controller = Get.put(
    Plant19Controller(),
  );
  final Plant20Controller plant20Controller = Get.put(
    Plant20Controller(),
  );
  final Plant21Controller plant21Controller = Get.put(
    Plant21Controller(),
  );
  final Plant22Controller plant22Controller = Get.put(
    Plant22Controller(),
  );
  final Plant23Controller plant23Controller = Get.put(
    Plant23Controller(),
  );
  final Plant24Controller plant24Controller = Get.put(
    Plant24Controller(),
  );
  final Plant25Controller plant25Controller = Get.put(
    Plant25Controller(),
  );
  final Plant26Controller plant26Controller = Get.put(
    Plant26Controller(),
  );
  final Plant27Controller plant27Controller = Get.put(
    Plant27Controller(),
  );
  final Plant28Controller plant28Controller = Get.put(
    Plant28Controller(),
  );
  final Plant29Controller plant29Controller = Get.put(
    Plant29Controller(),
  );
  final Plant30Controller plant30Controller = Get.put(
    Plant30Controller(),
  );

  final ImagePickerFarmController imagePickerFarmController =
      Get.put(ImagePickerFarmController());

  final ImagePickerPlant1Controller imagePickerPlant1Controller =
      Get.put(ImagePickerPlant1Controller());
  final ImagePickerPlant2Controller imagePickerPlant2Controller =
      Get.put(ImagePickerPlant2Controller());
  final ImagePickerPlant3Controller imagePickerPlant3Controller =
      Get.put(ImagePickerPlant3Controller());
  final ImagePickerPlant4Controller imagePickerPlant4Controller =
      Get.put(ImagePickerPlant4Controller());
  final ImagePickerPlant5Controller imagePickerPlant5Controller =
      Get.put(ImagePickerPlant5Controller());
  final ImagePickerPlant6Controller imagePickerPlant6Controller =
      Get.put(ImagePickerPlant6Controller());
  final ImagePickerPlant7Controller imagePickerPlant7Controller =
      Get.put(ImagePickerPlant7Controller());
  final ImagePickerPlant8Controller imagePickerPlant8Controller =
      Get.put(ImagePickerPlant8Controller());
  final ImagePickerPlant9Controller imagePickerPlant9Controller =
      Get.put(ImagePickerPlant9Controller());
  final ImagePickerPlant10Controller imagePickerPlant10Controller =
      Get.put(ImagePickerPlant10Controller());
  final ImagePickerPlant11Controller imagePickerPlant11Controller =
      Get.put(ImagePickerPlant11Controller());
  final ImagePickerPlant12Controller imagePickerPlant12Controller =
      Get.put(ImagePickerPlant12Controller());
  final ImagePickerPlant13Controller imagePickerPlant13Controller =
      Get.put(ImagePickerPlant13Controller());
  final ImagePickerPlant14Controller imagePickerPlant14Controller =
      Get.put(ImagePickerPlant14Controller());
  final ImagePickerPlant15Controller imagePickerPlant15Controller =
      Get.put(ImagePickerPlant15Controller());
  final ImagePickerPlant16Controller imagePickerPlant16Controller =
      Get.put(ImagePickerPlant16Controller());
  final ImagePickerPlant17Controller imagePickerPlant17Controller =
      Get.put(ImagePickerPlant17Controller());
  final ImagePickerPlant18Controller imagePickerPlant18Controller =
      Get.put(ImagePickerPlant18Controller());
  final ImagePickerPlant19Controller imagePickerPlant19Controller =
      Get.put(ImagePickerPlant19Controller());
  final ImagePickerPlant20Controller imagePickerPlant20Controller =
      Get.put(ImagePickerPlant20Controller());
  final ImagePickerPlant21Controller imagePickerPlant21Controller =
      Get.put(ImagePickerPlant21Controller());
  final ImagePickerPlant22Controller imagePickerPlant22Controller =
      Get.put(ImagePickerPlant22Controller());
  final ImagePickerPlant23Controller imagePickerPlant23Controller =
      Get.put(ImagePickerPlant23Controller());
  final ImagePickerPlant24Controller imagePickerPlant24Controller =
      Get.put(ImagePickerPlant24Controller());
  final ImagePickerPlant25Controller imagePickerPlant25Controller =
      Get.put(ImagePickerPlant25Controller());
  final ImagePickerPlant26Controller imagePickerPlant26Controller =
      Get.put(ImagePickerPlant26Controller());
  final ImagePickerPlant27Controller imagePickerPlant27Controller =
      Get.put(ImagePickerPlant27Controller());
  final ImagePickerPlant28Controller imagePickerPlant28Controller =
      Get.put(ImagePickerPlant28Controller());
  final ImagePickerPlant29Controller imagePickerPlant29Controller =
      Get.put(ImagePickerPlant29Controller());
  final ImagePickerPlant30Controller imagePickerPlant30Controller =
      Get.put(ImagePickerPlant30Controller());

// Mes fonctions
  final PageController pageController = PageController();
  var currentPage = 0.obs;
  var pageTotal = 30.obs;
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
    // cmd + Shift + /
    print(
        'selectedRegion : ${generalInformationController.selectedRegion.value} et selectedDistrict: ${generalInformationController.selectedDistrict.value}');
    print(
        ' userId.text ${int.tryParse(generalInformationController.userIdController.text)}');
    print(
        ' userId.value.text ${int.tryParse(generalInformationController.userIdController.value.text)}');

    // Créer un objet SurveyModel avec les valeurs du formulaire
    // print('Crop_id: ${generalInformationController.crop_id.value}');
    // print('Disease_id: ${generalInformationController.disease_id.value}');
    SurveyModel newSurvey = SurveyModel(
      // InfoGeneral
      user_id: int.tryParse(generalInformationController.userIdController.text),
      crop_id: 1,
      disease_id: 1,
      isSynced: false,
      tmController: generalInformationController.tmController.text,
      lfssController: generalInformationController.lfssController.text,
      lfsfController: generalInformationController.lfsfController.text,
      fnController: generalInformationController.fnController.text,
      formattedDatePage1: generalInformationController.formattedDatePage1,
      formattedTime: generalInformationController.formattedTime,
      scController: generalInformationController.scController.text,
      spaGPSAutoController:
          generalInformationController.spaGPSAutoController.value,
      latGPSAutoController:
          generalInformationController.latGPSAutoController.value,
      longGPSAutoController:
          generalInformationController.longGPSAutoController.value,
      altGPSAutoController:
          generalInformationController.altGPSAutoController.value,
      accGPSAutoController:
          generalInformationController.accGPSAutoController.value,
      selectedOptionNorthSouth:
          generalInformationController.selectedOptionNorthSouth.value,
      dlaController: generalInformationController.dlaController.text,
      selectedOptionEastWest:
          generalInformationController.selectedOptionEastWest.value,
      dloController: generalInformationController.dloController.text,
      selectedInstitution:
          generalInformationController.selectedInstitution.value,
      selectedCountry: generalInformationController.selectedCountry.value,
      selectedRegion: generalInformationController.selectedRegion.value,
      selectedDistrict: generalInformationController.selectedDistrict.value,
      locationVillageController:
          generalInformationController.locationVillageController.text,

      falGPSController: generalInformationController.falGPSController.text,
      dtslfsController: generalInformationController.dtslfsController.text,
      ncfpslfsController: generalInformationController.ncfpslfsController.text,
      cropAgeController: generalInformationController.cropAgeController.text,
      dCulController: generalInformationController.dCulController.text,
      sdCulController: generalInformationController.sdCulController.text,
      thdCulController: generalInformationController.thdCulController.text,
      novController: generalInformationController.novController.text,
      afsController: generalInformationController.afsController.text,
      selectedFieldAreaUnit:
          generalInformationController.selectedFieldAreaUnit.value,
      selectedFieldPlantingType:
          generalInformationController.selectedFieldPlantingType.value,
      ninterfieldController:
          generalInformationController.ninterfieldController.text,
      imageFarmPath: imagePickerFarmController.selectedImageFarmPath.value,
      // Plant1
      plant1Name: 'Plant1',
      selectedPlant1Cultivar: plant1Controller.selectedPlant1Cultivar.value,
      whiteflyCountChoicePlant1:
          plant1Controller.whiteflyCountChoicePlant1.value,
      tnawl1Plant1Controller: plant1Controller.tnawl1Plant1Controller.text,
      tnawl2Plant1Controller: plant1Controller.tnawl2Plant1Controller.text,
      tnawl3Plant1Controller: plant1Controller.tnawl3Plant1Controller.text,
      tnawl4Plant1Controller: plant1Controller.tnawl4Plant1Controller.text,
      tnawl5Plant1Controller: plant1Controller.tnawl5Plant1Controller.text,
      selectedCmdSymptomSeverityPlant1:
          plant1Controller.selectedCmdSymptomSeverityPlant1.value,
      selectedCmdInfectionSourcePlant1:
          plant1Controller.selectedCmdInfectionSourcePlant1.value,
      selectedCmdLeafSymptomLocationPlant1:
          plant1Controller.selectedCmdLeafSymptomLocationPlant1.value,
      cmdSystemicityNISControllerPlant1:
          plant1Controller.cmdSystemicityNISControllerPlant1.text,
      cmdSystemicityTNSControllerPlant1:
          plant1Controller.cmdSystemicityTNSControllerPlant1.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant1Checked:
          plant1Controller.mosaicCMDSymptomsPlant1Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant1Checked:
          plant1Controller.leafDiscortionCMDSymptomsPlant1Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant1Checked:
          plant1Controller.veinClearingCMDSymptomsPlant1Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant1Checked:
          plant1Controller.chloroticBlotchCMDSymptomsPlant1Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant1Checked:
          plant1Controller.filiformsCMDSymptomsPlant1Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant1Checked:
          plant1Controller.diebackCMDSymptomsPlant1Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant1Controller:
          plant1Controller.cmdAdditionalNotesPlant1Controller.text,
      selectedCBSDLeafSymptomSeverityPlant1:
          plant1Controller.selectedCBSDLeafSymptomSeverityPlant1.value,
      selectCBSDLeafSymptomLocationPlant1:
          plant1Controller.selectCBSDLeafSymptomLocationPlant1.value,
      selectedCBSDStemSymptomSeverityPlant1:
          plant1Controller.selectedCBSDStemSymptomSeverityPlant1.value,
      selectedCBSDRootSymptomSeverityPlant1:
          plant1Controller.selectedCBSDRootSymptomSeverityPlant1.value,
      cbsdAdditionalNotesPlant1Controller:
          plant1Controller.cbsdAdditionalNotesPlant1Controller.text,
      sbnPlant1Controller: plant1Controller.sbnPlant1Controller.text,
      msiPlant1Controller: plant1Controller.msiPlant1Controller.text,
      imagePath1: imagePickerPlant1Controller.selectedImagePlant1Path.value,

      //Plant2
      plant2Name: 'Plant2',
      selectedPlant2Cultivar: plant2Controller.selectedPlant2Cultivar.value,
      whiteflyCountChoicePlant2:
          plant2Controller.whiteflyCountChoicePlant2.value,
      tnawl1Plant2Controller: plant2Controller.tnawl2Plant2Controller.text,
      tnawl2Plant2Controller: plant2Controller.tnawl2Plant2Controller.text,
      tnawl3Plant2Controller: plant2Controller.tnawl3Plant2Controller.text,
      tnawl4Plant2Controller: plant2Controller.tnawl4Plant2Controller.text,
      tnawl5Plant2Controller: plant2Controller.tnawl5Plant2Controller.text,
      selectedCmdSymptomSeverityPlant2:
          plant2Controller.selectedCmdSymptomSeverityPlant2.value,
      selectedCmdInfectionSourcePlant2:
          plant2Controller.selectedCmdInfectionSourcePlant2.value,
      selectedCmdLeafSymptomLocationPlant2:
          plant2Controller.selectedCmdLeafSymptomLocationPlant2.value,
      cmdSystemicityNISControllerPlant2:
          plant2Controller.cmdSystemicityNISControllerPlant2.text,
      cmdSystemicityTNSControllerPlant2:
          plant2Controller.cmdSystemicityTNSControllerPlant2.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant2Checked:
          plant2Controller.mosaicCMDSymptomsPlant2Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant2Checked:
          plant2Controller.leafDiscortionCMDSymptomsPlant2Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant2Checked:
          plant2Controller.veinClearingCMDSymptomsPlant2Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant2Checked:
          plant2Controller.chloroticBlotchCMDSymptomsPlant2Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant2Checked:
          plant2Controller.filiformsCMDSymptomsPlant2Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant2Checked:
          plant2Controller.diebackCMDSymptomsPlant2Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant2Controller:
          plant2Controller.cmdAdditionalNotesPlant2Controller.text,
      selectedCBSDLeafSymptomSeverityPlant2:
          plant2Controller.selectedCBSDLeafSymptomSeverityPlant2.value,
      selectCBSDLeafSymptomLocationPlant2:
          plant2Controller.selectCBSDLeafSymptomLocationPlant2.value,
      selectedCBSDStemSymptomSeverityPlant2:
          plant2Controller.selectedCBSDStemSymptomSeverityPlant2.value,
      selectedCBSDRootSymptomSeverityPlant2:
          plant2Controller.selectedCBSDRootSymptomSeverityPlant2.value,
      cbsdAdditionalNotesPlant2Controller:
          plant2Controller.cbsdAdditionalNotesPlant2Controller.text,
      sbnPlant2Controller: plant2Controller.sbnPlant2Controller.text,
      msiPlant2Controller: plant2Controller.msiPlant2Controller.text,
      imagePath2: imagePickerPlant2Controller.selectedImagePlant2Path.value,

      // Plant3
      plant3Name: 'Plant3',
      selectedPlant3Cultivar: plant3Controller.selectedPlant3Cultivar.value,
      whiteflyCountChoicePlant3:
          plant3Controller.whiteflyCountChoicePlant3.value,
      tnawl3Plant3Controller: plant3Controller.tnawl3Plant3Controller.text,
      tnawl2Plant3Controller: plant3Controller.tnawl2Plant3Controller.text,
      tnawl1Plant3Controller: plant3Controller.tnawl3Plant3Controller.text,
      tnawl4Plant3Controller: plant3Controller.tnawl4Plant3Controller.text,
      tnawl5Plant3Controller: plant3Controller.tnawl5Plant3Controller.text,
      selectedCmdSymptomSeverityPlant3:
          plant3Controller.selectedCmdSymptomSeverityPlant3.value,
      selectedCmdInfectionSourcePlant3:
          plant3Controller.selectedCmdInfectionSourcePlant3.value,
      selectedCmdLeafSymptomLocationPlant3:
          plant3Controller.selectedCmdLeafSymptomLocationPlant3.value,
      cmdSystemicityNISControllerPlant3:
          plant3Controller.cmdSystemicityNISControllerPlant3.text,
      cmdSystemicityTNSControllerPlant3:
          plant3Controller.cmdSystemicityTNSControllerPlant3.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant3Checked:
          plant3Controller.mosaicCMDSymptomsPlant3Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant3Checked:
          plant3Controller.leafDiscortionCMDSymptomsPlant3Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant3Checked:
          plant3Controller.veinClearingCMDSymptomsPlant3Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant3Checked:
          plant3Controller.chloroticBlotchCMDSymptomsPlant3Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant3Checked:
          plant3Controller.filiformsCMDSymptomsPlant3Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant3Checked:
          plant3Controller.diebackCMDSymptomsPlant3Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant3Controller:
          plant3Controller.cmdAdditionalNotesPlant3Controller.text,
      selectedCBSDLeafSymptomSeverityPlant3:
          plant3Controller.selectedCBSDLeafSymptomSeverityPlant3.value,
      selectCBSDLeafSymptomLocationPlant3:
          plant3Controller.selectCBSDLeafSymptomLocationPlant3.value,
      selectedCBSDStemSymptomSeverityPlant3:
          plant3Controller.selectedCBSDStemSymptomSeverityPlant3.value,
      selectedCBSDRootSymptomSeverityPlant3:
          plant3Controller.selectedCBSDRootSymptomSeverityPlant3.value,
      cbsdAdditionalNotesPlant3Controller:
          plant3Controller.cbsdAdditionalNotesPlant3Controller.text,
      sbnPlant3Controller: plant3Controller.sbnPlant3Controller.text,
      msiPlant3Controller: plant3Controller.msiPlant3Controller.text,
      imagePath3: imagePickerPlant3Controller.selectedImagePlant3Path.value,

      // Plant4
      plant4Name: 'Plant4',
      selectedPlant4Cultivar: plant4Controller.selectedPlant4Cultivar.value,
      whiteflyCountChoicePlant4:
          plant4Controller.whiteflyCountChoicePlant4.value,
      tnawl1Plant4Controller: plant4Controller.tnawl1Plant4Controller.text,
      tnawl2Plant4Controller: plant4Controller.tnawl2Plant4Controller.text,
      tnawl3Plant4Controller: plant4Controller.tnawl3Plant4Controller.text,
      tnawl4Plant4Controller: plant4Controller.tnawl4Plant4Controller.text,
      tnawl5Plant4Controller: plant4Controller.tnawl5Plant4Controller.text,
      selectedCmdSymptomSeverityPlant4:
          plant4Controller.selectedCmdSymptomSeverityPlant4.value,
      selectedCmdInfectionSourcePlant4:
          plant4Controller.selectedCmdInfectionSourcePlant4.value,
      selectedCmdLeafSymptomLocationPlant4:
          plant4Controller.selectedCmdLeafSymptomLocationPlant4.value,
      cmdSystemicityNISControllerPlant4:
          plant4Controller.cmdSystemicityNISControllerPlant4.text,
      cmdSystemicityTNSControllerPlant4:
          plant4Controller.cmdSystemicityTNSControllerPlant4.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant4Checked:
          plant4Controller.mosaicCMDSymptomsPlant4Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant4Checked:
          plant4Controller.leafDiscortionCMDSymptomsPlant4Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant4Checked:
          plant4Controller.veinClearingCMDSymptomsPlant4Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant4Checked:
          plant4Controller.chloroticBlotchCMDSymptomsPlant4Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant4Checked:
          plant4Controller.filiformsCMDSymptomsPlant4Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant4Checked:
          plant4Controller.diebackCMDSymptomsPlant4Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant4Controller:
          plant4Controller.cmdAdditionalNotesPlant4Controller.text,
      selectedCBSDLeafSymptomSeverityPlant4:
          plant4Controller.selectedCBSDLeafSymptomSeverityPlant4.value,
      selectCBSDLeafSymptomLocationPlant4:
          plant4Controller.selectCBSDLeafSymptomLocationPlant4.value,
      selectedCBSDStemSymptomSeverityPlant4:
          plant4Controller.selectedCBSDStemSymptomSeverityPlant4.value,
      selectedCBSDRootSymptomSeverityPlant4:
          plant4Controller.selectedCBSDRootSymptomSeverityPlant4.value,
      cbsdAdditionalNotesPlant4Controller:
          plant4Controller.cbsdAdditionalNotesPlant4Controller.text,
      sbnPlant4Controller: plant4Controller.sbnPlant4Controller.text,
      msiPlant4Controller: plant4Controller.msiPlant4Controller.text,
      imagePath4: imagePickerPlant4Controller.selectedImagePlant4Path.value,

      // Plant5
      plant5Name: 'Plant5',
      selectedPlant5Cultivar: plant5Controller.selectedPlant5Cultivar.value,
      whiteflyCountChoicePlant5:
          plant5Controller.whiteflyCountChoicePlant5.value,
      tnawl1Plant5Controller: plant5Controller.tnawl1Plant5Controller.text,
      tnawl2Plant5Controller: plant5Controller.tnawl2Plant5Controller.text,
      tnawl3Plant5Controller: plant5Controller.tnawl3Plant5Controller.text,
      tnawl4Plant5Controller: plant5Controller.tnawl4Plant5Controller.text,
      tnawl5Plant5Controller: plant5Controller.tnawl5Plant5Controller.text,
      selectedCmdSymptomSeverityPlant5:
          plant5Controller.selectedCmdSymptomSeverityPlant5.value,
      selectedCmdInfectionSourcePlant5:
          plant5Controller.selectedCmdInfectionSourcePlant5.value,
      selectedCmdLeafSymptomLocationPlant5:
          plant5Controller.selectedCmdLeafSymptomLocationPlant5.value,
      cmdSystemicityNISControllerPlant5:
          plant5Controller.cmdSystemicityNISControllerPlant5.text,
      cmdSystemicityTNSControllerPlant5:
          plant5Controller.cmdSystemicityTNSControllerPlant5.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant5Checked:
          plant5Controller.mosaicCMDSymptomsPlant5Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant5Checked:
          plant5Controller.leafDiscortionCMDSymptomsPlant5Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant5Checked:
          plant5Controller.veinClearingCMDSymptomsPlant5Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant5Checked:
          plant5Controller.chloroticBlotchCMDSymptomsPlant5Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant5Checked:
          plant5Controller.filiformsCMDSymptomsPlant5Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant5Checked:
          plant5Controller.diebackCMDSymptomsPlant5Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant5Controller:
          plant5Controller.cmdAdditionalNotesPlant5Controller.text,
      selectedCBSDLeafSymptomSeverityPlant5:
          plant5Controller.selectedCBSDLeafSymptomSeverityPlant5.value,
      selectCBSDLeafSymptomLocationPlant5:
          plant5Controller.selectCBSDLeafSymptomLocationPlant5.value,
      selectedCBSDStemSymptomSeverityPlant5:
          plant5Controller.selectedCBSDStemSymptomSeverityPlant5.value,
      selectedCBSDRootSymptomSeverityPlant5:
          plant5Controller.selectedCBSDRootSymptomSeverityPlant5.value,
      cbsdAdditionalNotesPlant5Controller:
          plant5Controller.cbsdAdditionalNotesPlant5Controller.text,
      sbnPlant5Controller: plant5Controller.sbnPlant5Controller.text,
      msiPlant5Controller: plant5Controller.msiPlant5Controller.text,
      imagePath5: imagePickerPlant5Controller.selectedImagePlant5Path.value,

      // Plant6
      plant6Name: 'Plant6',
      selectedPlant6Cultivar: plant6Controller.selectedPlant6Cultivar.value,
      whiteflyCountChoicePlant6:
          plant6Controller.whiteflyCountChoicePlant6.value,
      tnawl1Plant6Controller: plant6Controller.tnawl1Plant6Controller.text,
      tnawl2Plant6Controller: plant6Controller.tnawl2Plant6Controller.text,
      tnawl3Plant6Controller: plant6Controller.tnawl3Plant6Controller.text,
      tnawl4Plant6Controller: plant6Controller.tnawl4Plant6Controller.text,
      tnawl5Plant6Controller: plant6Controller.tnawl5Plant6Controller.text,
      selectedCmdSymptomSeverityPlant6:
          plant6Controller.selectedCmdSymptomSeverityPlant6.value,
      selectedCmdInfectionSourcePlant6:
          plant6Controller.selectedCmdInfectionSourcePlant6.value,
      selectedCmdLeafSymptomLocationPlant6:
          plant6Controller.selectedCmdLeafSymptomLocationPlant6.value,
      cmdSystemicityNISControllerPlant6:
          plant6Controller.cmdSystemicityNISControllerPlant6.text,
      cmdSystemicityTNSControllerPlant6:
          plant6Controller.cmdSystemicityTNSControllerPlant6.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant6Checked:
          plant6Controller.mosaicCMDSymptomsPlant6Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant6Checked:
          plant6Controller.leafDiscortionCMDSymptomsPlant6Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant6Checked:
          plant6Controller.veinClearingCMDSymptomsPlant6Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant6Checked:
          plant6Controller.chloroticBlotchCMDSymptomsPlant6Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant6Checked:
          plant6Controller.filiformsCMDSymptomsPlant6Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant6Checked:
          plant6Controller.diebackCMDSymptomsPlant6Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant6Controller:
          plant6Controller.cmdAdditionalNotesPlant6Controller.text,
      selectedCBSDLeafSymptomSeverityPlant6:
          plant6Controller.selectedCBSDLeafSymptomSeverityPlant6.value,
      selectCBSDLeafSymptomLocationPlant6:
          plant6Controller.selectCBSDLeafSymptomLocationPlant6.value,
      selectedCBSDStemSymptomSeverityPlant6:
          plant6Controller.selectedCBSDStemSymptomSeverityPlant6.value,
      selectedCBSDRootSymptomSeverityPlant6:
          plant6Controller.selectedCBSDRootSymptomSeverityPlant6.value,
      cbsdAdditionalNotesPlant6Controller:
          plant6Controller.cbsdAdditionalNotesPlant6Controller.text,
      sbnPlant6Controller: plant6Controller.sbnPlant6Controller.text,
      msiPlant6Controller: plant6Controller.msiPlant6Controller.text,
      imagePath6: imagePickerPlant6Controller.selectedImagePlant6Path.value,

      // Plant7
      plant7Name: 'Plant7',
      selectedPlant7Cultivar: plant7Controller.selectedPlant7Cultivar.value,
      whiteflyCountChoicePlant7:
          plant7Controller.whiteflyCountChoicePlant7.value,
      tnawl1Plant7Controller: plant7Controller.tnawl1Plant7Controller.text,
      tnawl2Plant7Controller: plant7Controller.tnawl2Plant7Controller.text,
      tnawl3Plant7Controller: plant7Controller.tnawl3Plant7Controller.text,
      tnawl4Plant7Controller: plant7Controller.tnawl4Plant7Controller.text,
      tnawl5Plant7Controller: plant7Controller.tnawl5Plant7Controller.text,
      selectedCmdSymptomSeverityPlant7:
          plant7Controller.selectedCmdSymptomSeverityPlant7.value,
      selectedCmdInfectionSourcePlant7:
          plant7Controller.selectedCmdInfectionSourcePlant7.value,
      selectedCmdLeafSymptomLocationPlant7:
          plant7Controller.selectedCmdLeafSymptomLocationPlant7.value,
      cmdSystemicityNISControllerPlant7:
          plant7Controller.cmdSystemicityNISControllerPlant7.text,
      cmdSystemicityTNSControllerPlant7:
          plant7Controller.cmdSystemicityTNSControllerPlant7.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant7Checked:
          plant7Controller.mosaicCMDSymptomsPlant7Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant7Checked:
          plant7Controller.leafDiscortionCMDSymptomsPlant7Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant7Checked:
          plant7Controller.veinClearingCMDSymptomsPlant7Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant7Checked:
          plant7Controller.chloroticBlotchCMDSymptomsPlant7Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant7Checked:
          plant7Controller.filiformsCMDSymptomsPlant7Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant7Checked:
          plant7Controller.diebackCMDSymptomsPlant7Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant7Controller:
          plant7Controller.cmdAdditionalNotesPlant7Controller.text,
      selectedCBSDLeafSymptomSeverityPlant7:
          plant7Controller.selectedCBSDLeafSymptomSeverityPlant7.value,
      selectCBSDLeafSymptomLocationPlant7:
          plant7Controller.selectCBSDLeafSymptomLocationPlant7.value,
      selectedCBSDStemSymptomSeverityPlant7:
          plant7Controller.selectedCBSDStemSymptomSeverityPlant7.value,
      selectedCBSDRootSymptomSeverityPlant7:
          plant7Controller.selectedCBSDRootSymptomSeverityPlant7.value,
      cbsdAdditionalNotesPlant7Controller:
          plant7Controller.cbsdAdditionalNotesPlant7Controller.text,
      sbnPlant7Controller: plant7Controller.sbnPlant7Controller.text,
      msiPlant7Controller: plant7Controller.msiPlant7Controller.text,
      imagePath7: imagePickerPlant7Controller.selectedImagePlant7Path.value,

      // Plant8
      plant8Name: 'Plant8',
      selectedPlant8Cultivar: plant8Controller.selectedPlant8Cultivar.value,
      whiteflyCountChoicePlant8:
          plant8Controller.whiteflyCountChoicePlant8.value,
      tnawl1Plant8Controller: plant8Controller.tnawl1Plant8Controller.text,
      tnawl2Plant8Controller: plant8Controller.tnawl2Plant8Controller.text,
      tnawl3Plant8Controller: plant8Controller.tnawl3Plant8Controller.text,
      tnawl4Plant8Controller: plant8Controller.tnawl4Plant8Controller.text,
      tnawl5Plant8Controller: plant8Controller.tnawl5Plant8Controller.text,
      selectedCmdSymptomSeverityPlant8:
          plant8Controller.selectedCmdSymptomSeverityPlant8.value,
      selectedCmdInfectionSourcePlant8:
          plant8Controller.selectedCmdInfectionSourcePlant8.value,
      selectedCmdLeafSymptomLocationPlant8:
          plant8Controller.selectedCmdLeafSymptomLocationPlant8.value,
      cmdSystemicityNISControllerPlant8:
          plant8Controller.cmdSystemicityNISControllerPlant8.text,
      cmdSystemicityTNSControllerPlant8:
          plant8Controller.cmdSystemicityTNSControllerPlant8.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant8Checked:
          plant8Controller.mosaicCMDSymptomsPlant8Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant8Checked:
          plant8Controller.leafDiscortionCMDSymptomsPlant8Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant8Checked:
          plant8Controller.veinClearingCMDSymptomsPlant8Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant8Checked:
          plant8Controller.chloroticBlotchCMDSymptomsPlant8Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant8Checked:
          plant8Controller.filiformsCMDSymptomsPlant8Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant8Checked:
          plant8Controller.diebackCMDSymptomsPlant8Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant8Controller:
          plant8Controller.cmdAdditionalNotesPlant8Controller.text,
      selectedCBSDLeafSymptomSeverityPlant8:
          plant8Controller.selectedCBSDLeafSymptomSeverityPlant8.value,
      selectCBSDLeafSymptomLocationPlant8:
          plant8Controller.selectCBSDLeafSymptomLocationPlant8.value,
      selectedCBSDStemSymptomSeverityPlant8:
          plant8Controller.selectedCBSDStemSymptomSeverityPlant8.value,
      selectedCBSDRootSymptomSeverityPlant8:
          plant8Controller.selectedCBSDRootSymptomSeverityPlant8.value,
      cbsdAdditionalNotesPlant8Controller:
          plant8Controller.cbsdAdditionalNotesPlant8Controller.text,
      sbnPlant8Controller: plant8Controller.sbnPlant8Controller.text,
      msiPlant8Controller: plant8Controller.msiPlant8Controller.text,
      imagePath8: imagePickerPlant8Controller.selectedImagePlant8Path.value,

      // Plant9
      plant9Name: 'Plant9',
      selectedPlant9Cultivar: plant9Controller.selectedPlant9Cultivar.value,
      whiteflyCountChoicePlant9:
          plant9Controller.whiteflyCountChoicePlant9.value,
      tnawl1Plant9Controller: plant9Controller.tnawl1Plant9Controller.text,
      tnawl2Plant9Controller: plant9Controller.tnawl2Plant9Controller.text,
      tnawl3Plant9Controller: plant9Controller.tnawl3Plant9Controller.text,
      tnawl4Plant9Controller: plant9Controller.tnawl4Plant9Controller.text,
      tnawl5Plant9Controller: plant9Controller.tnawl5Plant9Controller.text,
      selectedCmdSymptomSeverityPlant9:
          plant9Controller.selectedCmdSymptomSeverityPlant9.value,
      selectedCmdInfectionSourcePlant9:
          plant9Controller.selectedCmdInfectionSourcePlant9.value,
      selectedCmdLeafSymptomLocationPlant9:
          plant9Controller.selectedCmdLeafSymptomLocationPlant9.value,
      cmdSystemicityNISControllerPlant9:
          plant9Controller.cmdSystemicityNISControllerPlant9.text,
      cmdSystemicityTNSControllerPlant9:
          plant9Controller.cmdSystemicityTNSControllerPlant9.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant9Checked:
          plant9Controller.mosaicCMDSymptomsPlant9Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant9Checked:
          plant9Controller.leafDiscortionCMDSymptomsPlant9Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant9Checked:
          plant9Controller.veinClearingCMDSymptomsPlant9Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant9Checked:
          plant9Controller.chloroticBlotchCMDSymptomsPlant9Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant9Checked:
          plant9Controller.filiformsCMDSymptomsPlant9Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant9Checked:
          plant9Controller.diebackCMDSymptomsPlant9Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant9Controller:
          plant9Controller.cmdAdditionalNotesPlant9Controller.text,
      selectedCBSDLeafSymptomSeverityPlant9:
          plant9Controller.selectedCBSDLeafSymptomSeverityPlant9.value,
      selectCBSDLeafSymptomLocationPlant9:
          plant9Controller.selectCBSDLeafSymptomLocationPlant9.value,
      selectedCBSDStemSymptomSeverityPlant9:
          plant9Controller.selectedCBSDStemSymptomSeverityPlant9.value,
      selectedCBSDRootSymptomSeverityPlant9:
          plant9Controller.selectedCBSDRootSymptomSeverityPlant9.value,
      cbsdAdditionalNotesPlant9Controller:
          plant9Controller.cbsdAdditionalNotesPlant9Controller.text,
      sbnPlant9Controller: plant9Controller.sbnPlant9Controller.text,
      msiPlant9Controller: plant9Controller.msiPlant9Controller.text,
      imagePath9: imagePickerPlant9Controller.selectedImagePlant9Path.value,

      // Plant10
      plant10Name: 'Plant10',
      selectedPlant10Cultivar: plant10Controller.selectedPlant10Cultivar.value,
      whiteflyCountChoicePlant10:
          plant10Controller.whiteflyCountChoicePlant10.value,
      tnawl1Plant10Controller: plant10Controller.tnawl1Plant10Controller.text,
      tnawl2Plant10Controller: plant10Controller.tnawl2Plant10Controller.text,
      tnawl3Plant10Controller: plant10Controller.tnawl3Plant10Controller.text,
      tnawl4Plant10Controller: plant10Controller.tnawl4Plant10Controller.text,
      tnawl5Plant10Controller: plant10Controller.tnawl5Plant10Controller.text,
      selectedCmdSymptomSeverityPlant10:
          plant10Controller.selectedCmdSymptomSeverityPlant10.value,
      selectedCmdInfectionSourcePlant10:
          plant10Controller.selectedCmdInfectionSourcePlant10.value,
      selectedCmdLeafSymptomLocationPlant10:
          plant10Controller.selectedCmdLeafSymptomLocationPlant10.value,
      cmdSystemicityNISControllerPlant10:
          plant10Controller.cmdSystemicityNISControllerPlant10.text,
      cmdSystemicityTNSControllerPlant10:
          plant10Controller.cmdSystemicityTNSControllerPlant10.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant10Checked:
          plant10Controller.mosaicCMDSymptomsPlant10Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant10Checked:
          plant10Controller.leafDiscortionCMDSymptomsPlant10Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant10Checked:
          plant10Controller.veinClearingCMDSymptomsPlant10Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant10Checked:
          plant10Controller.chloroticBlotchCMDSymptomsPlant10Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant10Checked:
          plant10Controller.filiformsCMDSymptomsPlant10Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant10Checked:
          plant10Controller.diebackCMDSymptomsPlant10Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant10Controller:
          plant10Controller.cmdAdditionalNotesPlant10Controller.text,
      selectedCBSDLeafSymptomSeverityPlant10:
          plant10Controller.selectedCBSDLeafSymptomSeverityPlant10.value,
      selectCBSDLeafSymptomLocationPlant10:
          plant10Controller.selectCBSDLeafSymptomLocationPlant10.value,
      selectedCBSDStemSymptomSeverityPlant10:
          plant10Controller.selectedCBSDStemSymptomSeverityPlant10.value,
      selectedCBSDRootSymptomSeverityPlant10:
          plant10Controller.selectedCBSDRootSymptomSeverityPlant10.value,
      cbsdAdditionalNotesPlant10Controller:
          plant10Controller.cbsdAdditionalNotesPlant10Controller.text,
      sbnPlant10Controller: plant10Controller.sbnPlant10Controller.text,
      msiPlant10Controller: plant10Controller.msiPlant10Controller.text,
      imagePath10: imagePickerPlant10Controller.selectedImagePlant10Path.value,

      // Plant11
      plant11Name: 'Plant11',
      selectedPlant11Cultivar: plant11Controller.selectedPlant11Cultivar.value,
      whiteflyCountChoicePlant11:
          plant11Controller.whiteflyCountChoicePlant11.value,
      tnawl1Plant11Controller: plant11Controller.tnawl1Plant11Controller.text,
      tnawl2Plant11Controller: plant11Controller.tnawl2Plant11Controller.text,
      tnawl3Plant11Controller: plant11Controller.tnawl3Plant11Controller.text,
      tnawl4Plant11Controller: plant11Controller.tnawl4Plant11Controller.text,
      tnawl5Plant11Controller: plant11Controller.tnawl5Plant11Controller.text,
      selectedCmdSymptomSeverityPlant11:
          plant11Controller.selectedCmdSymptomSeverityPlant11.value,
      selectedCmdInfectionSourcePlant11:
          plant11Controller.selectedCmdInfectionSourcePlant11.value,
      selectedCmdLeafSymptomLocationPlant11:
          plant11Controller.selectedCmdLeafSymptomLocationPlant11.value,
      cmdSystemicityNISControllerPlant11:
          plant11Controller.cmdSystemicityNISControllerPlant11.text,
      cmdSystemicityTNSControllerPlant11:
          plant11Controller.cmdSystemicityTNSControllerPlant11.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant11Checked:
          plant11Controller.mosaicCMDSymptomsPlant11Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant11Checked:
          plant11Controller.leafDiscortionCMDSymptomsPlant11Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant11Checked:
          plant11Controller.veinClearingCMDSymptomsPlant11Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant11Checked:
          plant11Controller.chloroticBlotchCMDSymptomsPlant11Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant11Checked:
          plant11Controller.filiformsCMDSymptomsPlant11Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant11Checked:
          plant11Controller.diebackCMDSymptomsPlant11Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant11Controller:
          plant11Controller.cmdAdditionalNotesPlant11Controller.text,
      selectedCBSDLeafSymptomSeverityPlant11:
          plant11Controller.selectedCBSDLeafSymptomSeverityPlant11.value,
      selectCBSDLeafSymptomLocationPlant11:
          plant11Controller.selectCBSDLeafSymptomLocationPlant11.value,
      selectedCBSDStemSymptomSeverityPlant11:
          plant11Controller.selectedCBSDStemSymptomSeverityPlant11.value,
      selectedCBSDRootSymptomSeverityPlant11:
          plant11Controller.selectedCBSDRootSymptomSeverityPlant11.value,
      cbsdAdditionalNotesPlant11Controller:
          plant11Controller.cbsdAdditionalNotesPlant11Controller.text,
      sbnPlant11Controller: plant11Controller.sbnPlant11Controller.text,
      msiPlant11Controller: plant11Controller.msiPlant11Controller.text,
      imagePath11: imagePickerPlant11Controller.selectedImagePlant11Path.value,

      // Plant12
      plant12Name: 'Plant12',
      selectedPlant12Cultivar: plant12Controller.selectedPlant12Cultivar.value,
      whiteflyCountChoicePlant12:
          plant12Controller.whiteflyCountChoicePlant12.value,
      tnawl1Plant12Controller: plant12Controller.tnawl1Plant12Controller.text,
      tnawl2Plant12Controller: plant12Controller.tnawl2Plant12Controller.text,
      tnawl3Plant12Controller: plant12Controller.tnawl3Plant12Controller.text,
      tnawl4Plant12Controller: plant12Controller.tnawl4Plant12Controller.text,
      tnawl5Plant12Controller: plant12Controller.tnawl5Plant12Controller.text,
      selectedCmdSymptomSeverityPlant12:
          plant12Controller.selectedCmdSymptomSeverityPlant12.value,
      selectedCmdInfectionSourcePlant12:
          plant12Controller.selectedCmdInfectionSourcePlant12.value,
      selectedCmdLeafSymptomLocationPlant12:
          plant12Controller.selectedCmdLeafSymptomLocationPlant12.value,
      cmdSystemicityNISControllerPlant12:
          plant12Controller.cmdSystemicityNISControllerPlant12.text,
      cmdSystemicityTNSControllerPlant12:
          plant12Controller.cmdSystemicityTNSControllerPlant12.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant12Checked:
          plant12Controller.mosaicCMDSymptomsPlant12Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant12Checked:
          plant12Controller.leafDiscortionCMDSymptomsPlant12Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant12Checked:
          plant12Controller.veinClearingCMDSymptomsPlant12Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant12Checked:
          plant12Controller.chloroticBlotchCMDSymptomsPlant12Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant12Checked:
          plant12Controller.filiformsCMDSymptomsPlant12Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant12Checked:
          plant12Controller.diebackCMDSymptomsPlant12Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant12Controller:
          plant12Controller.cmdAdditionalNotesPlant12Controller.text,
      selectedCBSDLeafSymptomSeverityPlant12:
          plant12Controller.selectedCBSDLeafSymptomSeverityPlant12.value,
      selectCBSDLeafSymptomLocationPlant12:
          plant12Controller.selectCBSDLeafSymptomLocationPlant12.value,
      selectedCBSDStemSymptomSeverityPlant12:
          plant12Controller.selectedCBSDStemSymptomSeverityPlant12.value,
      selectedCBSDRootSymptomSeverityPlant12:
          plant12Controller.selectedCBSDRootSymptomSeverityPlant12.value,
      cbsdAdditionalNotesPlant12Controller:
          plant12Controller.cbsdAdditionalNotesPlant12Controller.text,
      sbnPlant12Controller: plant12Controller.sbnPlant12Controller.text,
      msiPlant12Controller: plant12Controller.msiPlant12Controller.text,
      imagePath12: imagePickerPlant12Controller.selectedImagePlant12Path.value,

      // Plant13
      plant13Name: 'Plant13',
      selectedPlant13Cultivar: plant13Controller.selectedPlant13Cultivar.value,
      whiteflyCountChoicePlant13:
          plant13Controller.whiteflyCountChoicePlant13.value,
      tnawl1Plant13Controller: plant13Controller.tnawl1Plant13Controller.text,
      tnawl2Plant13Controller: plant13Controller.tnawl2Plant13Controller.text,
      tnawl3Plant13Controller: plant13Controller.tnawl3Plant13Controller.text,
      tnawl4Plant13Controller: plant13Controller.tnawl4Plant13Controller.text,
      tnawl5Plant13Controller: plant13Controller.tnawl5Plant13Controller.text,
      selectedCmdSymptomSeverityPlant13:
          plant13Controller.selectedCmdSymptomSeverityPlant13.value,
      selectedCmdInfectionSourcePlant13:
          plant13Controller.selectedCmdInfectionSourcePlant13.value,
      selectedCmdLeafSymptomLocationPlant13:
          plant13Controller.selectedCmdLeafSymptomLocationPlant13.value,
      cmdSystemicityNISControllerPlant13:
          plant13Controller.cmdSystemicityNISControllerPlant13.text,
      cmdSystemicityTNSControllerPlant13:
          plant13Controller.cmdSystemicityTNSControllerPlant13.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant13Checked:
          plant13Controller.mosaicCMDSymptomsPlant13Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant13Checked:
          plant13Controller.leafDiscortionCMDSymptomsPlant13Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant13Checked:
          plant13Controller.veinClearingCMDSymptomsPlant13Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant13Checked:
          plant13Controller.chloroticBlotchCMDSymptomsPlant13Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant13Checked:
          plant13Controller.filiformsCMDSymptomsPlant13Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant13Checked:
          plant13Controller.diebackCMDSymptomsPlant13Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant13Controller:
          plant13Controller.cmdAdditionalNotesPlant13Controller.text,
      selectedCBSDLeafSymptomSeverityPlant13:
          plant13Controller.selectedCBSDLeafSymptomSeverityPlant13.value,
      selectCBSDLeafSymptomLocationPlant13:
          plant13Controller.selectCBSDLeafSymptomLocationPlant13.value,
      selectedCBSDStemSymptomSeverityPlant13:
          plant13Controller.selectedCBSDStemSymptomSeverityPlant13.value,
      selectedCBSDRootSymptomSeverityPlant13:
          plant13Controller.selectedCBSDRootSymptomSeverityPlant13.value,
      cbsdAdditionalNotesPlant13Controller:
          plant13Controller.cbsdAdditionalNotesPlant13Controller.text,
      sbnPlant13Controller: plant13Controller.sbnPlant13Controller.text,
      msiPlant13Controller: plant13Controller.msiPlant13Controller.text,
      imagePath13: imagePickerPlant13Controller.selectedImagePlant13Path.value,

      // Plant14
      plant14Name: 'Plant14',
      selectedPlant14Cultivar: plant14Controller.selectedPlant14Cultivar.value,
      whiteflyCountChoicePlant14:
          plant14Controller.whiteflyCountChoicePlant14.value,
      tnawl1Plant14Controller: plant14Controller.tnawl1Plant14Controller.text,
      tnawl2Plant14Controller: plant14Controller.tnawl2Plant14Controller.text,
      tnawl3Plant14Controller: plant14Controller.tnawl3Plant14Controller.text,
      tnawl4Plant14Controller: plant14Controller.tnawl4Plant14Controller.text,
      tnawl5Plant14Controller: plant14Controller.tnawl5Plant14Controller.text,
      selectedCmdSymptomSeverityPlant14:
          plant14Controller.selectedCmdSymptomSeverityPlant14.value,
      selectedCmdInfectionSourcePlant14:
          plant14Controller.selectedCmdInfectionSourcePlant14.value,
      selectedCmdLeafSymptomLocationPlant14:
          plant14Controller.selectedCmdLeafSymptomLocationPlant14.value,
      cmdSystemicityNISControllerPlant14:
          plant14Controller.cmdSystemicityNISControllerPlant14.text,
      cmdSystemicityTNSControllerPlant14:
          plant14Controller.cmdSystemicityTNSControllerPlant14.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant14Checked:
          plant14Controller.mosaicCMDSymptomsPlant14Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant14Checked:
          plant14Controller.leafDiscortionCMDSymptomsPlant14Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant14Checked:
          plant14Controller.veinClearingCMDSymptomsPlant14Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant14Checked:
          plant14Controller.chloroticBlotchCMDSymptomsPlant14Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant14Checked:
          plant14Controller.filiformsCMDSymptomsPlant14Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant14Checked:
          plant14Controller.diebackCMDSymptomsPlant14Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant14Controller:
          plant14Controller.cmdAdditionalNotesPlant14Controller.text,
      selectedCBSDLeafSymptomSeverityPlant14:
          plant14Controller.selectedCBSDLeafSymptomSeverityPlant14.value,
      selectCBSDLeafSymptomLocationPlant14:
          plant14Controller.selectCBSDLeafSymptomLocationPlant14.value,
      selectedCBSDStemSymptomSeverityPlant14:
          plant14Controller.selectedCBSDStemSymptomSeverityPlant14.value,
      selectedCBSDRootSymptomSeverityPlant14:
          plant14Controller.selectedCBSDRootSymptomSeverityPlant14.value,
      cbsdAdditionalNotesPlant14Controller:
          plant14Controller.cbsdAdditionalNotesPlant14Controller.text,
      sbnPlant14Controller: plant14Controller.sbnPlant14Controller.text,
      msiPlant14Controller: plant14Controller.msiPlant14Controller.text,
      imagePath14: imagePickerPlant14Controller.selectedImagePlant14Path.value,

      // Plant15
      plant15Name: 'Plant15',
      selectedPlant15Cultivar: plant15Controller.selectedPlant15Cultivar.value,
      whiteflyCountChoicePlant15:
          plant15Controller.whiteflyCountChoicePlant15.value,
      tnawl1Plant15Controller: plant15Controller.tnawl1Plant15Controller.text,
      tnawl2Plant15Controller: plant15Controller.tnawl2Plant15Controller.text,
      tnawl3Plant15Controller: plant15Controller.tnawl3Plant15Controller.text,
      tnawl4Plant15Controller: plant15Controller.tnawl4Plant15Controller.text,
      tnawl5Plant15Controller: plant15Controller.tnawl5Plant15Controller.text,
      selectedCmdSymptomSeverityPlant15:
          plant15Controller.selectedCmdSymptomSeverityPlant15.value,
      selectedCmdInfectionSourcePlant15:
          plant15Controller.selectedCmdInfectionSourcePlant15.value,
      selectedCmdLeafSymptomLocationPlant15:
          plant15Controller.selectedCmdLeafSymptomLocationPlant15.value,
      cmdSystemicityNISControllerPlant15:
          plant15Controller.cmdSystemicityNISControllerPlant15.text,
      cmdSystemicityTNSControllerPlant15:
          plant15Controller.cmdSystemicityTNSControllerPlant15.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant15Checked:
          plant15Controller.mosaicCMDSymptomsPlant15Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant15Checked:
          plant15Controller.leafDiscortionCMDSymptomsPlant15Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant15Checked:
          plant15Controller.veinClearingCMDSymptomsPlant15Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant15Checked:
          plant15Controller.chloroticBlotchCMDSymptomsPlant15Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant15Checked:
          plant15Controller.filiformsCMDSymptomsPlant15Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant15Checked:
          plant15Controller.diebackCMDSymptomsPlant15Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant15Controller:
          plant15Controller.cmdAdditionalNotesPlant15Controller.text,
      selectedCBSDLeafSymptomSeverityPlant15:
          plant15Controller.selectedCBSDLeafSymptomSeverityPlant15.value,
      selectCBSDLeafSymptomLocationPlant15:
          plant15Controller.selectCBSDLeafSymptomLocationPlant15.value,
      selectedCBSDStemSymptomSeverityPlant15:
          plant15Controller.selectedCBSDStemSymptomSeverityPlant15.value,
      selectedCBSDRootSymptomSeverityPlant15:
          plant15Controller.selectedCBSDRootSymptomSeverityPlant15.value,
      cbsdAdditionalNotesPlant15Controller:
          plant15Controller.cbsdAdditionalNotesPlant15Controller.text,
      sbnPlant15Controller: plant15Controller.sbnPlant15Controller.text,
      msiPlant15Controller: plant15Controller.msiPlant15Controller.text,
      imagePath15: imagePickerPlant15Controller.selectedImagePlant15Path.value,

      // Plant16
      plant16Name: 'Plant16',
      selectedPlant16Cultivar: plant16Controller.selectedPlant16Cultivar.value,
      whiteflyCountChoicePlant16:
          plant16Controller.whiteflyCountChoicePlant16.value,
      tnawl1Plant16Controller: plant16Controller.tnawl1Plant16Controller.text,
      tnawl2Plant16Controller: plant16Controller.tnawl2Plant16Controller.text,
      tnawl3Plant16Controller: plant16Controller.tnawl3Plant16Controller.text,
      tnawl4Plant16Controller: plant16Controller.tnawl4Plant16Controller.text,
      tnawl5Plant16Controller: plant16Controller.tnawl5Plant16Controller.text,
      selectedCmdSymptomSeverityPlant16:
          plant16Controller.selectedCmdSymptomSeverityPlant16.value,
      selectedCmdInfectionSourcePlant16:
          plant16Controller.selectedCmdInfectionSourcePlant16.value,
      selectedCmdLeafSymptomLocationPlant16:
          plant16Controller.selectedCmdLeafSymptomLocationPlant16.value,
      cmdSystemicityNISControllerPlant16:
          plant16Controller.cmdSystemicityNISControllerPlant16.text,
      cmdSystemicityTNSControllerPlant16:
          plant16Controller.cmdSystemicityTNSControllerPlant16.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant16Checked:
          plant16Controller.mosaicCMDSymptomsPlant16Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant16Checked:
          plant16Controller.leafDiscortionCMDSymptomsPlant16Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant16Checked:
          plant16Controller.veinClearingCMDSymptomsPlant16Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant16Checked:
          plant16Controller.chloroticBlotchCMDSymptomsPlant16Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant16Checked:
          plant16Controller.filiformsCMDSymptomsPlant16Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant16Checked:
          plant16Controller.diebackCMDSymptomsPlant16Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant16Controller:
          plant16Controller.cmdAdditionalNotesPlant16Controller.text,
      selectedCBSDLeafSymptomSeverityPlant16:
          plant16Controller.selectedCBSDLeafSymptomSeverityPlant16.value,
      selectCBSDLeafSymptomLocationPlant16:
          plant16Controller.selectCBSDLeafSymptomLocationPlant16.value,
      selectedCBSDStemSymptomSeverityPlant16:
          plant16Controller.selectedCBSDStemSymptomSeverityPlant16.value,
      selectedCBSDRootSymptomSeverityPlant16:
          plant16Controller.selectedCBSDRootSymptomSeverityPlant16.value,
      cbsdAdditionalNotesPlant16Controller:
          plant16Controller.cbsdAdditionalNotesPlant16Controller.text,
      sbnPlant16Controller: plant16Controller.sbnPlant16Controller.text,
      msiPlant16Controller: plant16Controller.msiPlant16Controller.text,
      imagePath16: imagePickerPlant16Controller.selectedImagePlant16Path.value,

      // Plant17
      plant17Name: 'Plant17',
      selectedPlant17Cultivar: plant17Controller.selectedPlant17Cultivar.value,
      whiteflyCountChoicePlant17:
          plant17Controller.whiteflyCountChoicePlant17.value,
      tnawl1Plant17Controller: plant17Controller.tnawl1Plant17Controller.text,
      tnawl2Plant17Controller: plant17Controller.tnawl2Plant17Controller.text,
      tnawl3Plant17Controller: plant17Controller.tnawl3Plant17Controller.text,
      tnawl4Plant17Controller: plant17Controller.tnawl4Plant17Controller.text,
      tnawl5Plant17Controller: plant17Controller.tnawl5Plant17Controller.text,
      selectedCmdSymptomSeverityPlant17:
          plant17Controller.selectedCmdSymptomSeverityPlant17.value,
      selectedCmdInfectionSourcePlant17:
          plant17Controller.selectedCmdInfectionSourcePlant17.value,
      selectedCmdLeafSymptomLocationPlant17:
          plant17Controller.selectedCmdLeafSymptomLocationPlant17.value,
      cmdSystemicityNISControllerPlant17:
          plant17Controller.cmdSystemicityNISControllerPlant17.text,
      cmdSystemicityTNSControllerPlant17:
          plant17Controller.cmdSystemicityTNSControllerPlant17.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant17Checked:
          plant17Controller.mosaicCMDSymptomsPlant17Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant17Checked:
          plant17Controller.leafDiscortionCMDSymptomsPlant17Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant17Checked:
          plant17Controller.veinClearingCMDSymptomsPlant17Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant17Checked:
          plant17Controller.chloroticBlotchCMDSymptomsPlant17Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant17Checked:
          plant17Controller.filiformsCMDSymptomsPlant17Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant17Checked:
          plant17Controller.diebackCMDSymptomsPlant17Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant17Controller:
          plant17Controller.cmdAdditionalNotesPlant17Controller.text,
      selectedCBSDLeafSymptomSeverityPlant17:
          plant17Controller.selectedCBSDLeafSymptomSeverityPlant17.value,
      selectCBSDLeafSymptomLocationPlant17:
          plant17Controller.selectCBSDLeafSymptomLocationPlant17.value,
      selectedCBSDStemSymptomSeverityPlant17:
          plant17Controller.selectedCBSDStemSymptomSeverityPlant17.value,
      selectedCBSDRootSymptomSeverityPlant17:
          plant17Controller.selectedCBSDRootSymptomSeverityPlant17.value,
      cbsdAdditionalNotesPlant17Controller:
          plant17Controller.cbsdAdditionalNotesPlant17Controller.text,
      sbnPlant17Controller: plant17Controller.sbnPlant17Controller.text,
      msiPlant17Controller: plant17Controller.msiPlant17Controller.text,
      imagePath17: imagePickerPlant17Controller.selectedImagePlant17Path.value,

      // Plant18
      plant18Name: 'Plant18',
      selectedPlant18Cultivar: plant18Controller.selectedPlant18Cultivar.value,
      whiteflyCountChoicePlant18:
          plant18Controller.whiteflyCountChoicePlant18.value,
      tnawl1Plant18Controller: plant18Controller.tnawl1Plant18Controller.text,
      tnawl2Plant18Controller: plant18Controller.tnawl2Plant18Controller.text,
      tnawl3Plant18Controller: plant18Controller.tnawl3Plant18Controller.text,
      tnawl4Plant18Controller: plant18Controller.tnawl4Plant18Controller.text,
      tnawl5Plant18Controller: plant18Controller.tnawl5Plant18Controller.text,
      selectedCmdSymptomSeverityPlant18:
          plant18Controller.selectedCmdSymptomSeverityPlant18.value,
      selectedCmdInfectionSourcePlant18:
          plant18Controller.selectedCmdInfectionSourcePlant18.value,
      selectedCmdLeafSymptomLocationPlant18:
          plant18Controller.selectedCmdLeafSymptomLocationPlant18.value,
      cmdSystemicityNISControllerPlant18:
          plant18Controller.cmdSystemicityNISControllerPlant18.text,
      cmdSystemicityTNSControllerPlant18:
          plant18Controller.cmdSystemicityTNSControllerPlant18.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant18Checked:
          plant18Controller.mosaicCMDSymptomsPlant18Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant18Checked:
          plant18Controller.leafDiscortionCMDSymptomsPlant18Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant18Checked:
          plant18Controller.veinClearingCMDSymptomsPlant18Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant18Checked:
          plant18Controller.chloroticBlotchCMDSymptomsPlant18Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant18Checked:
          plant18Controller.filiformsCMDSymptomsPlant18Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant18Checked:
          plant18Controller.diebackCMDSymptomsPlant18Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant18Controller:
          plant18Controller.cmdAdditionalNotesPlant18Controller.text,
      selectedCBSDLeafSymptomSeverityPlant18:
          plant18Controller.selectedCBSDLeafSymptomSeverityPlant18.value,
      selectCBSDLeafSymptomLocationPlant18:
          plant18Controller.selectCBSDLeafSymptomLocationPlant18.value,
      selectedCBSDStemSymptomSeverityPlant18:
          plant18Controller.selectedCBSDStemSymptomSeverityPlant18.value,
      selectedCBSDRootSymptomSeverityPlant18:
          plant18Controller.selectedCBSDRootSymptomSeverityPlant18.value,
      cbsdAdditionalNotesPlant18Controller:
          plant18Controller.cbsdAdditionalNotesPlant18Controller.text,
      sbnPlant18Controller: plant18Controller.sbnPlant18Controller.text,
      msiPlant18Controller: plant18Controller.msiPlant18Controller.text,
      imagePath18: imagePickerPlant18Controller.selectedImagePlant18Path.value,

      // Plant19
      plant19Name: 'Plant19',
      selectedPlant19Cultivar: plant19Controller.selectedPlant19Cultivar.value,
      whiteflyCountChoicePlant19:
          plant19Controller.whiteflyCountChoicePlant19.value,
      tnawl1Plant19Controller: plant19Controller.tnawl1Plant19Controller.text,
      tnawl2Plant19Controller: plant19Controller.tnawl2Plant19Controller.text,
      tnawl3Plant19Controller: plant19Controller.tnawl3Plant19Controller.text,
      tnawl4Plant19Controller: plant19Controller.tnawl4Plant19Controller.text,
      tnawl5Plant19Controller: plant19Controller.tnawl5Plant19Controller.text,
      selectedCmdSymptomSeverityPlant19:
          plant19Controller.selectedCmdSymptomSeverityPlant19.value,
      selectedCmdInfectionSourcePlant19:
          plant19Controller.selectedCmdInfectionSourcePlant19.value,
      selectedCmdLeafSymptomLocationPlant19:
          plant19Controller.selectedCmdLeafSymptomLocationPlant19.value,
      cmdSystemicityNISControllerPlant19:
          plant19Controller.cmdSystemicityNISControllerPlant19.text,
      cmdSystemicityTNSControllerPlant19:
          plant19Controller.cmdSystemicityTNSControllerPlant19.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant19Checked:
          plant19Controller.mosaicCMDSymptomsPlant19Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant19Checked:
          plant19Controller.leafDiscortionCMDSymptomsPlant19Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant19Checked:
          plant19Controller.veinClearingCMDSymptomsPlant19Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant19Checked:
          plant19Controller.chloroticBlotchCMDSymptomsPlant19Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant19Checked:
          plant19Controller.filiformsCMDSymptomsPlant19Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant19Checked:
          plant19Controller.diebackCMDSymptomsPlant19Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant19Controller:
          plant19Controller.cmdAdditionalNotesPlant19Controller.text,
      selectedCBSDLeafSymptomSeverityPlant19:
          plant19Controller.selectedCBSDLeafSymptomSeverityPlant19.value,
      selectCBSDLeafSymptomLocationPlant19:
          plant19Controller.selectCBSDLeafSymptomLocationPlant19.value,
      selectedCBSDStemSymptomSeverityPlant19:
          plant19Controller.selectedCBSDStemSymptomSeverityPlant19.value,
      selectedCBSDRootSymptomSeverityPlant19:
          plant19Controller.selectedCBSDRootSymptomSeverityPlant19.value,
      cbsdAdditionalNotesPlant19Controller:
          plant19Controller.cbsdAdditionalNotesPlant19Controller.text,
      sbnPlant19Controller: plant19Controller.sbnPlant19Controller.text,
      msiPlant19Controller: plant19Controller.msiPlant19Controller.text,
      imagePath19: imagePickerPlant19Controller.selectedImagePlant19Path.value,

      // Plant20
      plant20Name: 'Plant20',
      selectedPlant20Cultivar: plant20Controller.selectedPlant20Cultivar.value,
      whiteflyCountChoicePlant20:
          plant20Controller.whiteflyCountChoicePlant20.value,
      tnawl1Plant20Controller: plant20Controller.tnawl1Plant20Controller.text,
      tnawl2Plant20Controller: plant20Controller.tnawl2Plant20Controller.text,
      tnawl3Plant20Controller: plant20Controller.tnawl3Plant20Controller.text,
      tnawl4Plant20Controller: plant20Controller.tnawl4Plant20Controller.text,
      tnawl5Plant20Controller: plant20Controller.tnawl5Plant20Controller.text,
      selectedCmdSymptomSeverityPlant20:
          plant20Controller.selectedCmdSymptomSeverityPlant20.value,
      selectedCmdInfectionSourcePlant20:
          plant20Controller.selectedCmdInfectionSourcePlant20.value,
      selectedCmdLeafSymptomLocationPlant20:
          plant20Controller.selectedCmdLeafSymptomLocationPlant20.value,
      cmdSystemicityNISControllerPlant20:
          plant20Controller.cmdSystemicityNISControllerPlant20.text,
      cmdSystemicityTNSControllerPlant20:
          plant20Controller.cmdSystemicityTNSControllerPlant20.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant20Checked:
          plant20Controller.mosaicCMDSymptomsPlant20Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant20Checked:
          plant20Controller.leafDiscortionCMDSymptomsPlant20Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant20Checked:
          plant20Controller.veinClearingCMDSymptomsPlant20Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant20Checked:
          plant20Controller.chloroticBlotchCMDSymptomsPlant20Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant20Checked:
          plant20Controller.filiformsCMDSymptomsPlant20Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant20Checked:
          plant20Controller.diebackCMDSymptomsPlant20Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant20Controller:
          plant20Controller.cmdAdditionalNotesPlant20Controller.text,
      selectedCBSDLeafSymptomSeverityPlant20:
          plant20Controller.selectedCBSDLeafSymptomSeverityPlant20.value,
      selectCBSDLeafSymptomLocationPlant20:
          plant20Controller.selectCBSDLeafSymptomLocationPlant20.value,
      selectedCBSDStemSymptomSeverityPlant20:
          plant20Controller.selectedCBSDStemSymptomSeverityPlant20.value,
      selectedCBSDRootSymptomSeverityPlant20:
          plant20Controller.selectedCBSDRootSymptomSeverityPlant20.value,
      cbsdAdditionalNotesPlant20Controller:
          plant20Controller.cbsdAdditionalNotesPlant20Controller.text,
      sbnPlant20Controller: plant20Controller.sbnPlant20Controller.text,
      msiPlant20Controller: plant20Controller.msiPlant20Controller.text,
      imagePath20: imagePickerPlant20Controller.selectedImagePlant20Path.value,

      // Plant21
      plant21Name: 'Plant21',
      selectedPlant21Cultivar: plant21Controller.selectedPlant21Cultivar.value,
      whiteflyCountChoicePlant21:
          plant21Controller.whiteflyCountChoicePlant21.value,
      tnawl1Plant21Controller: plant21Controller.tnawl1Plant21Controller.text,
      tnawl2Plant21Controller: plant21Controller.tnawl2Plant21Controller.text,
      tnawl3Plant21Controller: plant21Controller.tnawl3Plant21Controller.text,
      tnawl4Plant21Controller: plant21Controller.tnawl4Plant21Controller.text,
      tnawl5Plant21Controller: plant21Controller.tnawl5Plant21Controller.text,
      selectedCmdSymptomSeverityPlant21:
          plant21Controller.selectedCmdSymptomSeverityPlant21.value,
      selectedCmdInfectionSourcePlant21:
          plant21Controller.selectedCmdInfectionSourcePlant21.value,
      selectedCmdLeafSymptomLocationPlant21:
          plant21Controller.selectedCmdLeafSymptomLocationPlant21.value,
      cmdSystemicityNISControllerPlant21:
          plant21Controller.cmdSystemicityNISControllerPlant21.text,
      cmdSystemicityTNSControllerPlant21:
          plant21Controller.cmdSystemicityTNSControllerPlant21.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant21Checked:
          plant21Controller.mosaicCMDSymptomsPlant21Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant21Checked:
          plant21Controller.leafDiscortionCMDSymptomsPlant21Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant21Checked:
          plant21Controller.veinClearingCMDSymptomsPlant21Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant21Checked:
          plant21Controller.chloroticBlotchCMDSymptomsPlant21Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant21Checked:
          plant21Controller.filiformsCMDSymptomsPlant21Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant21Checked:
          plant21Controller.diebackCMDSymptomsPlant21Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant21Controller:
          plant21Controller.cmdAdditionalNotesPlant21Controller.text,
      selectedCBSDLeafSymptomSeverityPlant21:
          plant21Controller.selectedCBSDLeafSymptomSeverityPlant21.value,
      selectCBSDLeafSymptomLocationPlant21:
          plant21Controller.selectCBSDLeafSymptomLocationPlant21.value,
      selectedCBSDStemSymptomSeverityPlant21:
          plant21Controller.selectedCBSDStemSymptomSeverityPlant21.value,
      selectedCBSDRootSymptomSeverityPlant21:
          plant21Controller.selectedCBSDRootSymptomSeverityPlant21.value,
      cbsdAdditionalNotesPlant21Controller:
          plant21Controller.cbsdAdditionalNotesPlant21Controller.text,
      sbnPlant21Controller: plant21Controller.sbnPlant21Controller.text,
      msiPlant21Controller: plant21Controller.msiPlant21Controller.text,
      imagePath21: imagePickerPlant21Controller.selectedImagePlant21Path.value,

      // Plant22
      plant22Name: 'Plant22',
      selectedPlant22Cultivar: plant22Controller.selectedPlant22Cultivar.value,
      whiteflyCountChoicePlant22:
          plant22Controller.whiteflyCountChoicePlant22.value,
      tnawl1Plant22Controller: plant22Controller.tnawl1Plant22Controller.text,
      tnawl2Plant22Controller: plant22Controller.tnawl2Plant22Controller.text,
      tnawl3Plant22Controller: plant22Controller.tnawl3Plant22Controller.text,
      tnawl4Plant22Controller: plant22Controller.tnawl4Plant22Controller.text,
      tnawl5Plant22Controller: plant22Controller.tnawl5Plant22Controller.text,
      selectedCmdSymptomSeverityPlant22:
          plant22Controller.selectedCmdSymptomSeverityPlant22.value,
      selectedCmdInfectionSourcePlant22:
          plant22Controller.selectedCmdInfectionSourcePlant22.value,
      selectedCmdLeafSymptomLocationPlant22:
          plant22Controller.selectedCmdLeafSymptomLocationPlant22.value,
      cmdSystemicityNISControllerPlant22:
          plant22Controller.cmdSystemicityNISControllerPlant22.text,
      cmdSystemicityTNSControllerPlant22:
          plant22Controller.cmdSystemicityTNSControllerPlant22.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant22Checked:
          plant22Controller.mosaicCMDSymptomsPlant22Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant22Checked:
          plant22Controller.leafDiscortionCMDSymptomsPlant22Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant22Checked:
          plant22Controller.veinClearingCMDSymptomsPlant22Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant22Checked:
          plant22Controller.chloroticBlotchCMDSymptomsPlant22Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant22Checked:
          plant22Controller.filiformsCMDSymptomsPlant22Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant22Checked:
          plant22Controller.diebackCMDSymptomsPlant22Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant22Controller:
          plant22Controller.cmdAdditionalNotesPlant22Controller.text,
      selectedCBSDLeafSymptomSeverityPlant22:
          plant22Controller.selectedCBSDLeafSymptomSeverityPlant22.value,
      selectCBSDLeafSymptomLocationPlant22:
          plant22Controller.selectCBSDLeafSymptomLocationPlant22.value,
      selectedCBSDStemSymptomSeverityPlant22:
          plant22Controller.selectedCBSDStemSymptomSeverityPlant22.value,
      selectedCBSDRootSymptomSeverityPlant22:
          plant22Controller.selectedCBSDRootSymptomSeverityPlant22.value,
      cbsdAdditionalNotesPlant22Controller:
          plant22Controller.cbsdAdditionalNotesPlant22Controller.text,
      sbnPlant22Controller: plant22Controller.sbnPlant22Controller.text,
      msiPlant22Controller: plant22Controller.msiPlant22Controller.text,
      imagePath22: imagePickerPlant22Controller.selectedImagePlant22Path.value,

      // Plant23
      plant23Name: 'Plant23',
      selectedPlant23Cultivar: plant23Controller.selectedPlant23Cultivar.value,
      whiteflyCountChoicePlant23:
          plant23Controller.whiteflyCountChoicePlant23.value,
      tnawl1Plant23Controller: plant23Controller.tnawl1Plant23Controller.text,
      tnawl2Plant23Controller: plant23Controller.tnawl2Plant23Controller.text,
      tnawl3Plant23Controller: plant23Controller.tnawl3Plant23Controller.text,
      tnawl4Plant23Controller: plant23Controller.tnawl4Plant23Controller.text,
      tnawl5Plant23Controller: plant23Controller.tnawl5Plant23Controller.text,
      selectedCmdSymptomSeverityPlant23:
          plant23Controller.selectedCmdSymptomSeverityPlant23.value,
      selectedCmdInfectionSourcePlant23:
          plant23Controller.selectedCmdInfectionSourcePlant23.value,
      selectedCmdLeafSymptomLocationPlant23:
          plant23Controller.selectedCmdLeafSymptomLocationPlant23.value,
      cmdSystemicityNISControllerPlant23:
          plant23Controller.cmdSystemicityNISControllerPlant23.text,
      cmdSystemicityTNSControllerPlant23:
          plant23Controller.cmdSystemicityTNSControllerPlant23.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant23Checked:
          plant23Controller.mosaicCMDSymptomsPlant23Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant23Checked:
          plant23Controller.leafDiscortionCMDSymptomsPlant23Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant23Checked:
          plant23Controller.veinClearingCMDSymptomsPlant23Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant23Checked:
          plant23Controller.chloroticBlotchCMDSymptomsPlant23Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant23Checked:
          plant23Controller.filiformsCMDSymptomsPlant23Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant23Checked:
          plant23Controller.diebackCMDSymptomsPlant23Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant23Controller:
          plant23Controller.cmdAdditionalNotesPlant23Controller.text,
      selectedCBSDLeafSymptomSeverityPlant23:
          plant23Controller.selectedCBSDLeafSymptomSeverityPlant23.value,
      selectCBSDLeafSymptomLocationPlant23:
          plant23Controller.selectCBSDLeafSymptomLocationPlant23.value,
      selectedCBSDStemSymptomSeverityPlant23:
          plant23Controller.selectedCBSDStemSymptomSeverityPlant23.value,
      selectedCBSDRootSymptomSeverityPlant23:
          plant23Controller.selectedCBSDRootSymptomSeverityPlant23.value,
      cbsdAdditionalNotesPlant23Controller:
          plant23Controller.cbsdAdditionalNotesPlant23Controller.text,
      sbnPlant23Controller: plant23Controller.sbnPlant23Controller.text,
      msiPlant23Controller: plant23Controller.msiPlant23Controller.text,
      imagePath23: imagePickerPlant23Controller.selectedImagePlant23Path.value,

      // Plant24
      plant24Name: 'Plant24',
      selectedPlant24Cultivar: plant24Controller.selectedPlant24Cultivar.value,
      whiteflyCountChoicePlant24:
          plant24Controller.whiteflyCountChoicePlant24.value,
      tnawl1Plant24Controller: plant24Controller.tnawl1Plant24Controller.text,
      tnawl2Plant24Controller: plant24Controller.tnawl2Plant24Controller.text,
      tnawl3Plant24Controller: plant24Controller.tnawl3Plant24Controller.text,
      tnawl4Plant24Controller: plant24Controller.tnawl4Plant24Controller.text,
      tnawl5Plant24Controller: plant24Controller.tnawl5Plant24Controller.text,
      selectedCmdSymptomSeverityPlant24:
          plant24Controller.selectedCmdSymptomSeverityPlant24.value,
      selectedCmdInfectionSourcePlant24:
          plant24Controller.selectedCmdInfectionSourcePlant24.value,
      selectedCmdLeafSymptomLocationPlant24:
          plant24Controller.selectedCmdLeafSymptomLocationPlant24.value,
      cmdSystemicityNISControllerPlant24:
          plant24Controller.cmdSystemicityNISControllerPlant24.text,
      cmdSystemicityTNSControllerPlant24:
          plant24Controller.cmdSystemicityTNSControllerPlant24.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant24Checked:
          plant24Controller.mosaicCMDSymptomsPlant24Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant24Checked:
          plant24Controller.leafDiscortionCMDSymptomsPlant24Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant24Checked:
          plant24Controller.veinClearingCMDSymptomsPlant24Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant24Checked:
          plant24Controller.chloroticBlotchCMDSymptomsPlant24Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant24Checked:
          plant24Controller.filiformsCMDSymptomsPlant24Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant24Checked:
          plant24Controller.diebackCMDSymptomsPlant24Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant24Controller:
          plant24Controller.cmdAdditionalNotesPlant24Controller.text,
      selectedCBSDLeafSymptomSeverityPlant24:
          plant24Controller.selectedCBSDLeafSymptomSeverityPlant24.value,
      selectCBSDLeafSymptomLocationPlant24:
          plant24Controller.selectCBSDLeafSymptomLocationPlant24.value,
      selectedCBSDStemSymptomSeverityPlant24:
          plant24Controller.selectedCBSDStemSymptomSeverityPlant24.value,
      selectedCBSDRootSymptomSeverityPlant24:
          plant24Controller.selectedCBSDRootSymptomSeverityPlant24.value,
      cbsdAdditionalNotesPlant24Controller:
          plant24Controller.cbsdAdditionalNotesPlant24Controller.text,
      sbnPlant24Controller: plant24Controller.sbnPlant24Controller.text,
      msiPlant24Controller: plant24Controller.msiPlant24Controller.text,
      imagePath24: imagePickerPlant24Controller.selectedImagePlant24Path.value,

      // Plant25
      plant25Name: 'Plant25',
      selectedPlant25Cultivar: plant25Controller.selectedPlant25Cultivar.value,
      whiteflyCountChoicePlant25:
          plant25Controller.whiteflyCountChoicePlant25.value,
      tnawl1Plant25Controller: plant25Controller.tnawl1Plant25Controller.text,
      tnawl2Plant25Controller: plant25Controller.tnawl2Plant25Controller.text,
      tnawl3Plant25Controller: plant25Controller.tnawl3Plant25Controller.text,
      tnawl4Plant25Controller: plant25Controller.tnawl4Plant25Controller.text,
      tnawl5Plant25Controller: plant25Controller.tnawl5Plant25Controller.text,
      selectedCmdSymptomSeverityPlant25:
          plant25Controller.selectedCmdSymptomSeverityPlant25.value,
      selectedCmdInfectionSourcePlant25:
          plant25Controller.selectedCmdInfectionSourcePlant25.value,
      selectedCmdLeafSymptomLocationPlant25:
          plant25Controller.selectedCmdLeafSymptomLocationPlant25.value,
      cmdSystemicityNISControllerPlant25:
          plant25Controller.cmdSystemicityNISControllerPlant25.text,
      cmdSystemicityTNSControllerPlant25:
          plant25Controller.cmdSystemicityTNSControllerPlant25.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant25Checked:
          plant25Controller.mosaicCMDSymptomsPlant25Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant25Checked:
          plant25Controller.leafDiscortionCMDSymptomsPlant25Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant25Checked:
          plant25Controller.veinClearingCMDSymptomsPlant25Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant25Checked:
          plant25Controller.chloroticBlotchCMDSymptomsPlant25Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant25Checked:
          plant25Controller.filiformsCMDSymptomsPlant25Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant25Checked:
          plant25Controller.diebackCMDSymptomsPlant25Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant25Controller:
          plant25Controller.cmdAdditionalNotesPlant25Controller.text,
      selectedCBSDLeafSymptomSeverityPlant25:
          plant25Controller.selectedCBSDLeafSymptomSeverityPlant25.value,
      selectCBSDLeafSymptomLocationPlant25:
          plant25Controller.selectCBSDLeafSymptomLocationPlant25.value,
      selectedCBSDStemSymptomSeverityPlant25:
          plant25Controller.selectedCBSDStemSymptomSeverityPlant25.value,
      selectedCBSDRootSymptomSeverityPlant25:
          plant25Controller.selectedCBSDRootSymptomSeverityPlant25.value,
      cbsdAdditionalNotesPlant25Controller:
          plant25Controller.cbsdAdditionalNotesPlant25Controller.text,
      sbnPlant25Controller: plant25Controller.sbnPlant25Controller.text,
      msiPlant25Controller: plant25Controller.msiPlant25Controller.text,
      imagePath25: imagePickerPlant25Controller.selectedImagePlant25Path.value,

      // Plant26
      plant26Name: 'Plant26',
      selectedPlant26Cultivar: plant26Controller.selectedPlant26Cultivar.value,
      whiteflyCountChoicePlant26:
          plant26Controller.whiteflyCountChoicePlant26.value,
      tnawl1Plant26Controller: plant26Controller.tnawl1Plant26Controller.text,
      tnawl2Plant26Controller: plant26Controller.tnawl2Plant26Controller.text,
      tnawl3Plant26Controller: plant26Controller.tnawl3Plant26Controller.text,
      tnawl4Plant26Controller: plant26Controller.tnawl4Plant26Controller.text,
      tnawl5Plant26Controller: plant26Controller.tnawl5Plant26Controller.text,
      selectedCmdSymptomSeverityPlant26:
          plant26Controller.selectedCmdSymptomSeverityPlant26.value,
      selectedCmdInfectionSourcePlant26:
          plant26Controller.selectedCmdInfectionSourcePlant26.value,
      selectedCmdLeafSymptomLocationPlant26:
          plant26Controller.selectedCmdLeafSymptomLocationPlant26.value,
      cmdSystemicityNISControllerPlant26:
          plant26Controller.cmdSystemicityNISControllerPlant26.text,
      cmdSystemicityTNSControllerPlant26:
          plant26Controller.cmdSystemicityTNSControllerPlant26.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant26Checked:
          plant26Controller.mosaicCMDSymptomsPlant26Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant26Checked:
          plant26Controller.leafDiscortionCMDSymptomsPlant26Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant26Checked:
          plant26Controller.veinClearingCMDSymptomsPlant26Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant26Checked:
          plant26Controller.chloroticBlotchCMDSymptomsPlant26Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant26Checked:
          plant26Controller.filiformsCMDSymptomsPlant26Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant26Checked:
          plant26Controller.diebackCMDSymptomsPlant26Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant26Controller:
          plant26Controller.cmdAdditionalNotesPlant26Controller.text,
      selectedCBSDLeafSymptomSeverityPlant26:
          plant26Controller.selectedCBSDLeafSymptomSeverityPlant26.value,
      selectCBSDLeafSymptomLocationPlant26:
          plant26Controller.selectCBSDLeafSymptomLocationPlant26.value,
      selectedCBSDStemSymptomSeverityPlant26:
          plant26Controller.selectedCBSDStemSymptomSeverityPlant26.value,
      selectedCBSDRootSymptomSeverityPlant26:
          plant26Controller.selectedCBSDRootSymptomSeverityPlant26.value,
      cbsdAdditionalNotesPlant26Controller:
          plant26Controller.cbsdAdditionalNotesPlant26Controller.text,
      sbnPlant26Controller: plant26Controller.sbnPlant26Controller.text,
      msiPlant26Controller: plant26Controller.msiPlant26Controller.text,
      imagePath26: imagePickerPlant26Controller.selectedImagePlant26Path.value,

      // Plant27
      plant27Name: 'Plant27',
      selectedPlant27Cultivar: plant27Controller.selectedPlant27Cultivar.value,
      whiteflyCountChoicePlant27:
          plant27Controller.whiteflyCountChoicePlant27.value,
      tnawl1Plant27Controller: plant27Controller.tnawl1Plant27Controller.text,
      tnawl2Plant27Controller: plant27Controller.tnawl2Plant27Controller.text,
      tnawl3Plant27Controller: plant27Controller.tnawl3Plant27Controller.text,
      tnawl4Plant27Controller: plant27Controller.tnawl4Plant27Controller.text,
      tnawl5Plant27Controller: plant27Controller.tnawl5Plant27Controller.text,
      selectedCmdSymptomSeverityPlant27:
          plant27Controller.selectedCmdSymptomSeverityPlant27.value,
      selectedCmdInfectionSourcePlant27:
          plant27Controller.selectedCmdInfectionSourcePlant27.value,
      selectedCmdLeafSymptomLocationPlant27:
          plant27Controller.selectedCmdLeafSymptomLocationPlant27.value,
      cmdSystemicityNISControllerPlant27:
          plant27Controller.cmdSystemicityNISControllerPlant27.text,
      cmdSystemicityTNSControllerPlant27:
          plant27Controller.cmdSystemicityTNSControllerPlant27.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant27Checked:
          plant27Controller.mosaicCMDSymptomsPlant27Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant27Checked:
          plant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant27Checked:
          plant27Controller.veinClearingCMDSymptomsPlant27Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant27Checked:
          plant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant27Checked:
          plant27Controller.filiformsCMDSymptomsPlant27Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant27Checked:
          plant27Controller.diebackCMDSymptomsPlant27Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant27Controller:
          plant27Controller.cmdAdditionalNotesPlant27Controller.text,
      selectedCBSDLeafSymptomSeverityPlant27:
          plant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value,
      selectCBSDLeafSymptomLocationPlant27:
          plant27Controller.selectCBSDLeafSymptomLocationPlant27.value,
      selectedCBSDStemSymptomSeverityPlant27:
          plant27Controller.selectedCBSDStemSymptomSeverityPlant27.value,
      selectedCBSDRootSymptomSeverityPlant27:
          plant27Controller.selectedCBSDRootSymptomSeverityPlant27.value,
      cbsdAdditionalNotesPlant27Controller:
          plant27Controller.cbsdAdditionalNotesPlant27Controller.text,
      sbnPlant27Controller: plant27Controller.sbnPlant27Controller.text,
      msiPlant27Controller: plant27Controller.msiPlant27Controller.text,
      imagePath27: imagePickerPlant27Controller.selectedImagePlant27Path.value,

      // Plant28
      plant28Name: 'Plant28',
      selectedPlant28Cultivar: plant28Controller.selectedPlant28Cultivar.value,
      whiteflyCountChoicePlant28:
          plant28Controller.whiteflyCountChoicePlant28.value,
      tnawl1Plant28Controller: plant28Controller.tnawl1Plant28Controller.text,
      tnawl2Plant28Controller: plant28Controller.tnawl2Plant28Controller.text,
      tnawl3Plant28Controller: plant28Controller.tnawl3Plant28Controller.text,
      tnawl4Plant28Controller: plant28Controller.tnawl4Plant28Controller.text,
      tnawl5Plant28Controller: plant28Controller.tnawl5Plant28Controller.text,
      selectedCmdSymptomSeverityPlant28:
          plant28Controller.selectedCmdSymptomSeverityPlant28.value,
      selectedCmdInfectionSourcePlant28:
          plant28Controller.selectedCmdInfectionSourcePlant28.value,
      selectedCmdLeafSymptomLocationPlant28:
          plant28Controller.selectedCmdLeafSymptomLocationPlant28.value,
      cmdSystemicityNISControllerPlant28:
          plant28Controller.cmdSystemicityNISControllerPlant28.text,
      cmdSystemicityTNSControllerPlant28:
          plant28Controller.cmdSystemicityTNSControllerPlant28.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant28Checked:
          plant28Controller.mosaicCMDSymptomsPlant28Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant28Checked:
          plant28Controller.leafDiscortionCMDSymptomsPlant28Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant28Checked:
          plant28Controller.veinClearingCMDSymptomsPlant28Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant28Checked:
          plant28Controller.chloroticBlotchCMDSymptomsPlant28Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant28Checked:
          plant28Controller.filiformsCMDSymptomsPlant28Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant28Checked:
          plant28Controller.diebackCMDSymptomsPlant28Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant28Controller:
          plant28Controller.cmdAdditionalNotesPlant28Controller.text,
      selectedCBSDLeafSymptomSeverityPlant28:
          plant28Controller.selectedCBSDLeafSymptomSeverityPlant28.value,
      selectCBSDLeafSymptomLocationPlant28:
          plant28Controller.selectCBSDLeafSymptomLocationPlant28.value,
      selectedCBSDStemSymptomSeverityPlant28:
          plant28Controller.selectedCBSDStemSymptomSeverityPlant28.value,
      selectedCBSDRootSymptomSeverityPlant28:
          plant28Controller.selectedCBSDRootSymptomSeverityPlant28.value,
      cbsdAdditionalNotesPlant28Controller:
          plant28Controller.cbsdAdditionalNotesPlant28Controller.text,
      sbnPlant28Controller: plant28Controller.sbnPlant28Controller.text,
      msiPlant28Controller: plant28Controller.msiPlant28Controller.text,
      imagePath28: imagePickerPlant28Controller.selectedImagePlant28Path.value,

      // Plant29
      plant29Name: 'Plant29',
      selectedPlant29Cultivar: plant29Controller.selectedPlant29Cultivar.value,
      whiteflyCountChoicePlant29:
          plant29Controller.whiteflyCountChoicePlant29.value,
      tnawl1Plant29Controller: plant29Controller.tnawl1Plant29Controller.text,
      tnawl2Plant29Controller: plant29Controller.tnawl2Plant29Controller.text,
      tnawl3Plant29Controller: plant29Controller.tnawl3Plant29Controller.text,
      tnawl4Plant29Controller: plant29Controller.tnawl4Plant29Controller.text,
      tnawl5Plant29Controller: plant29Controller.tnawl5Plant29Controller.text,
      selectedCmdSymptomSeverityPlant29:
          plant29Controller.selectedCmdSymptomSeverityPlant29.value,
      selectedCmdInfectionSourcePlant29:
          plant29Controller.selectedCmdInfectionSourcePlant29.value,
      selectedCmdLeafSymptomLocationPlant29:
          plant29Controller.selectedCmdLeafSymptomLocationPlant29.value,
      cmdSystemicityNISControllerPlant29:
          plant29Controller.cmdSystemicityNISControllerPlant29.text,
      cmdSystemicityTNSControllerPlant29:
          plant29Controller.cmdSystemicityTNSControllerPlant29.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant29Checked:
          plant29Controller.mosaicCMDSymptomsPlant29Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant29Checked:
          plant29Controller.leafDiscortionCMDSymptomsPlant29Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant29Checked:
          plant29Controller.veinClearingCMDSymptomsPlant29Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant29Checked:
          plant29Controller.chloroticBlotchCMDSymptomsPlant29Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant29Checked:
          plant29Controller.filiformsCMDSymptomsPlant29Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant29Checked:
          plant29Controller.diebackCMDSymptomsPlant29Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant29Controller:
          plant29Controller.cmdAdditionalNotesPlant29Controller.text,
      selectedCBSDLeafSymptomSeverityPlant29:
          plant29Controller.selectedCBSDLeafSymptomSeverityPlant29.value,
      selectCBSDLeafSymptomLocationPlant29:
          plant29Controller.selectCBSDLeafSymptomLocationPlant29.value,
      selectedCBSDStemSymptomSeverityPlant29:
          plant29Controller.selectedCBSDStemSymptomSeverityPlant29.value,
      selectedCBSDRootSymptomSeverityPlant29:
          plant29Controller.selectedCBSDRootSymptomSeverityPlant29.value,
      cbsdAdditionalNotesPlant29Controller:
          plant29Controller.cbsdAdditionalNotesPlant29Controller.text,
      sbnPlant29Controller: plant29Controller.sbnPlant29Controller.text,
      msiPlant29Controller: plant29Controller.msiPlant29Controller.text,
      imagePath29: imagePickerPlant29Controller.selectedImagePlant29Path.value,

      // Plant30
      plant30Name: 'Plant30',
      selectedPlant30Cultivar: plant30Controller.selectedPlant30Cultivar.value,
      whiteflyCountChoicePlant30:
          plant30Controller.whiteflyCountChoicePlant30.value,
      tnawl1Plant30Controller: plant30Controller.tnawl1Plant30Controller.text,
      tnawl2Plant30Controller: plant30Controller.tnawl2Plant30Controller.text,
      tnawl3Plant30Controller: plant30Controller.tnawl3Plant30Controller.text,
      tnawl4Plant30Controller: plant30Controller.tnawl4Plant30Controller.text,
      tnawl5Plant30Controller: plant30Controller.tnawl5Plant30Controller.text,
      selectedCmdSymptomSeverityPlant30:
          plant30Controller.selectedCmdSymptomSeverityPlant30.value,
      selectedCmdInfectionSourcePlant30:
          plant30Controller.selectedCmdInfectionSourcePlant30.value,
      selectedCmdLeafSymptomLocationPlant30:
          plant30Controller.selectedCmdLeafSymptomLocationPlant30.value,
      cmdSystemicityNISControllerPlant30:
          plant30Controller.cmdSystemicityNISControllerPlant30.text,
      cmdSystemicityTNSControllerPlant30:
          plant30Controller.cmdSystemicityTNSControllerPlant30.text,

      // Conversion des booléens en int
      mosaicCMDSymptomsPlant30Checked:
          plant30Controller.mosaicCMDSymptomsPlant30Checked.value
              ? 'true'
              : 'false',
      leafDiscortionCMDSymptomsPlant30Checked:
          plant30Controller.leafDiscortionCMDSymptomsPlant30Checked.value
              ? 'true'
              : 'false',
      veinClearingCMDSymptomsPlant30Checked:
          plant30Controller.veinClearingCMDSymptomsPlant30Checked.value
              ? 'true'
              : 'false',
      chloroticBlotchCMDSymptomsPlant30Checked:
          plant30Controller.chloroticBlotchCMDSymptomsPlant30Checked.value
              ? 'true'
              : 'false',
      filiformsCMDSymptomsPlant30Checked:
          plant30Controller.filiformsCMDSymptomsPlant30Checked.value
              ? 'true'
              : 'false',
      diebackCMDSymptomsPlant30Checked:
          plant30Controller.diebackCMDSymptomsPlant30Checked.value
              ? 'true'
              : 'false',

      cmdAdditionalNotesPlant30Controller:
          plant30Controller.cmdAdditionalNotesPlant30Controller.text,
      selectedCBSDLeafSymptomSeverityPlant30:
          plant30Controller.selectedCBSDLeafSymptomSeverityPlant30.value,
      selectCBSDLeafSymptomLocationPlant30:
          plant30Controller.selectCBSDLeafSymptomLocationPlant30.value,
      selectedCBSDStemSymptomSeverityPlant30:
          plant30Controller.selectedCBSDStemSymptomSeverityPlant30.value,
      selectedCBSDRootSymptomSeverityPlant30:
          plant30Controller.selectedCBSDRootSymptomSeverityPlant30.value,
      cbsdAdditionalNotesPlant30Controller:
          plant30Controller.cbsdAdditionalNotesPlant30Controller.text,
      sbnPlant30Controller: plant30Controller.sbnPlant30Controller.text,
      msiPlant30Controller: plant30Controller.msiPlant30Controller.text,
      imagePath30: imagePickerPlant30Controller.selectedImagePlant30Path.value,
    );

    print('****************************************');
    print('pendant la creation de l\'objet');
    print('****************************************');
    // Ajouter à la base de données via le SurveyController
    addSurvey(newSurvey).then((_) {
      Get.snackbar(
        'Succès',
        'Formulaire soumis avec succès !',
        snackPosition:
            SnackPosition.BOTTOM, // Optionnel : Afficher la notification en bas
        backgroundColor: Colors.green.withOpacity(0.8),
        colorText: Colors.white,
      );

      // Réinitialiser les champs après soumission
      clearAllFields();
      print('****************************************');
      print('Formulaire soumis avec succès !');
      print('****************************************');

      print("Redirection vers HOME...");
      // Get.toNamed(Routes.HOME);
      Get.delete<SurveyController>();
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

// void submitFormNew() {
//   SurveyFormModel newSurveyCassava = SurveyFormModel(
//     cropId: generalInformationController.crop_id ?? 1, // fallback à 1
//     diseaseId: generalInformationController.disease_id ?? 1, // fallback à 1
//     fieldID: generalInformationController.fnController.text,
//     lfssController: generalInformationController.lfssController.text,
//     lfsfController: generalInformationController.lfsfController.text,
//     formattedDatePage1: generalInformationController.formattedDatePage1,
//     formattedTime: generalInformationController.formattedTime,
//     spaGPSAutoController: generalInformationController.spaGPSAutoController.value,
//     latGPSAutoController: generalInformationController.latGPSAutoController.value,
//     longGPSAutoController: generalInformationController.longGPSAutoController.value,
//     altPSAutoController: generalInformationController.altGPSAutoController.value,
//     preGPSAutoController: generalInformationController.accGPSAutoController.value,
//     selectedOptionNorthSouth: generalInformationController.selectedOptionNorthSouth.value,
//     dlaController: generalInformationController.dlaController.text,
//     selectedOptionEastWest: generalInformationController.selectedOptionEastWest.value,
//     dloController: generalInformationController.dloController.text,
//     dtslfsController: generalInformationController.dtslfsController.text,

//     // Plant
//     plantName: plant1Controller.selectedPlant1Cultivar.value,

//     // Plant Attribute
//     plantAttrColumnName: 'whitefly_count_choice',
//     plantAttrColumnValue: plant1Controller.whiteflyCountChoicePlant1.value,
//     plantAttrColumnType: 'String',
//   );

//   // Appel à la fonction pour insérer les données
//   // insertTablesDataSurvey(newSurveyCassava);
// }

  void clearAllFields() {
    // Placez ici tout le code ci-dessus
    // Clear tous les champs liés à generalInformationController
    generalInformationController.lfssController.clear();
    generalInformationController.lfsfController.clear();
    generalInformationController.fnController.clear();
    generalInformationController.scController.clear();
    generalInformationController.spaGPSAutoController.value = '';
    generalInformationController.latGPSAutoController.value = '';
    generalInformationController.longGPSAutoController.value = '';
    generalInformationController.spaGPSAutoController.value = '';
    generalInformationController.dlaController.clear();
    generalInformationController.dloController.clear();
    generalInformationController.falGPSController.clear();
    generalInformationController.dtslfsController.clear();
    generalInformationController.ncfpslfsController.clear();
    generalInformationController.cropAgeController.clear();
    generalInformationController.dCulController.clear();
    generalInformationController.sdCulController.clear();
    generalInformationController.thdCulController.clear();
    generalInformationController.novController.clear();
    generalInformationController.afsController.clear();
    generalInformationController.ninterfieldController.clear();
// Clear les champs sélectionnés (réinitialisation des valeurs sélectionnées)
    generalInformationController.selectedOptionNorthSouth.value = null;
    generalInformationController.selectedOptionEastWest.value = null;
    generalInformationController.selectedFieldAreaUnit.value = '';
    generalInformationController.selectedFieldPlantingType.value = '';

//Plant1
// Clear tous les champs liés à plant1Controller
    plant1Controller.tnawl1Plant1Controller.clear();
    plant1Controller.tnawl2Plant1Controller.clear();
    plant1Controller.tnawl3Plant1Controller.clear();
    plant1Controller.tnawl4Plant1Controller.clear();
    plant1Controller.tnawl5Plant1Controller.clear();
    plant1Controller.cmdSystemicityNISControllerPlant1.clear();
    plant1Controller.cmdSystemicityTNSControllerPlant1.clear();
    plant1Controller.cmdAdditionalNotesPlant1Controller.clear();
    plant1Controller.cbsdAdditionalNotesPlant1Controller.clear();
    plant1Controller.sbnPlant1Controller.clear();
    plant1Controller.msiPlant1Controller.clear();
    plant1Controller.selectedPlant1Cultivar.value = '';
    plant1Controller.whiteflyCountChoicePlant1.value = '';
    plant1Controller.selectedCmdSymptomSeverityPlant1.value = 0;
    plant1Controller.selectedCmdInfectionSourcePlant1.value = '';
    plant1Controller.selectedCmdLeafSymptomLocationPlant1.value = '';
    plant1Controller.selectedCBSDLeafSymptomSeverityPlant1.value = 0;
    plant1Controller.selectCBSDLeafSymptomLocationPlant1.value = '';
    plant1Controller.selectedCBSDStemSymptomSeverityPlant1.value = 0;
    plant1Controller.selectedCBSDRootSymptomSeverityPlant1.value = 0;
// Clear les booléens ou listes de choix
    plant1Controller.mosaicCMDSymptomsPlant1Checked.value = false;
    plant1Controller.leafDiscortionCMDSymptomsPlant1Checked.value = false;
    plant1Controller.veinClearingCMDSymptomsPlant1Checked.value = false;
    plant1Controller.chloroticBlotchCMDSymptomsPlant1Checked.value = false;
    plant1Controller.filiformsCMDSymptomsPlant1Checked.value = false;
    plant1Controller.diebackCMDSymptomsPlant1Checked.value = false;

    //Plant2
// Clear tous les champs liés à plant2Controller
    plant2Controller.tnawl2Plant2Controller.clear();
    plant2Controller.tnawl2Plant2Controller.clear();
    plant2Controller.tnawl3Plant2Controller.clear();
    plant2Controller.tnawl4Plant2Controller.clear();
    plant2Controller.tnawl5Plant2Controller.clear();
    plant2Controller.cmdSystemicityNISControllerPlant2.clear();
    plant2Controller.cmdSystemicityTNSControllerPlant2.clear();
    plant2Controller.cmdAdditionalNotesPlant2Controller.clear();
    plant2Controller.cbsdAdditionalNotesPlant2Controller.clear();
    plant2Controller.sbnPlant2Controller.clear();
    plant2Controller.msiPlant2Controller.clear();
    plant2Controller.selectedPlant2Cultivar.value = '';
    plant2Controller.whiteflyCountChoicePlant2.value = '';
    plant2Controller.selectedCmdSymptomSeverityPlant2.value = 0;
    plant2Controller.selectedCmdInfectionSourcePlant2.value = '';
    plant2Controller.selectedCmdLeafSymptomLocationPlant2.value = '';
    plant2Controller.selectedCBSDLeafSymptomSeverityPlant2.value = 0;
    plant2Controller.selectCBSDLeafSymptomLocationPlant2.value = '';
    plant2Controller.selectedCBSDStemSymptomSeverityPlant2.value = 0;
    plant2Controller.selectedCBSDRootSymptomSeverityPlant2.value = 0;

// Clear les booléens ou listes de choix
    plant2Controller.mosaicCMDSymptomsPlant2Checked.value = false;
    plant2Controller.leafDiscortionCMDSymptomsPlant2Checked.value = false;
    plant2Controller.veinClearingCMDSymptomsPlant2Checked.value = false;
    plant2Controller.chloroticBlotchCMDSymptomsPlant2Checked.value = false;
    plant2Controller.filiformsCMDSymptomsPlant2Checked.value = false;
    plant2Controller.diebackCMDSymptomsPlant2Checked.value = false;

    //Plant3
// Clear tous les champs liés à plant3Controller
    plant3Controller.tnawl3Plant3Controller.clear();
    plant3Controller.tnawl2Plant3Controller.clear();
    plant3Controller.tnawl3Plant3Controller.clear();
    plant3Controller.tnawl4Plant3Controller.clear();
    plant3Controller.tnawl5Plant3Controller.clear();
    plant3Controller.cmdSystemicityNISControllerPlant3.clear();
    plant3Controller.cmdSystemicityTNSControllerPlant3.clear();
    plant3Controller.cmdAdditionalNotesPlant3Controller.clear();
    plant3Controller.cbsdAdditionalNotesPlant3Controller.clear();
    plant3Controller.sbnPlant3Controller.clear();
    plant3Controller.msiPlant3Controller.clear();
    plant3Controller.selectedPlant3Cultivar.value = '';
    plant3Controller.whiteflyCountChoicePlant3.value = '';
    plant3Controller.selectedCmdSymptomSeverityPlant3.value = 0;
    plant3Controller.selectedCmdInfectionSourcePlant3.value = '';
    plant3Controller.selectedCmdLeafSymptomLocationPlant3.value = '';
    plant3Controller.selectedCBSDLeafSymptomSeverityPlant3.value = 0;
    plant3Controller.selectCBSDLeafSymptomLocationPlant3.value = '';
    plant3Controller.selectedCBSDStemSymptomSeverityPlant3.value = 0;
    plant3Controller.selectedCBSDRootSymptomSeverityPlant3.value = 0;
// Clear les booléens ou listes de choix
    plant3Controller.mosaicCMDSymptomsPlant3Checked.value = false;
    plant3Controller.leafDiscortionCMDSymptomsPlant3Checked.value = false;
    plant3Controller.veinClearingCMDSymptomsPlant3Checked.value = false;
    plant3Controller.chloroticBlotchCMDSymptomsPlant3Checked.value = false;
    plant3Controller.filiformsCMDSymptomsPlant3Checked.value = false;
    plant3Controller.diebackCMDSymptomsPlant3Checked.value = false;

    //Plant4
// Clear tous les champs liés à plant4Controller
    plant4Controller.tnawl4Plant4Controller.clear();
    plant4Controller.tnawl2Plant4Controller.clear();
    plant4Controller.tnawl3Plant4Controller.clear();
    plant4Controller.tnawl4Plant4Controller.clear();
    plant4Controller.tnawl5Plant4Controller.clear();
    plant4Controller.cmdSystemicityNISControllerPlant4.clear();
    plant4Controller.cmdSystemicityTNSControllerPlant4.clear();
    plant4Controller.cmdAdditionalNotesPlant4Controller.clear();
    plant4Controller.cbsdAdditionalNotesPlant4Controller.clear();
    plant4Controller.sbnPlant4Controller.clear();
    plant4Controller.msiPlant4Controller.clear();
    plant4Controller.selectedPlant4Cultivar.value = '';
    plant4Controller.whiteflyCountChoicePlant4.value = '';
    plant4Controller.selectedCmdSymptomSeverityPlant4.value = 0;
    plant4Controller.selectedCmdInfectionSourcePlant4.value = '';
    plant4Controller.selectedCmdLeafSymptomLocationPlant4.value = '';
    plant4Controller.selectedCBSDLeafSymptomSeverityPlant4.value = 0;
    plant4Controller.selectCBSDLeafSymptomLocationPlant4.value = '';
    plant4Controller.selectedCBSDStemSymptomSeverityPlant4.value = 0;
    plant4Controller.selectedCBSDRootSymptomSeverityPlant4.value = 0;
// Clear les booléens ou listes de choix
    plant4Controller.mosaicCMDSymptomsPlant4Checked.value = false;
    plant4Controller.leafDiscortionCMDSymptomsPlant4Checked.value = false;
    plant4Controller.veinClearingCMDSymptomsPlant4Checked.value = false;
    plant4Controller.chloroticBlotchCMDSymptomsPlant4Checked.value = false;
    plant4Controller.filiformsCMDSymptomsPlant4Checked.value = false;
    plant4Controller.diebackCMDSymptomsPlant4Checked.value = false;

    //Plant5
// Clear tous les champs liés à plant5Controller
    plant5Controller.tnawl5Plant5Controller.clear();
    plant5Controller.tnawl2Plant5Controller.clear();
    plant5Controller.tnawl3Plant5Controller.clear();
    plant5Controller.tnawl4Plant5Controller.clear();
    plant5Controller.tnawl5Plant5Controller.clear();
    plant5Controller.cmdSystemicityNISControllerPlant5.clear();
    plant5Controller.cmdSystemicityTNSControllerPlant5.clear();
    plant5Controller.cmdAdditionalNotesPlant5Controller.clear();
    plant5Controller.cbsdAdditionalNotesPlant5Controller.clear();
    plant5Controller.sbnPlant5Controller.clear();
    plant5Controller.msiPlant5Controller.clear();
    plant5Controller.selectedPlant5Cultivar.value = '';
    plant5Controller.whiteflyCountChoicePlant5.value = '';
    plant5Controller.selectedCmdSymptomSeverityPlant5.value = 0;
    plant5Controller.selectedCmdInfectionSourcePlant5.value = '';
    plant5Controller.selectedCmdLeafSymptomLocationPlant5.value = '';
    plant5Controller.selectedCBSDLeafSymptomSeverityPlant5.value = 0;
    plant5Controller.selectCBSDLeafSymptomLocationPlant5.value = '';
    plant5Controller.selectedCBSDStemSymptomSeverityPlant5.value = 0;
    plant5Controller.selectedCBSDRootSymptomSeverityPlant5.value = 0;
// Clear les booléens ou listes de choix
    plant5Controller.mosaicCMDSymptomsPlant5Checked.value = false;
    plant5Controller.leafDiscortionCMDSymptomsPlant5Checked.value = false;
    plant5Controller.veinClearingCMDSymptomsPlant5Checked.value = false;
    plant5Controller.chloroticBlotchCMDSymptomsPlant5Checked.value = false;
    plant5Controller.filiformsCMDSymptomsPlant5Checked.value = false;
    plant5Controller.diebackCMDSymptomsPlant5Checked.value = false;

    //Plant6
// Clear tous les champs liés à plant6Controller
    plant6Controller.tnawl1Plant6Controller.clear();
    plant6Controller.tnawl2Plant6Controller.clear();
    plant6Controller.tnawl3Plant6Controller.clear();
    plant6Controller.tnawl4Plant6Controller.clear();
    plant6Controller.tnawl5Plant6Controller.clear();
    plant6Controller.cmdSystemicityNISControllerPlant6.clear();
    plant6Controller.cmdSystemicityTNSControllerPlant6.clear();
    plant6Controller.cmdAdditionalNotesPlant6Controller.clear();
    plant6Controller.cbsdAdditionalNotesPlant6Controller.clear();
    plant6Controller.sbnPlant6Controller.clear();
    plant6Controller.msiPlant6Controller.clear();
    plant6Controller.selectedPlant6Cultivar.value = '';
    plant6Controller.whiteflyCountChoicePlant6.value = '';
    plant6Controller.selectedCmdSymptomSeverityPlant6.value = 0;
    plant6Controller.selectedCmdInfectionSourcePlant6.value = '';
    plant6Controller.selectedCmdLeafSymptomLocationPlant6.value = '';
    plant6Controller.selectedCBSDLeafSymptomSeverityPlant6.value = 0;
    plant6Controller.selectCBSDLeafSymptomLocationPlant6.value = '';
    plant6Controller.selectedCBSDStemSymptomSeverityPlant6.value = 0;
    plant6Controller.selectedCBSDRootSymptomSeverityPlant6.value = 0;
// Clear les booléens ou listes de choix
    plant6Controller.mosaicCMDSymptomsPlant6Checked.value = false;
    plant6Controller.leafDiscortionCMDSymptomsPlant6Checked.value = false;
    plant6Controller.veinClearingCMDSymptomsPlant6Checked.value = false;
    plant6Controller.chloroticBlotchCMDSymptomsPlant6Checked.value = false;
    plant6Controller.filiformsCMDSymptomsPlant6Checked.value = false;
    plant6Controller.diebackCMDSymptomsPlant6Checked.value = false;

    //Plant7
// Clear tous les champs liés à plant7Controller
    plant7Controller.tnawl1Plant7Controller.clear();
    plant7Controller.tnawl2Plant7Controller.clear();
    plant7Controller.tnawl3Plant7Controller.clear();
    plant7Controller.tnawl4Plant7Controller.clear();
    plant7Controller.tnawl5Plant7Controller.clear();
    plant7Controller.cmdSystemicityNISControllerPlant7.clear();
    plant7Controller.cmdSystemicityTNSControllerPlant7.clear();
    plant7Controller.cmdAdditionalNotesPlant7Controller.clear();
    plant7Controller.cbsdAdditionalNotesPlant7Controller.clear();
    plant7Controller.sbnPlant7Controller.clear();
    plant7Controller.msiPlant7Controller.clear();
    plant7Controller.selectedPlant7Cultivar.value = '';
    plant7Controller.whiteflyCountChoicePlant7.value = '';
    plant7Controller.selectedCmdSymptomSeverityPlant7.value = 0;
    plant7Controller.selectedCmdInfectionSourcePlant7.value = '';
    plant7Controller.selectedCmdLeafSymptomLocationPlant7.value = '';
    plant7Controller.selectedCBSDLeafSymptomSeverityPlant7.value = 0;
    plant7Controller.selectCBSDLeafSymptomLocationPlant7.value = '';
    plant7Controller.selectedCBSDStemSymptomSeverityPlant7.value = 0;
    plant7Controller.selectedCBSDRootSymptomSeverityPlant7.value = 0;
// Clear les booléens ou listes de choix
    plant7Controller.mosaicCMDSymptomsPlant7Checked.value = false;
    plant7Controller.leafDiscortionCMDSymptomsPlant7Checked.value = false;
    plant7Controller.veinClearingCMDSymptomsPlant7Checked.value = false;
    plant7Controller.chloroticBlotchCMDSymptomsPlant7Checked.value = false;
    plant7Controller.filiformsCMDSymptomsPlant7Checked.value = false;
    plant7Controller.diebackCMDSymptomsPlant7Checked.value = false;

    //Plant8
// Clear tous les champs liés à plant8Controller
    plant8Controller.tnawl1Plant8Controller.clear();
    plant8Controller.tnawl2Plant8Controller.clear();
    plant8Controller.tnawl3Plant8Controller.clear();
    plant8Controller.tnawl4Plant8Controller.clear();
    plant8Controller.tnawl5Plant8Controller.clear();
    plant8Controller.cmdSystemicityNISControllerPlant8.clear();
    plant8Controller.cmdSystemicityTNSControllerPlant8.clear();
    plant8Controller.cmdAdditionalNotesPlant8Controller.clear();
    plant8Controller.cbsdAdditionalNotesPlant8Controller.clear();
    plant8Controller.sbnPlant8Controller.clear();
    plant8Controller.msiPlant8Controller.clear();
    plant8Controller.selectedPlant8Cultivar.value = '';
    plant8Controller.whiteflyCountChoicePlant8.value = '';
    plant8Controller.selectedCmdSymptomSeverityPlant8.value = 0;
    plant8Controller.selectedCmdInfectionSourcePlant8.value = '';
    plant8Controller.selectedCmdLeafSymptomLocationPlant8.value = '';
    plant8Controller.selectedCBSDLeafSymptomSeverityPlant8.value = 0;
    plant8Controller.selectCBSDLeafSymptomLocationPlant8.value = '';
    plant8Controller.selectedCBSDStemSymptomSeverityPlant8.value = 0;
    plant8Controller.selectedCBSDRootSymptomSeverityPlant8.value = 0;

// Clear les booléens ou listes de choix
    plant8Controller.mosaicCMDSymptomsPlant8Checked.value = false;
    plant8Controller.leafDiscortionCMDSymptomsPlant8Checked.value = false;
    plant8Controller.veinClearingCMDSymptomsPlant8Checked.value = false;
    plant8Controller.chloroticBlotchCMDSymptomsPlant8Checked.value = false;
    plant8Controller.filiformsCMDSymptomsPlant8Checked.value = false;
    plant8Controller.diebackCMDSymptomsPlant8Checked.value = false;

    //Plant9
// Clear tous les champs liés à plant9Controller
    plant9Controller.tnawl1Plant9Controller.clear();
    plant9Controller.tnawl2Plant9Controller.clear();
    plant9Controller.tnawl3Plant9Controller.clear();
    plant9Controller.tnawl4Plant9Controller.clear();
    plant9Controller.tnawl5Plant9Controller.clear();
    plant9Controller.cmdSystemicityNISControllerPlant9.clear();
    plant9Controller.cmdSystemicityTNSControllerPlant9.clear();
    plant9Controller.cmdAdditionalNotesPlant9Controller.clear();
    plant9Controller.cbsdAdditionalNotesPlant9Controller.clear();
    plant9Controller.sbnPlant9Controller.clear();
    plant9Controller.msiPlant9Controller.clear();
    plant9Controller.selectedPlant9Cultivar.value = '';
    plant9Controller.whiteflyCountChoicePlant9.value = '';
    plant9Controller.selectedCmdSymptomSeverityPlant9.value = 0;
    plant9Controller.selectedCmdInfectionSourcePlant9.value = '';
    plant9Controller.selectedCmdLeafSymptomLocationPlant9.value = '';
    plant9Controller.selectedCBSDLeafSymptomSeverityPlant9.value = 0;
    plant9Controller.selectCBSDLeafSymptomLocationPlant9.value = '';
    plant9Controller.selectedCBSDStemSymptomSeverityPlant9.value = 0;
    plant9Controller.selectedCBSDRootSymptomSeverityPlant9.value = 0;
// Clear les booléens ou listes de choix
    plant9Controller.mosaicCMDSymptomsPlant9Checked.value = false;
    plant9Controller.leafDiscortionCMDSymptomsPlant9Checked.value = false;
    plant9Controller.veinClearingCMDSymptomsPlant9Checked.value = false;
    plant9Controller.chloroticBlotchCMDSymptomsPlant9Checked.value = false;
    plant9Controller.filiformsCMDSymptomsPlant9Checked.value = false;
    plant9Controller.diebackCMDSymptomsPlant9Checked.value = false;

    //Plant10
// Clear tous les champs liés à plant10Controller
    plant10Controller.tnawl1Plant10Controller.clear();
    plant10Controller.tnawl2Plant10Controller.clear();
    plant10Controller.tnawl3Plant10Controller.clear();
    plant10Controller.tnawl4Plant10Controller.clear();
    plant10Controller.tnawl5Plant10Controller.clear();
    plant10Controller.cmdSystemicityNISControllerPlant10.clear();
    plant10Controller.cmdSystemicityTNSControllerPlant10.clear();
    plant10Controller.cmdAdditionalNotesPlant10Controller.clear();
    plant10Controller.cbsdAdditionalNotesPlant10Controller.clear();
    plant10Controller.sbnPlant10Controller.clear();
    plant10Controller.msiPlant10Controller.clear();
    plant10Controller.selectedPlant10Cultivar.value = '';
    plant10Controller.whiteflyCountChoicePlant10.value = '';
    plant10Controller.selectedCmdSymptomSeverityPlant10.value = 0;
    plant10Controller.selectedCmdInfectionSourcePlant10.value = '';
    plant10Controller.selectedCmdLeafSymptomLocationPlant10.value = '';
    plant10Controller.selectedCBSDLeafSymptomSeverityPlant10.value = 0;
    plant10Controller.selectCBSDLeafSymptomLocationPlant10.value = '';
    plant10Controller.selectedCBSDStemSymptomSeverityPlant10.value = 0;
    plant10Controller.selectedCBSDRootSymptomSeverityPlant10.value = 0;
// Clear les booléens ou listes de choix
    plant10Controller.mosaicCMDSymptomsPlant10Checked.value = false;
    plant10Controller.leafDiscortionCMDSymptomsPlant10Checked.value = false;
    plant10Controller.veinClearingCMDSymptomsPlant10Checked.value = false;
    plant10Controller.chloroticBlotchCMDSymptomsPlant10Checked.value = false;
    plant10Controller.filiformsCMDSymptomsPlant10Checked.value = false;
    plant10Controller.diebackCMDSymptomsPlant10Checked.value = false;

    //Plant11
// Clear tous les champs liés à plant11Controller
    plant11Controller.tnawl1Plant11Controller.clear();
    plant11Controller.tnawl2Plant11Controller.clear();
    plant11Controller.tnawl3Plant11Controller.clear();
    plant11Controller.tnawl4Plant11Controller.clear();
    plant11Controller.tnawl5Plant11Controller.clear();
    plant11Controller.cmdSystemicityNISControllerPlant11.clear();
    plant11Controller.cmdSystemicityTNSControllerPlant11.clear();
    plant11Controller.cmdAdditionalNotesPlant11Controller.clear();
    plant11Controller.cbsdAdditionalNotesPlant11Controller.clear();
    plant11Controller.sbnPlant11Controller.clear();
    plant11Controller.msiPlant11Controller.clear();
    plant11Controller.selectedPlant11Cultivar.value = '';
    plant11Controller.whiteflyCountChoicePlant11.value = '';
    plant11Controller.selectedCmdSymptomSeverityPlant11.value = 0;
    plant11Controller.selectedCmdInfectionSourcePlant11.value = '';
    plant11Controller.selectedCmdLeafSymptomLocationPlant11.value = '';
    plant11Controller.selectedCBSDLeafSymptomSeverityPlant11.value = 0;
    plant11Controller.selectCBSDLeafSymptomLocationPlant11.value = '';
    plant11Controller.selectedCBSDStemSymptomSeverityPlant11.value = 0;
    plant11Controller.selectedCBSDRootSymptomSeverityPlant11.value = 0;
// Clear les booléens ou listes de choix
    plant11Controller.mosaicCMDSymptomsPlant11Checked.value = false;
    plant11Controller.leafDiscortionCMDSymptomsPlant11Checked.value = false;
    plant11Controller.veinClearingCMDSymptomsPlant11Checked.value = false;
    plant11Controller.chloroticBlotchCMDSymptomsPlant11Checked.value = false;
    plant11Controller.filiformsCMDSymptomsPlant11Checked.value = false;
    plant11Controller.diebackCMDSymptomsPlant11Checked.value = false;

    //Plant12
// Clear tous les champs liés à plant12Controller
    plant12Controller.tnawl1Plant12Controller.clear();
    plant12Controller.tnawl2Plant12Controller.clear();
    plant12Controller.tnawl3Plant12Controller.clear();
    plant12Controller.tnawl4Plant12Controller.clear();
    plant12Controller.tnawl5Plant12Controller.clear();
    plant12Controller.cmdSystemicityNISControllerPlant12.clear();
    plant12Controller.cmdSystemicityTNSControllerPlant12.clear();
    plant12Controller.cmdAdditionalNotesPlant12Controller.clear();
    plant12Controller.cbsdAdditionalNotesPlant12Controller.clear();
    plant12Controller.sbnPlant12Controller.clear();
    plant12Controller.msiPlant12Controller.clear();
    plant12Controller.selectedPlant12Cultivar.value = '';
    plant12Controller.whiteflyCountChoicePlant12.value = '';
    plant12Controller.selectedCmdSymptomSeverityPlant12.value = 0;
    plant12Controller.selectedCmdInfectionSourcePlant12.value = '';
    plant12Controller.selectedCmdLeafSymptomLocationPlant12.value = '';
    plant12Controller.selectedCBSDLeafSymptomSeverityPlant12.value = 0;
    plant12Controller.selectCBSDLeafSymptomLocationPlant12.value = '';
    plant12Controller.selectedCBSDStemSymptomSeverityPlant12.value = 0;
    plant12Controller.selectedCBSDRootSymptomSeverityPlant12.value = 0;
// Clear les booléens ou listes de choix
    plant12Controller.mosaicCMDSymptomsPlant12Checked.value = false;
    plant12Controller.leafDiscortionCMDSymptomsPlant12Checked.value = false;
    plant12Controller.veinClearingCMDSymptomsPlant12Checked.value = false;
    plant12Controller.chloroticBlotchCMDSymptomsPlant12Checked.value = false;
    plant12Controller.filiformsCMDSymptomsPlant12Checked.value = false;
    plant12Controller.diebackCMDSymptomsPlant12Checked.value = false;

    //Plant13
// Clear tous les champs liés à plant13Controller
    plant13Controller.tnawl1Plant13Controller.clear();
    plant13Controller.tnawl2Plant13Controller.clear();
    plant13Controller.tnawl3Plant13Controller.clear();
    plant13Controller.tnawl4Plant13Controller.clear();
    plant13Controller.tnawl5Plant13Controller.clear();
    plant13Controller.cmdSystemicityNISControllerPlant13.clear();
    plant13Controller.cmdSystemicityTNSControllerPlant13.clear();
    plant13Controller.cmdAdditionalNotesPlant13Controller.clear();
    plant13Controller.cbsdAdditionalNotesPlant13Controller.clear();
    plant13Controller.sbnPlant13Controller.clear();
    plant13Controller.msiPlant13Controller.clear();
    plant13Controller.selectedPlant13Cultivar.value = '';
    plant13Controller.whiteflyCountChoicePlant13.value = '';
    plant13Controller.selectedCmdSymptomSeverityPlant13.value = 0;
    plant13Controller.selectedCmdInfectionSourcePlant13.value = '';
    plant13Controller.selectedCmdLeafSymptomLocationPlant13.value = '';
    plant13Controller.selectedCBSDLeafSymptomSeverityPlant13.value = 0;
    plant13Controller.selectCBSDLeafSymptomLocationPlant13.value = '';
    plant13Controller.selectedCBSDStemSymptomSeverityPlant13.value = 0;
    plant13Controller.selectedCBSDRootSymptomSeverityPlant13.value = 0;
// Clear les booléens ou listes de choix
    plant13Controller.mosaicCMDSymptomsPlant13Checked.value = false;
    plant13Controller.leafDiscortionCMDSymptomsPlant13Checked.value = false;
    plant13Controller.veinClearingCMDSymptomsPlant13Checked.value = false;
    plant13Controller.chloroticBlotchCMDSymptomsPlant13Checked.value = false;
    plant13Controller.filiformsCMDSymptomsPlant13Checked.value = false;
    plant13Controller.diebackCMDSymptomsPlant13Checked.value = false;

    //Plant14
// Clear tous les champs liés à plant14Controller
    plant14Controller.tnawl1Plant14Controller.clear();
    plant14Controller.tnawl2Plant14Controller.clear();
    plant14Controller.tnawl3Plant14Controller.clear();
    plant14Controller.tnawl4Plant14Controller.clear();
    plant14Controller.tnawl5Plant14Controller.clear();
    plant14Controller.cmdSystemicityNISControllerPlant14.clear();
    plant14Controller.cmdSystemicityTNSControllerPlant14.clear();
    plant14Controller.cmdAdditionalNotesPlant14Controller.clear();
    plant14Controller.cbsdAdditionalNotesPlant14Controller.clear();
    plant14Controller.sbnPlant14Controller.clear();
    plant14Controller.msiPlant14Controller.clear();
    plant14Controller.selectedPlant14Cultivar.value = '';
    plant14Controller.whiteflyCountChoicePlant14.value = '';
    plant14Controller.selectedCmdSymptomSeverityPlant14.value = 0;
    plant14Controller.selectedCmdInfectionSourcePlant14.value = '';
    plant14Controller.selectedCmdLeafSymptomLocationPlant14.value = '';
    plant14Controller.selectedCBSDLeafSymptomSeverityPlant14.value = 0;
    plant14Controller.selectCBSDLeafSymptomLocationPlant14.value = '';
    plant14Controller.selectedCBSDStemSymptomSeverityPlant14.value = 0;
    plant14Controller.selectedCBSDRootSymptomSeverityPlant14.value = 0;

// Clear les booléens ou listes de choix
    plant14Controller.mosaicCMDSymptomsPlant14Checked.value = false;
    plant14Controller.leafDiscortionCMDSymptomsPlant14Checked.value = false;
    plant14Controller.veinClearingCMDSymptomsPlant14Checked.value = false;
    plant14Controller.chloroticBlotchCMDSymptomsPlant14Checked.value = false;
    plant14Controller.filiformsCMDSymptomsPlant14Checked.value = false;
    plant14Controller.diebackCMDSymptomsPlant14Checked.value = false;

    //Plant15
// Clear tous les champs liés à plant15Controller
    plant15Controller.tnawl1Plant15Controller.clear();
    plant15Controller.tnawl2Plant15Controller.clear();
    plant15Controller.tnawl3Plant15Controller.clear();
    plant15Controller.tnawl4Plant15Controller.clear();
    plant15Controller.tnawl5Plant15Controller.clear();
    plant15Controller.cmdSystemicityNISControllerPlant15.clear();
    plant15Controller.cmdSystemicityTNSControllerPlant15.clear();
    plant15Controller.cmdAdditionalNotesPlant15Controller.clear();
    plant15Controller.cbsdAdditionalNotesPlant15Controller.clear();
    plant15Controller.sbnPlant15Controller.clear();
    plant15Controller.msiPlant15Controller.clear();
    plant15Controller.selectedPlant15Cultivar.value = '';
    plant15Controller.whiteflyCountChoicePlant15.value = '';
    plant15Controller.selectedCmdSymptomSeverityPlant15.value = 0;
    plant15Controller.selectedCmdInfectionSourcePlant15.value = '';
    plant15Controller.selectedCmdLeafSymptomLocationPlant15.value = '';
    plant15Controller.selectedCBSDLeafSymptomSeverityPlant15.value = 0;
    plant15Controller.selectCBSDLeafSymptomLocationPlant15.value = '';
    plant15Controller.selectedCBSDStemSymptomSeverityPlant15.value = 0;
    plant15Controller.selectedCBSDRootSymptomSeverityPlant15.value = 0;
// Clear les booléens ou listes de choix
    plant15Controller.mosaicCMDSymptomsPlant15Checked.value = false;
    plant15Controller.leafDiscortionCMDSymptomsPlant15Checked.value = false;
    plant15Controller.veinClearingCMDSymptomsPlant15Checked.value = false;
    plant15Controller.chloroticBlotchCMDSymptomsPlant15Checked.value = false;
    plant15Controller.filiformsCMDSymptomsPlant15Checked.value = false;
    plant15Controller.diebackCMDSymptomsPlant15Checked.value = false;

    //Plant16
// Clear tous les champs liés à plant16Controller
    plant16Controller.tnawl1Plant16Controller.clear();
    plant16Controller.tnawl2Plant16Controller.clear();
    plant16Controller.tnawl3Plant16Controller.clear();
    plant16Controller.tnawl4Plant16Controller.clear();
    plant16Controller.tnawl5Plant16Controller.clear();
    plant16Controller.cmdSystemicityNISControllerPlant16.clear();
    plant16Controller.cmdSystemicityTNSControllerPlant16.clear();
    plant16Controller.cmdAdditionalNotesPlant16Controller.clear();
    plant16Controller.cbsdAdditionalNotesPlant16Controller.clear();
    plant16Controller.sbnPlant16Controller.clear();
    plant16Controller.msiPlant16Controller.clear();
    plant16Controller.selectedPlant16Cultivar.value = '';
    plant16Controller.whiteflyCountChoicePlant16.value = '';
    plant16Controller.selectedCmdSymptomSeverityPlant16.value = 0;
    plant16Controller.selectedCmdInfectionSourcePlant16.value = '';
    plant16Controller.selectedCmdLeafSymptomLocationPlant16.value = '';
    plant16Controller.selectedCBSDLeafSymptomSeverityPlant16.value = 0;
    plant16Controller.selectCBSDLeafSymptomLocationPlant16.value = '';
    plant16Controller.selectedCBSDStemSymptomSeverityPlant16.value = 0;
    plant16Controller.selectedCBSDRootSymptomSeverityPlant16.value = 0;
// Clear les booléens ou listes de choix
    plant16Controller.mosaicCMDSymptomsPlant16Checked.value = false;
    plant16Controller.leafDiscortionCMDSymptomsPlant16Checked.value = false;
    plant16Controller.veinClearingCMDSymptomsPlant16Checked.value = false;
    plant16Controller.chloroticBlotchCMDSymptomsPlant16Checked.value = false;
    plant16Controller.filiformsCMDSymptomsPlant16Checked.value = false;
    plant16Controller.diebackCMDSymptomsPlant16Checked.value = false;

    //Plant17
// Clear tous les champs liés à plant17Controller
    plant17Controller.tnawl1Plant17Controller.clear();
    plant17Controller.tnawl2Plant17Controller.clear();
    plant17Controller.tnawl3Plant17Controller.clear();
    plant17Controller.tnawl4Plant17Controller.clear();
    plant17Controller.tnawl5Plant17Controller.clear();
    plant17Controller.cmdSystemicityNISControllerPlant17.clear();
    plant17Controller.cmdSystemicityTNSControllerPlant17.clear();
    plant17Controller.cmdAdditionalNotesPlant17Controller.clear();
    plant17Controller.cbsdAdditionalNotesPlant17Controller.clear();
    plant17Controller.sbnPlant17Controller.clear();
    plant17Controller.msiPlant17Controller.clear();
    plant17Controller.selectedPlant17Cultivar.value = '';
    plant17Controller.whiteflyCountChoicePlant17.value = '';
    plant17Controller.selectedCmdSymptomSeverityPlant17.value = 0;
    plant17Controller.selectedCmdInfectionSourcePlant17.value = '';
    plant17Controller.selectedCmdLeafSymptomLocationPlant17.value = '';
    plant17Controller.selectedCBSDLeafSymptomSeverityPlant17.value = 0;
    plant17Controller.selectCBSDLeafSymptomLocationPlant17.value = '';
    plant17Controller.selectedCBSDStemSymptomSeverityPlant17.value = 0;
    plant17Controller.selectedCBSDRootSymptomSeverityPlant17.value = 0;
// Clear les booléens ou listes de choix
    plant17Controller.mosaicCMDSymptomsPlant17Checked.value = false;
    plant17Controller.leafDiscortionCMDSymptomsPlant17Checked.value = false;
    plant17Controller.veinClearingCMDSymptomsPlant17Checked.value = false;
    plant17Controller.chloroticBlotchCMDSymptomsPlant17Checked.value = false;
    plant17Controller.filiformsCMDSymptomsPlant17Checked.value = false;
    plant17Controller.diebackCMDSymptomsPlant17Checked.value = false;

    //Plant18
// Clear tous les champs liés à plant18Controller
    plant18Controller.tnawl1Plant18Controller.clear();
    plant18Controller.tnawl2Plant18Controller.clear();
    plant18Controller.tnawl3Plant18Controller.clear();
    plant18Controller.tnawl4Plant18Controller.clear();
    plant18Controller.tnawl5Plant18Controller.clear();
    plant18Controller.cmdSystemicityNISControllerPlant18.clear();
    plant18Controller.cmdSystemicityTNSControllerPlant18.clear();
    plant18Controller.cmdAdditionalNotesPlant18Controller.clear();
    plant18Controller.cbsdAdditionalNotesPlant18Controller.clear();
    plant18Controller.sbnPlant18Controller.clear();
    plant18Controller.msiPlant18Controller.clear();
    plant18Controller.selectedPlant18Cultivar.value = '';
    plant18Controller.whiteflyCountChoicePlant18.value = '';
    plant18Controller.selectedCmdSymptomSeverityPlant18.value = 0;
    plant18Controller.selectedCmdInfectionSourcePlant18.value = '';
    plant18Controller.selectedCmdLeafSymptomLocationPlant18.value = '';
    plant18Controller.selectedCBSDLeafSymptomSeverityPlant18.value = 0;
    plant18Controller.selectCBSDLeafSymptomLocationPlant18.value = '';
    plant18Controller.selectedCBSDStemSymptomSeverityPlant18.value = 0;
    plant18Controller.selectedCBSDRootSymptomSeverityPlant18.value = 0;

// Clear les booléens ou listes de choix
    plant18Controller.mosaicCMDSymptomsPlant18Checked.value = false;
    plant18Controller.leafDiscortionCMDSymptomsPlant18Checked.value = false;
    plant18Controller.veinClearingCMDSymptomsPlant18Checked.value = false;
    plant18Controller.chloroticBlotchCMDSymptomsPlant18Checked.value = false;
    plant18Controller.filiformsCMDSymptomsPlant18Checked.value = false;
    plant18Controller.diebackCMDSymptomsPlant18Checked.value = false;

    //Plant19
// Clear tous les champs liés à plant19Controller
    plant19Controller.tnawl1Plant19Controller.clear();
    plant19Controller.tnawl2Plant19Controller.clear();
    plant19Controller.tnawl3Plant19Controller.clear();
    plant19Controller.tnawl4Plant19Controller.clear();
    plant19Controller.tnawl5Plant19Controller.clear();
    plant19Controller.cmdSystemicityNISControllerPlant19.clear();
    plant19Controller.cmdSystemicityTNSControllerPlant19.clear();
    plant19Controller.cmdAdditionalNotesPlant19Controller.clear();
    plant19Controller.cbsdAdditionalNotesPlant19Controller.clear();
    plant19Controller.sbnPlant19Controller.clear();
    plant19Controller.msiPlant19Controller.clear();
    plant19Controller.selectedPlant19Cultivar.value = '';
    plant19Controller.whiteflyCountChoicePlant19.value = '';
    plant19Controller.selectedCmdSymptomSeverityPlant19.value = 0;
    plant19Controller.selectedCmdInfectionSourcePlant19.value = '';
    plant19Controller.selectedCmdLeafSymptomLocationPlant19.value = '';
    plant19Controller.selectedCBSDLeafSymptomSeverityPlant19.value = 0;
    plant19Controller.selectCBSDLeafSymptomLocationPlant19.value = '';
    plant19Controller.selectedCBSDStemSymptomSeverityPlant19.value = 0;
    plant19Controller.selectedCBSDRootSymptomSeverityPlant19.value = 0;
// Clear les booléens ou listes de choix
    plant19Controller.mosaicCMDSymptomsPlant19Checked.value = false;
    plant19Controller.leafDiscortionCMDSymptomsPlant19Checked.value = false;
    plant19Controller.veinClearingCMDSymptomsPlant19Checked.value = false;
    plant19Controller.chloroticBlotchCMDSymptomsPlant19Checked.value = false;
    plant19Controller.filiformsCMDSymptomsPlant19Checked.value = false;
    plant19Controller.diebackCMDSymptomsPlant19Checked.value = false;

    //Plant20
// Clear tous les champs liés à plant20Controller
    plant20Controller.tnawl1Plant20Controller.clear();
    plant20Controller.tnawl2Plant20Controller.clear();
    plant20Controller.tnawl3Plant20Controller.clear();
    plant20Controller.tnawl4Plant20Controller.clear();
    plant20Controller.tnawl5Plant20Controller.clear();
    plant20Controller.cmdSystemicityNISControllerPlant20.clear();
    plant20Controller.cmdSystemicityTNSControllerPlant20.clear();
    plant20Controller.cmdAdditionalNotesPlant20Controller.clear();
    plant20Controller.cbsdAdditionalNotesPlant20Controller.clear();
    plant20Controller.sbnPlant20Controller.clear();
    plant20Controller.msiPlant20Controller.clear();
    plant20Controller.selectedPlant20Cultivar.value = '';
    plant20Controller.whiteflyCountChoicePlant20.value = '';
    plant20Controller.selectedCmdSymptomSeverityPlant20.value = 0;
    plant20Controller.selectedCmdInfectionSourcePlant20.value = '';
    plant20Controller.selectedCmdLeafSymptomLocationPlant20.value = '';
    plant20Controller.selectedCBSDLeafSymptomSeverityPlant20.value = 0;
    plant20Controller.selectCBSDLeafSymptomLocationPlant20.value = '';
    plant20Controller.selectedCBSDStemSymptomSeverityPlant20.value = 0;
    plant20Controller.selectedCBSDRootSymptomSeverityPlant20.value = 0;
// Clear les booléens ou listes de choix
    plant20Controller.mosaicCMDSymptomsPlant20Checked.value = false;
    plant20Controller.leafDiscortionCMDSymptomsPlant20Checked.value = false;
    plant20Controller.veinClearingCMDSymptomsPlant20Checked.value = false;
    plant20Controller.chloroticBlotchCMDSymptomsPlant20Checked.value = false;
    plant20Controller.filiformsCMDSymptomsPlant20Checked.value = false;
    plant20Controller.diebackCMDSymptomsPlant20Checked.value = false;

    //Plant21
// Clear tous les champs liés à plant21Controller
    plant21Controller.tnawl1Plant21Controller.clear();
    plant21Controller.tnawl2Plant21Controller.clear();
    plant21Controller.tnawl3Plant21Controller.clear();
    plant21Controller.tnawl4Plant21Controller.clear();
    plant21Controller.tnawl5Plant21Controller.clear();
    plant21Controller.cmdSystemicityNISControllerPlant21.clear();
    plant21Controller.cmdSystemicityTNSControllerPlant21.clear();
    plant21Controller.cmdAdditionalNotesPlant21Controller.clear();
    plant21Controller.cbsdAdditionalNotesPlant21Controller.clear();
    plant21Controller.sbnPlant21Controller.clear();
    plant21Controller.msiPlant21Controller.clear();
    plant21Controller.selectedPlant21Cultivar.value = '';
    plant21Controller.whiteflyCountChoicePlant21.value = '';
    plant21Controller.selectedCmdSymptomSeverityPlant21.value = 0;
    plant21Controller.selectedCmdInfectionSourcePlant21.value = '';
    plant21Controller.selectedCmdLeafSymptomLocationPlant21.value = '';
    plant21Controller.selectedCBSDLeafSymptomSeverityPlant21.value = 0;
    plant21Controller.selectCBSDLeafSymptomLocationPlant21.value = '';
    plant21Controller.selectedCBSDStemSymptomSeverityPlant21.value = 0;
    plant21Controller.selectedCBSDRootSymptomSeverityPlant21.value = 0;
// Clear les booléens ou listes de choix
    plant21Controller.mosaicCMDSymptomsPlant21Checked.value = false;
    plant21Controller.leafDiscortionCMDSymptomsPlant21Checked.value = false;
    plant21Controller.veinClearingCMDSymptomsPlant21Checked.value = false;
    plant21Controller.chloroticBlotchCMDSymptomsPlant21Checked.value = false;
    plant21Controller.filiformsCMDSymptomsPlant21Checked.value = false;
    plant21Controller.diebackCMDSymptomsPlant21Checked.value = false;

    //Plant22
// Clear tous les champs liés à plant22Controller
    plant22Controller.tnawl1Plant22Controller.clear();
    plant22Controller.tnawl2Plant22Controller.clear();
    plant22Controller.tnawl3Plant22Controller.clear();
    plant22Controller.tnawl4Plant22Controller.clear();
    plant22Controller.tnawl5Plant22Controller.clear();
    plant22Controller.cmdSystemicityNISControllerPlant22.clear();
    plant22Controller.cmdSystemicityTNSControllerPlant22.clear();
    plant22Controller.cmdAdditionalNotesPlant22Controller.clear();
    plant22Controller.cbsdAdditionalNotesPlant22Controller.clear();
    plant22Controller.sbnPlant22Controller.clear();
    plant22Controller.msiPlant22Controller.clear();
    plant22Controller.selectedPlant22Cultivar.value = '';
    plant22Controller.whiteflyCountChoicePlant22.value = '';
    plant22Controller.selectedCmdSymptomSeverityPlant22.value = 0;
    plant22Controller.selectedCmdInfectionSourcePlant22.value = '';
    plant22Controller.selectedCmdLeafSymptomLocationPlant22.value = '';
    plant22Controller.selectedCBSDLeafSymptomSeverityPlant22.value = 0;
    plant22Controller.selectCBSDLeafSymptomLocationPlant22.value = '';
    plant22Controller.selectedCBSDStemSymptomSeverityPlant22.value = 0;
    plant22Controller.selectedCBSDRootSymptomSeverityPlant22.value = 0;
// Clear les booléens ou listes de choix
    plant22Controller.mosaicCMDSymptomsPlant22Checked.value = false;
    plant22Controller.leafDiscortionCMDSymptomsPlant22Checked.value = false;
    plant22Controller.veinClearingCMDSymptomsPlant22Checked.value = false;
    plant22Controller.chloroticBlotchCMDSymptomsPlant22Checked.value = false;
    plant22Controller.filiformsCMDSymptomsPlant22Checked.value = false;
    plant22Controller.diebackCMDSymptomsPlant22Checked.value = false;

    //Plant23
// Clear tous les champs liés à plant23Controller
    plant23Controller.tnawl1Plant23Controller.clear();
    plant23Controller.tnawl2Plant23Controller.clear();
    plant23Controller.tnawl3Plant23Controller.clear();
    plant23Controller.tnawl4Plant23Controller.clear();
    plant23Controller.tnawl5Plant23Controller.clear();
    plant23Controller.cmdSystemicityNISControllerPlant23.clear();
    plant23Controller.cmdSystemicityTNSControllerPlant23.clear();
    plant23Controller.cmdAdditionalNotesPlant23Controller.clear();
    plant23Controller.cbsdAdditionalNotesPlant23Controller.clear();
    plant23Controller.sbnPlant23Controller.clear();
    plant23Controller.msiPlant23Controller.clear();
    plant23Controller.selectedPlant23Cultivar.value = '';
    plant23Controller.whiteflyCountChoicePlant23.value = '';
    plant23Controller.selectedCmdSymptomSeverityPlant23.value = 0;
    plant23Controller.selectedCmdInfectionSourcePlant23.value = '';
    plant23Controller.selectedCmdLeafSymptomLocationPlant23.value = '';
    plant23Controller.selectedCBSDLeafSymptomSeverityPlant23.value = 0;
    plant23Controller.selectCBSDLeafSymptomLocationPlant23.value = '';
    plant23Controller.selectedCBSDStemSymptomSeverityPlant23.value = 0;
    plant23Controller.selectedCBSDRootSymptomSeverityPlant23.value = 0;
// Clear les booléens ou listes de choix
    plant23Controller.mosaicCMDSymptomsPlant23Checked.value = false;
    plant23Controller.leafDiscortionCMDSymptomsPlant23Checked.value = false;
    plant23Controller.veinClearingCMDSymptomsPlant23Checked.value = false;
    plant23Controller.chloroticBlotchCMDSymptomsPlant23Checked.value = false;
    plant23Controller.filiformsCMDSymptomsPlant23Checked.value = false;
    plant23Controller.diebackCMDSymptomsPlant23Checked.value = false;

    //Plant24
// Clear tous les champs liés à plant24Controller
    plant24Controller.tnawl1Plant24Controller.clear();
    plant24Controller.tnawl2Plant24Controller.clear();
    plant24Controller.tnawl3Plant24Controller.clear();
    plant24Controller.tnawl4Plant24Controller.clear();
    plant24Controller.tnawl5Plant24Controller.clear();
    plant24Controller.cmdSystemicityNISControllerPlant24.clear();
    plant24Controller.cmdSystemicityTNSControllerPlant24.clear();
    plant24Controller.cmdAdditionalNotesPlant24Controller.clear();
    plant24Controller.cbsdAdditionalNotesPlant24Controller.clear();
    plant24Controller.sbnPlant24Controller.clear();
    plant24Controller.msiPlant24Controller.clear();
    plant24Controller.selectedPlant24Cultivar.value = '';
    plant24Controller.whiteflyCountChoicePlant24.value = '';
    plant24Controller.selectedCmdSymptomSeverityPlant24.value = 0;
    plant24Controller.selectedCmdInfectionSourcePlant24.value = '';
    plant24Controller.selectedCmdLeafSymptomLocationPlant24.value = '';
    plant24Controller.selectedCBSDLeafSymptomSeverityPlant24.value = 0;
    plant24Controller.selectCBSDLeafSymptomLocationPlant24.value = '';
    plant24Controller.selectedCBSDStemSymptomSeverityPlant24.value = 0;
    plant24Controller.selectedCBSDRootSymptomSeverityPlant24.value = 0;
// Clear les booléens ou listes de choix
    plant24Controller.mosaicCMDSymptomsPlant24Checked.value = false;
    plant24Controller.leafDiscortionCMDSymptomsPlant24Checked.value = false;
    plant24Controller.veinClearingCMDSymptomsPlant24Checked.value = false;
    plant24Controller.chloroticBlotchCMDSymptomsPlant24Checked.value = false;
    plant24Controller.filiformsCMDSymptomsPlant24Checked.value = false;
    plant24Controller.diebackCMDSymptomsPlant24Checked.value = false;

    //Plant25
// Clear tous les champs liés à plant25Controller
    plant25Controller.tnawl1Plant25Controller.clear();
    plant25Controller.tnawl2Plant25Controller.clear();
    plant25Controller.tnawl3Plant25Controller.clear();
    plant25Controller.tnawl4Plant25Controller.clear();
    plant25Controller.tnawl5Plant25Controller.clear();
    plant25Controller.cmdSystemicityNISControllerPlant25.clear();
    plant25Controller.cmdSystemicityTNSControllerPlant25.clear();
    plant25Controller.cmdAdditionalNotesPlant25Controller.clear();
    plant25Controller.cbsdAdditionalNotesPlant25Controller.clear();
    plant25Controller.sbnPlant25Controller.clear();
    plant25Controller.msiPlant25Controller.clear();
    plant25Controller.selectedPlant25Cultivar.value = '';
    plant25Controller.whiteflyCountChoicePlant25.value = '';
    plant25Controller.selectedCmdSymptomSeverityPlant25.value = 0;
    plant25Controller.selectedCmdInfectionSourcePlant25.value = '';
    plant25Controller.selectedCmdLeafSymptomLocationPlant25.value = '';
    plant25Controller.selectedCBSDLeafSymptomSeverityPlant25.value = 0;
    plant25Controller.selectCBSDLeafSymptomLocationPlant25.value = '';
    plant25Controller.selectedCBSDStemSymptomSeverityPlant25.value = 0;
    plant25Controller.selectedCBSDRootSymptomSeverityPlant25.value = 0;

    //Plant26
// Clear tous les champs liés à plant26Controller
    plant26Controller.tnawl1Plant26Controller.clear();
    plant26Controller.tnawl2Plant26Controller.clear();
    plant26Controller.tnawl3Plant26Controller.clear();
    plant26Controller.tnawl4Plant26Controller.clear();
    plant26Controller.tnawl5Plant26Controller.clear();
    plant26Controller.cmdSystemicityNISControllerPlant26.clear();
    plant26Controller.cmdSystemicityTNSControllerPlant26.clear();
    plant26Controller.cmdAdditionalNotesPlant26Controller.clear();
    plant26Controller.cbsdAdditionalNotesPlant26Controller.clear();
    plant26Controller.sbnPlant26Controller.clear();
    plant26Controller.msiPlant26Controller.clear();
    plant26Controller.selectedPlant26Cultivar.value = '';
    plant26Controller.whiteflyCountChoicePlant26.value = '';
    plant26Controller.selectedCmdSymptomSeverityPlant26.value = 0;
    plant26Controller.selectedCmdInfectionSourcePlant26.value = '';
    plant26Controller.selectedCmdLeafSymptomLocationPlant26.value = '';
    plant26Controller.selectedCBSDLeafSymptomSeverityPlant26.value = 0;
    plant26Controller.selectCBSDLeafSymptomLocationPlant26.value = '';
    plant26Controller.selectedCBSDStemSymptomSeverityPlant26.value = 0;
    plant26Controller.selectedCBSDRootSymptomSeverityPlant26.value = 0;
// Clear les booléens ou listes de choix
    plant26Controller.mosaicCMDSymptomsPlant26Checked.value = false;
    plant26Controller.leafDiscortionCMDSymptomsPlant26Checked.value = false;
    plant26Controller.veinClearingCMDSymptomsPlant26Checked.value = false;
    plant26Controller.chloroticBlotchCMDSymptomsPlant26Checked.value = false;
    plant26Controller.filiformsCMDSymptomsPlant26Checked.value = false;
    plant26Controller.diebackCMDSymptomsPlant26Checked.value = false;

    //Plant27
// Clear tous les champs liés à plant27Controller
    plant27Controller.tnawl1Plant27Controller.clear();
    plant27Controller.tnawl2Plant27Controller.clear();
    plant27Controller.tnawl3Plant27Controller.clear();
    plant27Controller.tnawl4Plant27Controller.clear();
    plant27Controller.tnawl5Plant27Controller.clear();
    plant27Controller.cmdSystemicityNISControllerPlant27.clear();
    plant27Controller.cmdSystemicityTNSControllerPlant27.clear();
    plant27Controller.cmdAdditionalNotesPlant27Controller.clear();
    plant27Controller.cbsdAdditionalNotesPlant27Controller.clear();
    plant27Controller.sbnPlant27Controller.clear();
    plant27Controller.msiPlant27Controller.clear();
    plant27Controller.selectedPlant27Cultivar.value = '';
    plant27Controller.whiteflyCountChoicePlant27.value = '';
    plant27Controller.selectedCmdSymptomSeverityPlant27.value = 0;
    plant27Controller.selectedCmdInfectionSourcePlant27.value = '';
    plant27Controller.selectedCmdLeafSymptomLocationPlant27.value = '';
    plant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value = 0;
    plant27Controller.selectCBSDLeafSymptomLocationPlant27.value = '';
    plant27Controller.selectedCBSDStemSymptomSeverityPlant27.value = 0;
    plant27Controller.selectedCBSDRootSymptomSeverityPlant27.value = 0;
// Clear les booléens ou listes de choix
    plant27Controller.mosaicCMDSymptomsPlant27Checked.value = false;
    plant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value = false;
    plant27Controller.veinClearingCMDSymptomsPlant27Checked.value = false;
    plant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value = false;
    plant27Controller.filiformsCMDSymptomsPlant27Checked.value = false;
    plant27Controller.diebackCMDSymptomsPlant27Checked.value = false;

    //Plant27
// Clear tous les champs liés à plant27Controller
    plant27Controller.tnawl1Plant27Controller.clear();
    plant27Controller.tnawl2Plant27Controller.clear();
    plant27Controller.tnawl3Plant27Controller.clear();
    plant27Controller.tnawl4Plant27Controller.clear();
    plant27Controller.tnawl5Plant27Controller.clear();
    plant27Controller.cmdSystemicityNISControllerPlant27.clear();
    plant27Controller.cmdSystemicityTNSControllerPlant27.clear();
    plant27Controller.cmdAdditionalNotesPlant27Controller.clear();
    plant27Controller.cbsdAdditionalNotesPlant27Controller.clear();
    plant27Controller.sbnPlant27Controller.clear();
    plant27Controller.msiPlant27Controller.clear();
    plant27Controller.selectedPlant27Cultivar.value = '';
    plant27Controller.whiteflyCountChoicePlant27.value = '';
    plant27Controller.selectedCmdSymptomSeverityPlant27.value = 0;
    plant27Controller.selectedCmdInfectionSourcePlant27.value = '';
    plant27Controller.selectedCmdLeafSymptomLocationPlant27.value = '';
    plant27Controller.selectedCBSDLeafSymptomSeverityPlant27.value = 0;
    plant27Controller.selectCBSDLeafSymptomLocationPlant27.value = '';
    plant27Controller.selectedCBSDStemSymptomSeverityPlant27.value = 0;
    plant27Controller.selectedCBSDRootSymptomSeverityPlant27.value = 0;
// Clear les booléens ou listes de choix
    plant27Controller.mosaicCMDSymptomsPlant27Checked.value = false;
    plant27Controller.leafDiscortionCMDSymptomsPlant27Checked.value = false;
    plant27Controller.veinClearingCMDSymptomsPlant27Checked.value = false;
    plant27Controller.chloroticBlotchCMDSymptomsPlant27Checked.value = false;
    plant27Controller.filiformsCMDSymptomsPlant27Checked.value = false;
    plant27Controller.diebackCMDSymptomsPlant27Checked.value = false;

    //Plant28
// Clear tous les champs liés à plant28Controller
    plant28Controller.tnawl1Plant28Controller.clear();
    plant28Controller.tnawl2Plant28Controller.clear();
    plant28Controller.tnawl3Plant28Controller.clear();
    plant28Controller.tnawl4Plant28Controller.clear();
    plant28Controller.tnawl5Plant28Controller.clear();
    plant28Controller.cmdSystemicityNISControllerPlant28.clear();
    plant28Controller.cmdSystemicityTNSControllerPlant28.clear();
    plant28Controller.cmdAdditionalNotesPlant28Controller.clear();
    plant28Controller.cbsdAdditionalNotesPlant28Controller.clear();
    plant28Controller.sbnPlant28Controller.clear();
    plant28Controller.msiPlant28Controller.clear();
    plant28Controller.selectedPlant28Cultivar.value = '';
    plant28Controller.whiteflyCountChoicePlant28.value = '';
    plant28Controller.selectedCmdSymptomSeverityPlant28.value = 0;
    plant28Controller.selectedCmdInfectionSourcePlant28.value = '';
    plant28Controller.selectedCmdLeafSymptomLocationPlant28.value = '';
    plant28Controller.selectedCBSDLeafSymptomSeverityPlant28.value = 0;
    plant28Controller.selectCBSDLeafSymptomLocationPlant28.value = '';
    plant28Controller.selectedCBSDStemSymptomSeverityPlant28.value = 0;
    plant28Controller.selectedCBSDRootSymptomSeverityPlant28.value = 0;
// Clear les booléens ou listes de choix
    plant28Controller.mosaicCMDSymptomsPlant28Checked.value = false;
    plant28Controller.leafDiscortionCMDSymptomsPlant28Checked.value = false;
    plant28Controller.veinClearingCMDSymptomsPlant28Checked.value = false;
    plant28Controller.chloroticBlotchCMDSymptomsPlant28Checked.value = false;
    plant28Controller.filiformsCMDSymptomsPlant28Checked.value = false;
    plant28Controller.diebackCMDSymptomsPlant28Checked.value = false;

    //Plant29
// Clear tous les champs liés à plant29Controller
    plant29Controller.tnawl1Plant29Controller.clear();
    plant29Controller.tnawl2Plant29Controller.clear();
    plant29Controller.tnawl3Plant29Controller.clear();
    plant29Controller.tnawl4Plant29Controller.clear();
    plant29Controller.tnawl5Plant29Controller.clear();
    plant29Controller.cmdSystemicityNISControllerPlant29.clear();
    plant29Controller.cmdSystemicityTNSControllerPlant29.clear();
    plant29Controller.cmdAdditionalNotesPlant29Controller.clear();
    plant29Controller.cbsdAdditionalNotesPlant29Controller.clear();
    plant29Controller.sbnPlant29Controller.clear();
    plant29Controller.msiPlant29Controller.clear();
    plant29Controller.selectedPlant29Cultivar.value = '';
    plant29Controller.whiteflyCountChoicePlant29.value = '';
    plant29Controller.selectedCmdSymptomSeverityPlant29.value = 0;
    plant29Controller.selectedCmdInfectionSourcePlant29.value = '';
    plant29Controller.selectedCmdLeafSymptomLocationPlant29.value = '';
    plant29Controller.selectedCBSDLeafSymptomSeverityPlant29.value = 0;
    plant29Controller.selectCBSDLeafSymptomLocationPlant29.value = '';
    plant29Controller.selectedCBSDStemSymptomSeverityPlant29.value = 0;
    plant29Controller.selectedCBSDRootSymptomSeverityPlant29.value = 0;
// Clear les booléens ou listes de choix
    plant29Controller.mosaicCMDSymptomsPlant29Checked.value = false;
    plant29Controller.leafDiscortionCMDSymptomsPlant29Checked.value = false;
    plant29Controller.veinClearingCMDSymptomsPlant29Checked.value = false;
    plant29Controller.chloroticBlotchCMDSymptomsPlant29Checked.value = false;
    plant29Controller.filiformsCMDSymptomsPlant29Checked.value = false;
    plant29Controller.diebackCMDSymptomsPlant29Checked.value = false;

    //Plant30
// Clear tous les champs liés à plant30Controller
    plant30Controller.tnawl1Plant30Controller.clear();
    plant30Controller.tnawl2Plant30Controller.clear();
    plant30Controller.tnawl3Plant30Controller.clear();
    plant30Controller.tnawl4Plant30Controller.clear();
    plant30Controller.tnawl5Plant30Controller.clear();
    plant30Controller.cmdSystemicityNISControllerPlant30.clear();
    plant30Controller.cmdSystemicityTNSControllerPlant30.clear();
    plant30Controller.cmdAdditionalNotesPlant30Controller.clear();
    plant30Controller.cbsdAdditionalNotesPlant30Controller.clear();
    plant30Controller.sbnPlant30Controller.clear();
    plant30Controller.msiPlant30Controller.clear();
    plant30Controller.selectedPlant30Cultivar.value = '';
    plant30Controller.whiteflyCountChoicePlant30.value = '';
    plant30Controller.selectedCmdSymptomSeverityPlant30.value = 0;
    plant30Controller.selectedCmdInfectionSourcePlant30.value = '';
    plant30Controller.selectedCmdLeafSymptomLocationPlant30.value = '';
    plant30Controller.selectedCBSDLeafSymptomSeverityPlant30.value = 0;
    plant30Controller.selectCBSDLeafSymptomLocationPlant30.value = '';
    plant30Controller.selectedCBSDStemSymptomSeverityPlant30.value = 0;
    plant30Controller.selectedCBSDRootSymptomSeverityPlant30.value = 0;
// Clear les booléens ou listes de choix
    plant30Controller.mosaicCMDSymptomsPlant30Checked.value = false;
    plant30Controller.leafDiscortionCMDSymptomsPlant30Checked.value = false;
    plant30Controller.veinClearingCMDSymptomsPlant30Checked.value = false;
    plant30Controller.chloroticBlotchCMDSymptomsPlant30Checked.value = false;
    plant30Controller.filiformsCMDSymptomsPlant30Checked.value = false;

    //For the Pictures
    imagePickerPlant1Controller.selectedImagePlant1Path.value = '';
    imagePickerPlant2Controller.selectedImagePlant2Path.value = '';
    imagePickerPlant3Controller.selectedImagePlant3Path.value = '';
    imagePickerPlant4Controller.selectedImagePlant4Path.value = '';
    imagePickerPlant5Controller.selectedImagePlant5Path.value = '';
    imagePickerPlant6Controller.selectedImagePlant6Path.value = '';
    imagePickerPlant7Controller.selectedImagePlant7Path.value = '';
    imagePickerPlant8Controller.selectedImagePlant8Path.value = '';
    imagePickerPlant9Controller.selectedImagePlant9Path.value = '';
    imagePickerPlant10Controller.selectedImagePlant10Path.value = '';
    imagePickerPlant11Controller.selectedImagePlant11Path.value = '';
    imagePickerPlant12Controller.selectedImagePlant12Path.value = '';
    imagePickerPlant13Controller.selectedImagePlant13Path.value = '';
    imagePickerPlant14Controller.selectedImagePlant14Path.value = '';
    imagePickerPlant15Controller.selectedImagePlant15Path.value = '';
    imagePickerPlant16Controller.selectedImagePlant16Path.value = '';
    imagePickerPlant17Controller.selectedImagePlant17Path.value = '';
    imagePickerPlant18Controller.selectedImagePlant18Path.value = '';
    imagePickerPlant19Controller.selectedImagePlant19Path.value = '';
    imagePickerPlant20Controller.selectedImagePlant20Path.value = '';
    imagePickerPlant21Controller.selectedImagePlant21Path.value = '';
    imagePickerPlant22Controller.selectedImagePlant22Path.value = '';
    imagePickerPlant23Controller.selectedImagePlant23Path.value = '';
    imagePickerPlant24Controller.selectedImagePlant24Path.value = '';
    imagePickerPlant25Controller.selectedImagePlant25Path.value = '';
    imagePickerPlant26Controller.selectedImagePlant26Path.value = '';
    imagePickerPlant27Controller.selectedImagePlant27Path.value = '';
    imagePickerPlant28Controller.selectedImagePlant28Path.value = '';
    imagePickerPlant29Controller.selectedImagePlant29Path.value = '';
    imagePickerPlant30Controller.selectedImagePlant30Path.value = '';
  }
}

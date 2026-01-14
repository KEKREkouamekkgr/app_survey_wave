class SurveyBananaModel {
  //InfoGeneral
  int? id;
  bool isSynced; //Sync
// Clé Etrangère
  int user_id;
  int crop_id;
  int disease_id;
  String tmController;
  String lfssController;
  String lfsfController;
  String dciController;
  String fnController;
  String formattedDatePage1;
  String formattedTime;
  String spaGPSAutoController;
  String latGPSAutoController;
  String longGPSAutoController;
  String altGPSAutoController;
  String accGPSAutoController;
  String? selectedOptionNorthSouth;
  String? dlaController;
  String? selectedOptionEastWest;
  String? dloController;
  String selectedInstitution;
  String selectedCountry;
  String selectedRegion;
  String selectedDistrict;
  String locationVillageController;
  int agroZone;
  String falGPSController;
  String dtslfsController;
  String ncfpslfsController;
  String cropAgeController;
  String interWithinFieldController;
  String cropAroundFieldController;
  int managedUnmanaged;
  int weediness;
  String productionType;
  String otherProductionTypeController;
  String afsController;
  String selectedFieldAreaUnit;
  String imageFarmPath;
  String imageFarmSize;

  //Plant01
  int totalSuckerNumberPlant1Controller;
  int surveyedSuckerPlant1Controller;
  String selectedOptionDiseaseStatePlant1;
  String no_symptomsPlant1;
  String bunchingPlant1;
  String dotDashSymptomsOnLeavesPlant1;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked;
  String selectedOptionSeverityScorePlant1;
  String selectedOptionVarietyPlant1;
  String localVarietyOtherPlant1Controller;
  String selectedImagePlant1Path;
  String selectedImagePlant1Size;
  int numberOfWinglessColoniesLeafSheathPlant1;
  int numberOfWingedColoniesLeafSheathPlant1;
  int numberOfWinglessColoniesNeckPlant1;
  int numberOfWingedColoniesNeckPlant1;
  int numberOfWinglessColoniesBaseOfPseudostemPlant1;
  int numberOfWingedColoniesBaseOfPseudostemPlant1;
  String selectedOptionCMVPlant1;
  String selectedOptionBSVPlant1;
  String selectedOptionBXWPlant1;
  String selectedOptionSigatokaPlant1;
  String selectedOptionFusariumWiltPlant1;
  String sampleCollectedPlant1Controller;

  //Plant02
  int totalSuckerNumberPlant2Controller;
  int surveyedSuckerPlant2Controller;
  String selectedOptionDiseaseStatePlant2;
  String no_symptomsPlant2;
  String bunchingPlant2;
  String dotDashSymptomsOnLeavesPlant2;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked;
  String selectedOptionSeverityScorePlant2;
  String selectedOptionVarietyPlant2;
  String localVarietyOtherPlant2Controller;
  String selectedImagePlant2Path;
  String selectedImagePlant2Size;
  int numberOfWinglessColoniesLeafSheathPlant2;
  int numberOfWingedColoniesLeafSheathPlant2;
  int numberOfWinglessColoniesNeckPlant2;
  int numberOfWingedColoniesNeckPlant2;
  int numberOfWinglessColoniesBaseOfPseudostemPlant2;
  int numberOfWingedColoniesBaseOfPseudostemPlant2;
  String selectedOptionCMVPlant2;
  String selectedOptionBSVPlant2;
  String selectedOptionBXWPlant2;
  String selectedOptionSigatokaPlant2;
  String selectedOptionFusariumWiltPlant2;
  String sampleCollectedPlant2Controller;

  //Plant03
  int totalSuckerNumberPlant3Controller;
  int surveyedSuckerPlant3Controller;
  String selectedOptionDiseaseStatePlant3;
  String no_symptomsPlant3;
  String bunchingPlant3;
  String dotDashSymptomsOnLeavesPlant3;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked;
  String selectedOptionSeverityScorePlant3;
  String selectedOptionVarietyPlant3;
  String localVarietyOtherPlant3Controller;
  String selectedImagePlant3Path;
  String selectedImagePlant3Size;
  int numberOfWinglessColoniesLeafSheathPlant3;
  int numberOfWingedColoniesLeafSheathPlant3;
  int numberOfWinglessColoniesNeckPlant3;
  int numberOfWingedColoniesNeckPlant3;
  int numberOfWinglessColoniesBaseOfPseudostemPlant3;
  int numberOfWingedColoniesBaseOfPseudostemPlant3;
  String selectedOptionCMVPlant3;
  String selectedOptionBSVPlant3;
  String selectedOptionBXWPlant3;
  String selectedOptionSigatokaPlant3;
  String selectedOptionFusariumWiltPlant3;
  String sampleCollectedPlant3Controller;

  //Plant04
  int totalSuckerNumberPlant4Controller;
  int surveyedSuckerPlant4Controller;
  String selectedOptionDiseaseStatePlant4;
  String no_symptomsPlant4;
  String bunchingPlant4;
  String dotDashSymptomsOnLeavesPlant4;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked;
  String selectedOptionSeverityScorePlant4;
  String selectedOptionVarietyPlant4;
  String localVarietyOtherPlant4Controller;
  String selectedImagePlant4Path;
  String selectedImagePlant4Size;
  int numberOfWinglessColoniesLeafSheathPlant4;
  int numberOfWingedColoniesLeafSheathPlant4;
  int numberOfWinglessColoniesNeckPlant4;
  int numberOfWingedColoniesNeckPlant4;
  int numberOfWinglessColoniesBaseOfPseudostemPlant4;
  int numberOfWingedColoniesBaseOfPseudostemPlant4;
  String selectedOptionCMVPlant4;
  String selectedOptionBSVPlant4;
  String selectedOptionBXWPlant4;
  String selectedOptionSigatokaPlant4;
  String selectedOptionFusariumWiltPlant4;
  String sampleCollectedPlant4Controller;

  //Plant05
  int totalSuckerNumberPlant5Controller;
  int surveyedSuckerPlant5Controller;
  String selectedOptionDiseaseStatePlant5;
  String no_symptomsPlant5;
  String bunchingPlant5;
  String dotDashSymptomsOnLeavesPlant5;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked;
  String selectedOptionSeverityScorePlant5;
  String selectedOptionVarietyPlant5;
  String localVarietyOtherPlant5Controller;
  String selectedImagePlant5Path;
  String selectedImagePlant5Size;
  int numberOfWinglessColoniesLeafSheathPlant5;
  int numberOfWingedColoniesLeafSheathPlant5;
  int numberOfWinglessColoniesNeckPlant5;
  int numberOfWingedColoniesNeckPlant5;
  int numberOfWinglessColoniesBaseOfPseudostemPlant5;
  int numberOfWingedColoniesBaseOfPseudostemPlant5;
  String selectedOptionCMVPlant5;
  String selectedOptionBSVPlant5;
  String selectedOptionBXWPlant5;
  String selectedOptionSigatokaPlant5;
  String selectedOptionFusariumWiltPlant5;
  String sampleCollectedPlant5Controller;

  //Plant06
  int totalSuckerNumberPlant6Controller;
  int surveyedSuckerPlant6Controller;
  String selectedOptionDiseaseStatePlant6;
  String no_symptomsPlant6;
  String bunchingPlant6;
  String dotDashSymptomsOnLeavesPlant6;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked;
  String selectedOptionSeverityScorePlant6;
  String selectedOptionVarietyPlant6;
  String localVarietyOtherPlant6Controller;
  String selectedImagePlant6Path;
  String selectedImagePlant6Size;
  int numberOfWinglessColoniesLeafSheathPlant6;
  int numberOfWingedColoniesLeafSheathPlant6;
  int numberOfWinglessColoniesNeckPlant6;
  int numberOfWingedColoniesNeckPlant6;
  int numberOfWinglessColoniesBaseOfPseudostemPlant6;
  int numberOfWingedColoniesBaseOfPseudostemPlant6;
  String selectedOptionCMVPlant6;
  String selectedOptionBSVPlant6;
  String selectedOptionBXWPlant6;
  String selectedOptionSigatokaPlant6;
  String selectedOptionFusariumWiltPlant6;
  String sampleCollectedPlant6Controller;

  //Plant07
  int totalSuckerNumberPlant7Controller;
  int surveyedSuckerPlant7Controller;
  String selectedOptionDiseaseStatePlant7;
  String no_symptomsPlant7;
  String bunchingPlant7;
  String dotDashSymptomsOnLeavesPlant7;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked;
  String selectedOptionSeverityScorePlant7;
  String selectedOptionVarietyPlant7;
  String localVarietyOtherPlant7Controller;
  String selectedImagePlant7Path;
  String selectedImagePlant7Size;
  int numberOfWinglessColoniesLeafSheathPlant7;
  int numberOfWingedColoniesLeafSheathPlant7;
  int numberOfWinglessColoniesNeckPlant7;
  int numberOfWingedColoniesNeckPlant7;
  int numberOfWinglessColoniesBaseOfPseudostemPlant7;
  int numberOfWingedColoniesBaseOfPseudostemPlant7;
  String selectedOptionCMVPlant7;
  String selectedOptionBSVPlant7;
  String selectedOptionBXWPlant7;
  String selectedOptionSigatokaPlant7;
  String selectedOptionFusariumWiltPlant7;
  String sampleCollectedPlant7Controller;

  //Plant08
  int totalSuckerNumberPlant8Controller;
  int surveyedSuckerPlant8Controller;
  String selectedOptionDiseaseStatePlant8;
  String no_symptomsPlant8;
  String bunchingPlant8;
  String dotDashSymptomsOnLeavesPlant8;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked;
  String selectedOptionSeverityScorePlant8;
  String selectedOptionVarietyPlant8;
  String localVarietyOtherPlant8Controller;
  String selectedImagePlant8Path;
  String selectedImagePlant8Size;
  int numberOfWinglessColoniesLeafSheathPlant8;
  int numberOfWingedColoniesLeafSheathPlant8;
  int numberOfWinglessColoniesNeckPlant8;
  int numberOfWingedColoniesNeckPlant8;
  int numberOfWinglessColoniesBaseOfPseudostemPlant8;
  int numberOfWingedColoniesBaseOfPseudostemPlant8;
  String selectedOptionCMVPlant8;
  String selectedOptionBSVPlant8;
  String selectedOptionBXWPlant8;
  String selectedOptionSigatokaPlant8;
  String selectedOptionFusariumWiltPlant8;
  String sampleCollectedPlant8Controller;

  //Plant09
  int totalSuckerNumberPlant9Controller;
  int surveyedSuckerPlant9Controller;
  String selectedOptionDiseaseStatePlant9;
  String no_symptomsPlant9;
  String bunchingPlant9;
  String dotDashSymptomsOnLeavesPlant9;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked;
  String selectedOptionSeverityScorePlant9;
  String selectedOptionVarietyPlant9;
  String localVarietyOtherPlant9Controller;
  String selectedImagePlant9Path;
  String selectedImagePlant9Size;
  int numberOfWinglessColoniesLeafSheathPlant9;
  int numberOfWingedColoniesLeafSheathPlant9;
  int numberOfWinglessColoniesNeckPlant9;
  int numberOfWingedColoniesNeckPlant9;
  int numberOfWinglessColoniesBaseOfPseudostemPlant9;
  int numberOfWingedColoniesBaseOfPseudostemPlant9;
  String selectedOptionCMVPlant9;
  String selectedOptionBSVPlant9;
  String selectedOptionBXWPlant9;
  String selectedOptionSigatokaPlant9;
  String selectedOptionFusariumWiltPlant9;
  String sampleCollectedPlant9Controller;

  //Plant10
  int totalSuckerNumberPlant10Controller;
  int surveyedSuckerPlant10Controller;
  String selectedOptionDiseaseStatePlant10;
  String no_symptomsPlant10;
  String bunchingPlant10;
  String dotDashSymptomsOnLeavesPlant10;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked;
  String selectedOptionSeverityScorePlant10;
  String selectedOptionVarietyPlant10;
  String localVarietyOtherPlant10Controller;
  String selectedImagePlant10Path;
  String selectedImagePlant10Size;
  int numberOfWinglessColoniesLeafSheathPlant10;
  int numberOfWingedColoniesLeafSheathPlant10;
  int numberOfWinglessColoniesNeckPlant10;
  int numberOfWingedColoniesNeckPlant10;
  int numberOfWinglessColoniesBaseOfPseudostemPlant10;
  int numberOfWingedColoniesBaseOfPseudostemPlant10;
  String selectedOptionCMVPlant10;
  String selectedOptionBSVPlant10;
  String selectedOptionBXWPlant10;
  String selectedOptionSigatokaPlant10;
  String selectedOptionFusariumWiltPlant10;
  String sampleCollectedPlant10Controller;

  //Plant11
  int totalSuckerNumberPlant11Controller;
  int surveyedSuckerPlant11Controller;
  String selectedOptionDiseaseStatePlant11;
  String no_symptomsPlant11;
  String bunchingPlant11;
  String dotDashSymptomsOnLeavesPlant11;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked;
  String selectedOptionSeverityScorePlant11;
  String selectedOptionVarietyPlant11;
  String localVarietyOtherPlant11Controller;
  String selectedImagePlant11Path;
  String selectedImagePlant11Size;
  int numberOfWinglessColoniesLeafSheathPlant11;
  int numberOfWingedColoniesLeafSheathPlant11;
  int numberOfWinglessColoniesNeckPlant11;
  int numberOfWingedColoniesNeckPlant11;
  int numberOfWinglessColoniesBaseOfPseudostemPlant11;
  int numberOfWingedColoniesBaseOfPseudostemPlant11;
  String selectedOptionCMVPlant11;
  String selectedOptionBSVPlant11;
  String selectedOptionBXWPlant11;
  String selectedOptionSigatokaPlant11;
  String selectedOptionFusariumWiltPlant11;
  String sampleCollectedPlant11Controller;

  //Plant12
  int totalSuckerNumberPlant12Controller;
  int surveyedSuckerPlant12Controller;
  String selectedOptionDiseaseStatePlant12;
  String no_symptomsPlant12;
  String bunchingPlant12;
  String dotDashSymptomsOnLeavesPlant12;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked;
  String selectedOptionSeverityScorePlant12;
  String selectedOptionVarietyPlant12;
  String localVarietyOtherPlant12Controller;
  String selectedImagePlant12Path;
  String selectedImagePlant12Size;
  int numberOfWinglessColoniesLeafSheathPlant12;
  int numberOfWingedColoniesLeafSheathPlant12;
  int numberOfWinglessColoniesNeckPlant12;
  int numberOfWingedColoniesNeckPlant12;
  int numberOfWinglessColoniesBaseOfPseudostemPlant12;
  int numberOfWingedColoniesBaseOfPseudostemPlant12;
  String selectedOptionCMVPlant12;
  String selectedOptionBSVPlant12;
  String selectedOptionBXWPlant12;
  String selectedOptionSigatokaPlant12;
  String selectedOptionFusariumWiltPlant12;
  String sampleCollectedPlant12Controller;

  //Plant13
  int totalSuckerNumberPlant13Controller;
  int surveyedSuckerPlant13Controller;
  String selectedOptionDiseaseStatePlant13;
  String no_symptomsPlant13;
  String bunchingPlant13;
  String dotDashSymptomsOnLeavesPlant13;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked;
  String selectedOptionSeverityScorePlant13;
  String selectedOptionVarietyPlant13;
  String localVarietyOtherPlant13Controller;
  String selectedImagePlant13Path;
  String selectedImagePlant13Size;
  int numberOfWinglessColoniesLeafSheathPlant13;
  int numberOfWingedColoniesLeafSheathPlant13;
  int numberOfWinglessColoniesNeckPlant13;
  int numberOfWingedColoniesNeckPlant13;
  int numberOfWinglessColoniesBaseOfPseudostemPlant13;
  int numberOfWingedColoniesBaseOfPseudostemPlant13;
  String selectedOptionCMVPlant13;
  String selectedOptionBSVPlant13;
  String selectedOptionBXWPlant13;
  String selectedOptionSigatokaPlant13;
  String selectedOptionFusariumWiltPlant13;
  String sampleCollectedPlant13Controller;

  //Plant14
  int totalSuckerNumberPlant14Controller;
  int surveyedSuckerPlant14Controller;
  String selectedOptionDiseaseStatePlant14;
  String no_symptomsPlant14;
  String bunchingPlant14;
  String dotDashSymptomsOnLeavesPlant14;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked;
  String selectedOptionSeverityScorePlant14;
  String selectedOptionVarietyPlant14;
  String localVarietyOtherPlant14Controller;
  String selectedImagePlant14Path;
  String selectedImagePlant14Size;
  int numberOfWinglessColoniesLeafSheathPlant14;
  int numberOfWingedColoniesLeafSheathPlant14;
  int numberOfWinglessColoniesNeckPlant14;
  int numberOfWingedColoniesNeckPlant14;
  int numberOfWinglessColoniesBaseOfPseudostemPlant14;
  int numberOfWingedColoniesBaseOfPseudostemPlant14;
  String selectedOptionCMVPlant14;
  String selectedOptionBSVPlant14;
  String selectedOptionBXWPlant14;
  String selectedOptionSigatokaPlant14;
  String selectedOptionFusariumWiltPlant14;
  String sampleCollectedPlant14Controller;

  //Plant15
  int totalSuckerNumberPlant15Controller;
  int surveyedSuckerPlant15Controller;
  String selectedOptionDiseaseStatePlant15;
  String no_symptomsPlant15;
  String bunchingPlant15;
  String dotDashSymptomsOnLeavesPlant15;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked;
  String selectedOptionSeverityScorePlant15;
  String selectedOptionVarietyPlant15;
  String localVarietyOtherPlant15Controller;
  String selectedImagePlant15Path;
  String selectedImagePlant15Size;
  int numberOfWinglessColoniesLeafSheathPlant15;
  int numberOfWingedColoniesLeafSheathPlant15;
  int numberOfWinglessColoniesNeckPlant15;
  int numberOfWingedColoniesNeckPlant15;
  int numberOfWinglessColoniesBaseOfPseudostemPlant15;
  int numberOfWingedColoniesBaseOfPseudostemPlant15;
  String selectedOptionCMVPlant15;
  String selectedOptionBSVPlant15;
  String selectedOptionBXWPlant15;
  String selectedOptionSigatokaPlant15;
  String selectedOptionFusariumWiltPlant15;
  String sampleCollectedPlant15Controller;

  //Plant16
  int totalSuckerNumberPlant16Controller;
  int surveyedSuckerPlant16Controller;
  String selectedOptionDiseaseStatePlant16;
  String no_symptomsPlant16;
  String bunchingPlant16;
  String dotDashSymptomsOnLeavesPlant16;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked;
  String selectedOptionSeverityScorePlant16;
  String selectedOptionVarietyPlant16;
  String localVarietyOtherPlant16Controller;
  String selectedImagePlant16Path;
  String selectedImagePlant16Size;
  int numberOfWinglessColoniesLeafSheathPlant16;
  int numberOfWingedColoniesLeafSheathPlant16;
  int numberOfWinglessColoniesNeckPlant16;
  int numberOfWingedColoniesNeckPlant16;
  int numberOfWinglessColoniesBaseOfPseudostemPlant16;
  int numberOfWingedColoniesBaseOfPseudostemPlant16;
  String selectedOptionCMVPlant16;
  String selectedOptionBSVPlant16;
  String selectedOptionBXWPlant16;
  String selectedOptionSigatokaPlant16;
  String selectedOptionFusariumWiltPlant16;
  String sampleCollectedPlant16Controller;

  //Plant17
  int totalSuckerNumberPlant17Controller;
  int surveyedSuckerPlant17Controller;
  String selectedOptionDiseaseStatePlant17;
  String no_symptomsPlant17;
  String bunchingPlant17;
  String dotDashSymptomsOnLeavesPlant17;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked;
  String selectedOptionSeverityScorePlant17;
  String selectedOptionVarietyPlant17;
  String localVarietyOtherPlant17Controller;
  String selectedImagePlant17Path;
  String selectedImagePlant17Size;
  int numberOfWinglessColoniesLeafSheathPlant17;
  int numberOfWingedColoniesLeafSheathPlant17;
  int numberOfWinglessColoniesNeckPlant17;
  int numberOfWingedColoniesNeckPlant17;
  int numberOfWinglessColoniesBaseOfPseudostemPlant17;
  int numberOfWingedColoniesBaseOfPseudostemPlant17;
  String selectedOptionCMVPlant17;
  String selectedOptionBSVPlant17;
  String selectedOptionBXWPlant17;
  String selectedOptionSigatokaPlant17;
  String selectedOptionFusariumWiltPlant17;
  String sampleCollectedPlant17Controller;

  //Plant18
  int totalSuckerNumberPlant18Controller;
  int surveyedSuckerPlant18Controller;
  String selectedOptionDiseaseStatePlant18;
  String no_symptomsPlant18;
  String bunchingPlant18;
  String dotDashSymptomsOnLeavesPlant18;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked;
  String selectedOptionSeverityScorePlant18;
  String selectedOptionVarietyPlant18;
  String localVarietyOtherPlant18Controller;
  String selectedImagePlant18Path;
  String selectedImagePlant18Size;
  int numberOfWinglessColoniesLeafSheathPlant18;
  int numberOfWingedColoniesLeafSheathPlant18;
  int numberOfWinglessColoniesNeckPlant18;
  int numberOfWingedColoniesNeckPlant18;
  int numberOfWinglessColoniesBaseOfPseudostemPlant18;
  int numberOfWingedColoniesBaseOfPseudostemPlant18;
  String selectedOptionCMVPlant18;
  String selectedOptionBSVPlant18;
  String selectedOptionBXWPlant18;
  String selectedOptionSigatokaPlant18;
  String selectedOptionFusariumWiltPlant18;
  String sampleCollectedPlant18Controller;

  //Plant19
  int totalSuckerNumberPlant19Controller;
  int surveyedSuckerPlant19Controller;
  String selectedOptionDiseaseStatePlant19;
  String no_symptomsPlant19;
  String bunchingPlant19;
  String dotDashSymptomsOnLeavesPlant19;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked;
  String selectedOptionSeverityScorePlant19;
  String selectedOptionVarietyPlant19;
  String localVarietyOtherPlant19Controller;
  String selectedImagePlant19Path;
  String selectedImagePlant19Size;
  int numberOfWinglessColoniesLeafSheathPlant19;
  int numberOfWingedColoniesLeafSheathPlant19;
  int numberOfWinglessColoniesNeckPlant19;
  int numberOfWingedColoniesNeckPlant19;
  int numberOfWinglessColoniesBaseOfPseudostemPlant19;
  int numberOfWingedColoniesBaseOfPseudostemPlant19;
  String selectedOptionCMVPlant19;
  String selectedOptionBSVPlant19;
  String selectedOptionBXWPlant19;
  String selectedOptionSigatokaPlant19;
  String selectedOptionFusariumWiltPlant19;
  String sampleCollectedPlant19Controller;

  //Plant20
  int totalSuckerNumberPlant20Controller;
  int surveyedSuckerPlant20Controller;
  String selectedOptionDiseaseStatePlant20;
  String no_symptomsPlant20;
  String bunchingPlant20;
  String dotDashSymptomsOnLeavesPlant20;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked;
  String selectedOptionSeverityScorePlant20;
  String selectedOptionVarietyPlant20;
  String localVarietyOtherPlant20Controller;
  String selectedImagePlant20Path;
  String selectedImagePlant20Size;
  int numberOfWinglessColoniesLeafSheathPlant20;
  int numberOfWingedColoniesLeafSheathPlant20;
  int numberOfWinglessColoniesNeckPlant20;
  int numberOfWingedColoniesNeckPlant20;
  int numberOfWinglessColoniesBaseOfPseudostemPlant20;
  int numberOfWingedColoniesBaseOfPseudostemPlant20;
  String selectedOptionCMVPlant20;
  String selectedOptionBSVPlant20;
  String selectedOptionBXWPlant20;
  String selectedOptionSigatokaPlant20;
  String selectedOptionFusariumWiltPlant20;
  String sampleCollectedPlant20Controller;
  //Constructor
  SurveyBananaModel({
    //InfoGeneral
    this.id,
    this.isSynced = false, // Valeur par défaut à false
    required this.user_id,
    required this.tmController,
    required this.lfssController,
    required this.lfsfController,
    required this.dciController,
    required this.fnController,
    required this.formattedDatePage1,
    required this.formattedTime,
    required this.spaGPSAutoController,
    required this.latGPSAutoController,
    required this.longGPSAutoController,
    required this.altGPSAutoController,
    required this.accGPSAutoController,
    this.selectedOptionNorthSouth,
    this.dlaController,
    this.selectedOptionEastWest,
    this.dloController,
    required this.selectedInstitution,
    required this.selectedCountry,
    required this.selectedRegion,
    required this.selectedDistrict,
    required this.locationVillageController,
    required this.agroZone,
    required this.falGPSController,
    required this.dtslfsController,
    required this.ncfpslfsController,
    required this.cropAgeController,
    required this.interWithinFieldController,
    required this.cropAroundFieldController,
    required this.managedUnmanaged,
    required this.weediness,
    required this.productionType,
    required this.afsController,
    required this.selectedFieldAreaUnit,
    required this.otherProductionTypeController,
    required this.imageFarmPath,
    required this.imageFarmSize,
    required this.crop_id,
    required this.disease_id,

    // Plant01
    required this.totalSuckerNumberPlant1Controller,
    required this.surveyedSuckerPlant1Controller,
    required this.selectedOptionDiseaseStatePlant1,
    required this.no_symptomsPlant1,
    required this.bunchingPlant1,
    required this.dotDashSymptomsOnLeavesPlant1,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked,
    required this.selectedOptionSeverityScorePlant1,
    required this.selectedOptionVarietyPlant1,
    required this.localVarietyOtherPlant1Controller,
    required this.selectedImagePlant1Path,
    required this.selectedImagePlant1Size,
    required this.numberOfWinglessColoniesLeafSheathPlant1,
    required this.numberOfWingedColoniesLeafSheathPlant1,
    required this.numberOfWinglessColoniesNeckPlant1,
    required this.numberOfWingedColoniesNeckPlant1,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant1,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant1,
    required this.selectedOptionCMVPlant1,
    required this.selectedOptionBSVPlant1,
    required this.selectedOptionBXWPlant1,
    required this.selectedOptionSigatokaPlant1,
    required this.selectedOptionFusariumWiltPlant1,
    required this.sampleCollectedPlant1Controller,

    // Plant02
    required this.totalSuckerNumberPlant2Controller,
    required this.surveyedSuckerPlant2Controller,
    required this.selectedOptionDiseaseStatePlant2,
    required this.no_symptomsPlant2,
    required this.bunchingPlant2,
    required this.dotDashSymptomsOnLeavesPlant2,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked,
    required this.selectedOptionSeverityScorePlant2,
    required this.selectedOptionVarietyPlant2,
    required this.localVarietyOtherPlant2Controller,
    required this.selectedImagePlant2Path,
    required this.selectedImagePlant2Size,
    required this.numberOfWinglessColoniesLeafSheathPlant2,
    required this.numberOfWingedColoniesLeafSheathPlant2,
    required this.numberOfWinglessColoniesNeckPlant2,
    required this.numberOfWingedColoniesNeckPlant2,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant2,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant2,
    required this.selectedOptionCMVPlant2,
    required this.selectedOptionBSVPlant2,
    required this.selectedOptionBXWPlant2,
    required this.selectedOptionSigatokaPlant2,
    required this.selectedOptionFusariumWiltPlant2,
    required this.sampleCollectedPlant2Controller,

    // Plant03
    required this.totalSuckerNumberPlant3Controller,
    required this.surveyedSuckerPlant3Controller,
    required this.selectedOptionDiseaseStatePlant3,
    required this.no_symptomsPlant3,
    required this.bunchingPlant3,
    required this.dotDashSymptomsOnLeavesPlant3,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked,
    required this.selectedOptionSeverityScorePlant3,
    required this.selectedOptionVarietyPlant3,
    required this.localVarietyOtherPlant3Controller,
    required this.selectedImagePlant3Path,
    required this.selectedImagePlant3Size,
    required this.numberOfWinglessColoniesLeafSheathPlant3,
    required this.numberOfWingedColoniesLeafSheathPlant3,
    required this.numberOfWinglessColoniesNeckPlant3,
    required this.numberOfWingedColoniesNeckPlant3,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant3,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant3,
    required this.selectedOptionCMVPlant3,
    required this.selectedOptionBSVPlant3,
    required this.selectedOptionBXWPlant3,
    required this.selectedOptionSigatokaPlant3,
    required this.selectedOptionFusariumWiltPlant3,
    required this.sampleCollectedPlant3Controller,

    // Plant04
    required this.totalSuckerNumberPlant4Controller,
    required this.surveyedSuckerPlant4Controller,
    required this.selectedOptionDiseaseStatePlant4,
    required this.no_symptomsPlant4,
    required this.bunchingPlant4,
    required this.dotDashSymptomsOnLeavesPlant4,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked,
    required this.selectedOptionSeverityScorePlant4,
    required this.selectedOptionVarietyPlant4,
    required this.localVarietyOtherPlant4Controller,
    required this.selectedImagePlant4Path,
    required this.selectedImagePlant4Size,
    required this.numberOfWinglessColoniesLeafSheathPlant4,
    required this.numberOfWingedColoniesLeafSheathPlant4,
    required this.numberOfWinglessColoniesNeckPlant4,
    required this.numberOfWingedColoniesNeckPlant4,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant4,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant4,
    required this.selectedOptionCMVPlant4,
    required this.selectedOptionBSVPlant4,
    required this.selectedOptionBXWPlant4,
    required this.selectedOptionSigatokaPlant4,
    required this.selectedOptionFusariumWiltPlant4,
    required this.sampleCollectedPlant4Controller,

    // Plant05
    required this.totalSuckerNumberPlant5Controller,
    required this.surveyedSuckerPlant5Controller,
    required this.selectedOptionDiseaseStatePlant5,
    required this.no_symptomsPlant5,
    required this.bunchingPlant5,
    required this.dotDashSymptomsOnLeavesPlant5,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked,
    required this.selectedOptionSeverityScorePlant5,
    required this.selectedOptionVarietyPlant5,
    required this.localVarietyOtherPlant5Controller,
    required this.selectedImagePlant5Path,
    required this.selectedImagePlant5Size,
    required this.numberOfWinglessColoniesLeafSheathPlant5,
    required this.numberOfWingedColoniesLeafSheathPlant5,
    required this.numberOfWinglessColoniesNeckPlant5,
    required this.numberOfWingedColoniesNeckPlant5,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant5,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant5,
    required this.selectedOptionCMVPlant5,
    required this.selectedOptionBSVPlant5,
    required this.selectedOptionBXWPlant5,
    required this.selectedOptionSigatokaPlant5,
    required this.selectedOptionFusariumWiltPlant5,
    required this.sampleCollectedPlant5Controller,

    // Plant06
    required this.totalSuckerNumberPlant6Controller,
    required this.surveyedSuckerPlant6Controller,
    required this.selectedOptionDiseaseStatePlant6,
    required this.no_symptomsPlant6,
    required this.bunchingPlant6,
    required this.dotDashSymptomsOnLeavesPlant6,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked,
    required this.selectedOptionSeverityScorePlant6,
    required this.selectedOptionVarietyPlant6,
    required this.localVarietyOtherPlant6Controller,
    required this.selectedImagePlant6Path,
    required this.selectedImagePlant6Size,
    required this.numberOfWinglessColoniesLeafSheathPlant6,
    required this.numberOfWingedColoniesLeafSheathPlant6,
    required this.numberOfWinglessColoniesNeckPlant6,
    required this.numberOfWingedColoniesNeckPlant6,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant6,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant6,
    required this.selectedOptionCMVPlant6,
    required this.selectedOptionBSVPlant6,
    required this.selectedOptionBXWPlant6,
    required this.selectedOptionSigatokaPlant6,
    required this.selectedOptionFusariumWiltPlant6,
    required this.sampleCollectedPlant6Controller,

    // Plant07
    required this.totalSuckerNumberPlant7Controller,
    required this.surveyedSuckerPlant7Controller,
    required this.selectedOptionDiseaseStatePlant7,
    required this.no_symptomsPlant7,
    required this.bunchingPlant7,
    required this.dotDashSymptomsOnLeavesPlant7,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked,
    required this.selectedOptionSeverityScorePlant7,
    required this.selectedOptionVarietyPlant7,
    required this.localVarietyOtherPlant7Controller,
    required this.selectedImagePlant7Path,
    required this.selectedImagePlant7Size,
    required this.numberOfWinglessColoniesLeafSheathPlant7,
    required this.numberOfWingedColoniesLeafSheathPlant7,
    required this.numberOfWinglessColoniesNeckPlant7,
    required this.numberOfWingedColoniesNeckPlant7,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant7,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant7,
    required this.selectedOptionCMVPlant7,
    required this.selectedOptionBSVPlant7,
    required this.selectedOptionBXWPlant7,
    required this.selectedOptionSigatokaPlant7,
    required this.selectedOptionFusariumWiltPlant7,
    required this.sampleCollectedPlant7Controller,

    // Plant08
    required this.totalSuckerNumberPlant8Controller,
    required this.surveyedSuckerPlant8Controller,
    required this.selectedOptionDiseaseStatePlant8,
    required this.no_symptomsPlant8,
    required this.bunchingPlant8,
    required this.dotDashSymptomsOnLeavesPlant8,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked,
    required this.selectedOptionSeverityScorePlant8,
    required this.selectedOptionVarietyPlant8,
    required this.localVarietyOtherPlant8Controller,
    required this.selectedImagePlant8Path,
    required this.selectedImagePlant8Size,
    required this.numberOfWinglessColoniesLeafSheathPlant8,
    required this.numberOfWingedColoniesLeafSheathPlant8,
    required this.numberOfWinglessColoniesNeckPlant8,
    required this.numberOfWingedColoniesNeckPlant8,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant8,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant8,
    required this.selectedOptionCMVPlant8,
    required this.selectedOptionBSVPlant8,
    required this.selectedOptionBXWPlant8,
    required this.selectedOptionSigatokaPlant8,
    required this.selectedOptionFusariumWiltPlant8,
    required this.sampleCollectedPlant8Controller,

    // Plant09
    required this.totalSuckerNumberPlant9Controller,
    required this.surveyedSuckerPlant9Controller,
    required this.selectedOptionDiseaseStatePlant9,
    required this.no_symptomsPlant9,
    required this.bunchingPlant9,
    required this.dotDashSymptomsOnLeavesPlant9,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked,
    required this.selectedOptionSeverityScorePlant9,
    required this.selectedOptionVarietyPlant9,
    required this.localVarietyOtherPlant9Controller,
    required this.selectedImagePlant9Path,
    required this.selectedImagePlant9Size,
    required this.numberOfWinglessColoniesLeafSheathPlant9,
    required this.numberOfWingedColoniesLeafSheathPlant9,
    required this.numberOfWinglessColoniesNeckPlant9,
    required this.numberOfWingedColoniesNeckPlant9,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant9,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant9,
    required this.selectedOptionCMVPlant9,
    required this.selectedOptionBSVPlant9,
    required this.selectedOptionBXWPlant9,
    required this.selectedOptionSigatokaPlant9,
    required this.selectedOptionFusariumWiltPlant9,
    required this.sampleCollectedPlant9Controller,

    // Plant10
    required this.totalSuckerNumberPlant10Controller,
    required this.surveyedSuckerPlant10Controller,
    required this.selectedOptionDiseaseStatePlant10,
    required this.no_symptomsPlant10,
    required this.bunchingPlant10,
    required this.dotDashSymptomsOnLeavesPlant10,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked,
    required this.selectedOptionSeverityScorePlant10,
    required this.selectedOptionVarietyPlant10,
    required this.localVarietyOtherPlant10Controller,
    required this.selectedImagePlant10Path,
    required this.selectedImagePlant10Size,
    required this.numberOfWinglessColoniesLeafSheathPlant10,
    required this.numberOfWingedColoniesLeafSheathPlant10,
    required this.numberOfWinglessColoniesNeckPlant10,
    required this.numberOfWingedColoniesNeckPlant10,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant10,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant10,
    required this.selectedOptionCMVPlant10,
    required this.selectedOptionBSVPlant10,
    required this.selectedOptionBXWPlant10,
    required this.selectedOptionSigatokaPlant10,
    required this.selectedOptionFusariumWiltPlant10,
    required this.sampleCollectedPlant10Controller,

    // Plant11
    required this.totalSuckerNumberPlant11Controller,
    required this.surveyedSuckerPlant11Controller,
    required this.selectedOptionDiseaseStatePlant11,
    required this.no_symptomsPlant11,
    required this.bunchingPlant11,
    required this.dotDashSymptomsOnLeavesPlant11,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked,
    required this.selectedOptionSeverityScorePlant11,
    required this.selectedOptionVarietyPlant11,
    required this.localVarietyOtherPlant11Controller,
    required this.selectedImagePlant11Path,
    required this.selectedImagePlant11Size,
    required this.numberOfWinglessColoniesLeafSheathPlant11,
    required this.numberOfWingedColoniesLeafSheathPlant11,
    required this.numberOfWinglessColoniesNeckPlant11,
    required this.numberOfWingedColoniesNeckPlant11,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant11,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant11,
    required this.selectedOptionCMVPlant11,
    required this.selectedOptionBSVPlant11,
    required this.selectedOptionBXWPlant11,
    required this.selectedOptionSigatokaPlant11,
    required this.selectedOptionFusariumWiltPlant11,
    required this.sampleCollectedPlant11Controller,

    // Plant12
    required this.totalSuckerNumberPlant12Controller,
    required this.surveyedSuckerPlant12Controller,
    required this.selectedOptionDiseaseStatePlant12,
    required this.no_symptomsPlant12,
    required this.bunchingPlant12,
    required this.dotDashSymptomsOnLeavesPlant12,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked,
    required this.selectedOptionSeverityScorePlant12,
    required this.selectedOptionVarietyPlant12,
    required this.localVarietyOtherPlant12Controller,
    required this.selectedImagePlant12Path,
    required this.selectedImagePlant12Size,
    required this.numberOfWinglessColoniesLeafSheathPlant12,
    required this.numberOfWingedColoniesLeafSheathPlant12,
    required this.numberOfWinglessColoniesNeckPlant12,
    required this.numberOfWingedColoniesNeckPlant12,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant12,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant12,
    required this.selectedOptionCMVPlant12,
    required this.selectedOptionBSVPlant12,
    required this.selectedOptionBXWPlant12,
    required this.selectedOptionSigatokaPlant12,
    required this.selectedOptionFusariumWiltPlant12,
    required this.sampleCollectedPlant12Controller,

    // Plant13
    required this.totalSuckerNumberPlant13Controller,
    required this.surveyedSuckerPlant13Controller,
    required this.selectedOptionDiseaseStatePlant13,
    required this.no_symptomsPlant13,
    required this.bunchingPlant13,
    required this.dotDashSymptomsOnLeavesPlant13,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked,
    required this.selectedOptionSeverityScorePlant13,
    required this.selectedOptionVarietyPlant13,
    required this.localVarietyOtherPlant13Controller,
    required this.selectedImagePlant13Path,
    required this.selectedImagePlant13Size,
    required this.numberOfWinglessColoniesLeafSheathPlant13,
    required this.numberOfWingedColoniesLeafSheathPlant13,
    required this.numberOfWinglessColoniesNeckPlant13,
    required this.numberOfWingedColoniesNeckPlant13,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant13,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant13,
    required this.selectedOptionCMVPlant13,
    required this.selectedOptionBSVPlant13,
    required this.selectedOptionBXWPlant13,
    required this.selectedOptionSigatokaPlant13,
    required this.selectedOptionFusariumWiltPlant13,
    required this.sampleCollectedPlant13Controller,

    // Plant14
    required this.totalSuckerNumberPlant14Controller,
    required this.surveyedSuckerPlant14Controller,
    required this.selectedOptionDiseaseStatePlant14,
    required this.no_symptomsPlant14,
    required this.bunchingPlant14,
    required this.dotDashSymptomsOnLeavesPlant14,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked,
    required this.selectedOptionSeverityScorePlant14,
    required this.selectedOptionVarietyPlant14,
    required this.localVarietyOtherPlant14Controller,
    required this.selectedImagePlant14Path,
    required this.selectedImagePlant14Size,
    required this.numberOfWinglessColoniesLeafSheathPlant14,
    required this.numberOfWingedColoniesLeafSheathPlant14,
    required this.numberOfWinglessColoniesNeckPlant14,
    required this.numberOfWingedColoniesNeckPlant14,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant14,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant14,
    required this.selectedOptionCMVPlant14,
    required this.selectedOptionBSVPlant14,
    required this.selectedOptionBXWPlant14,
    required this.selectedOptionSigatokaPlant14,
    required this.selectedOptionFusariumWiltPlant14,
    required this.sampleCollectedPlant14Controller,

    // Plant15
    required this.totalSuckerNumberPlant15Controller,
    required this.surveyedSuckerPlant15Controller,
    required this.selectedOptionDiseaseStatePlant15,
    required this.no_symptomsPlant15,
    required this.bunchingPlant15,
    required this.dotDashSymptomsOnLeavesPlant15,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked,
    required this.selectedOptionSeverityScorePlant15,
    required this.selectedOptionVarietyPlant15,
    required this.localVarietyOtherPlant15Controller,
    required this.selectedImagePlant15Path,
    required this.selectedImagePlant15Size,
    required this.numberOfWinglessColoniesLeafSheathPlant15,
    required this.numberOfWingedColoniesLeafSheathPlant15,
    required this.numberOfWinglessColoniesNeckPlant15,
    required this.numberOfWingedColoniesNeckPlant15,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant15,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant15,
    required this.selectedOptionCMVPlant15,
    required this.selectedOptionBSVPlant15,
    required this.selectedOptionBXWPlant15,
    required this.selectedOptionSigatokaPlant15,
    required this.selectedOptionFusariumWiltPlant15,
    required this.sampleCollectedPlant15Controller,

    // Plant16
    required this.totalSuckerNumberPlant16Controller,
    required this.surveyedSuckerPlant16Controller,
    required this.selectedOptionDiseaseStatePlant16,
    required this.no_symptomsPlant16,
    required this.bunchingPlant16,
    required this.dotDashSymptomsOnLeavesPlant16,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked,
    required this.selectedOptionSeverityScorePlant16,
    required this.selectedOptionVarietyPlant16,
    required this.localVarietyOtherPlant16Controller,
    required this.selectedImagePlant16Path,
    required this.selectedImagePlant16Size,
    required this.numberOfWinglessColoniesLeafSheathPlant16,
    required this.numberOfWingedColoniesLeafSheathPlant16,
    required this.numberOfWinglessColoniesNeckPlant16,
    required this.numberOfWingedColoniesNeckPlant16,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant16,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant16,
    required this.selectedOptionCMVPlant16,
    required this.selectedOptionBSVPlant16,
    required this.selectedOptionBXWPlant16,
    required this.selectedOptionSigatokaPlant16,
    required this.selectedOptionFusariumWiltPlant16,
    required this.sampleCollectedPlant16Controller,

    // Plant17
    required this.totalSuckerNumberPlant17Controller,
    required this.surveyedSuckerPlant17Controller,
    required this.selectedOptionDiseaseStatePlant17,
    required this.no_symptomsPlant17,
    required this.bunchingPlant17,
    required this.dotDashSymptomsOnLeavesPlant17,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked,
    required this.selectedOptionSeverityScorePlant17,
    required this.selectedOptionVarietyPlant17,
    required this.localVarietyOtherPlant17Controller,
    required this.selectedImagePlant17Path,
    required this.selectedImagePlant17Size,
    required this.numberOfWinglessColoniesLeafSheathPlant17,
    required this.numberOfWingedColoniesLeafSheathPlant17,
    required this.numberOfWinglessColoniesNeckPlant17,
    required this.numberOfWingedColoniesNeckPlant17,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant17,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant17,
    required this.selectedOptionCMVPlant17,
    required this.selectedOptionBSVPlant17,
    required this.selectedOptionBXWPlant17,
    required this.selectedOptionSigatokaPlant17,
    required this.selectedOptionFusariumWiltPlant17,
    required this.sampleCollectedPlant17Controller,

    // Plant18
    required this.totalSuckerNumberPlant18Controller,
    required this.surveyedSuckerPlant18Controller,
    required this.selectedOptionDiseaseStatePlant18,
    required this.no_symptomsPlant18,
    required this.bunchingPlant18,
    required this.dotDashSymptomsOnLeavesPlant18,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked,
    required this.selectedOptionSeverityScorePlant18,
    required this.selectedOptionVarietyPlant18,
    required this.localVarietyOtherPlant18Controller,
    required this.selectedImagePlant18Path,
    required this.selectedImagePlant18Size,
    required this.numberOfWinglessColoniesLeafSheathPlant18,
    required this.numberOfWingedColoniesLeafSheathPlant18,
    required this.numberOfWinglessColoniesNeckPlant18,
    required this.numberOfWingedColoniesNeckPlant18,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant18,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant18,
    required this.selectedOptionCMVPlant18,
    required this.selectedOptionBSVPlant18,
    required this.selectedOptionBXWPlant18,
    required this.selectedOptionSigatokaPlant18,
    required this.selectedOptionFusariumWiltPlant18,
    required this.sampleCollectedPlant18Controller,

    // Plant19
    required this.totalSuckerNumberPlant19Controller,
    required this.surveyedSuckerPlant19Controller,
    required this.selectedOptionDiseaseStatePlant19,
    required this.no_symptomsPlant19,
    required this.bunchingPlant19,
    required this.dotDashSymptomsOnLeavesPlant19,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked,
    required this.selectedOptionSeverityScorePlant19,
    required this.selectedOptionVarietyPlant19,
    required this.localVarietyOtherPlant19Controller,
    required this.selectedImagePlant19Path,
    required this.selectedImagePlant19Size,
    required this.numberOfWinglessColoniesLeafSheathPlant19,
    required this.numberOfWingedColoniesLeafSheathPlant19,
    required this.numberOfWinglessColoniesNeckPlant19,
    required this.numberOfWingedColoniesNeckPlant19,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant19,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant19,
    required this.selectedOptionCMVPlant19,
    required this.selectedOptionBSVPlant19,
    required this.selectedOptionBXWPlant19,
    required this.selectedOptionSigatokaPlant19,
    required this.selectedOptionFusariumWiltPlant19,
    required this.sampleCollectedPlant19Controller,

    // Plant20
    required this.totalSuckerNumberPlant20Controller,
    required this.surveyedSuckerPlant20Controller,
    required this.selectedOptionDiseaseStatePlant20,
    required this.no_symptomsPlant20,
    required this.bunchingPlant20,
    required this.dotDashSymptomsOnLeavesPlant20,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked,
    required this.selectedOptionSeverityScorePlant20,
    required this.selectedOptionVarietyPlant20,
    required this.localVarietyOtherPlant20Controller,
    required this.selectedImagePlant20Path,
    required this.selectedImagePlant20Size,
    required this.numberOfWinglessColoniesLeafSheathPlant20,
    required this.numberOfWingedColoniesLeafSheathPlant20,
    required this.numberOfWinglessColoniesNeckPlant20,
    required this.numberOfWingedColoniesNeckPlant20,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant20,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant20,
    required this.selectedOptionCMVPlant20,
    required this.selectedOptionBSVPlant20,
    required this.selectedOptionBXWPlant20,
    required this.selectedOptionSigatokaPlant20,
    required this.selectedOptionFusariumWiltPlant20,
    required this.sampleCollectedPlant20Controller,
  });

  // Convertir un SurveyBananaModel en Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'user_id': user_id,
      'isSynced': isSynced
          ? 1
          : 0, // SQLite veut 1 ou 0 // Conversion en 1 pour true, 0 pour false
      'tmController': tmController,
      'lfssController': lfssController,
      'lfsfController': lfsfController,
      'dciController': dciController,
      'fnController': fnController,
      'formattedDatePage1': formattedDatePage1,
      'formattedTime': formattedTime,
      'spaGPSAutoController': spaGPSAutoController,
      'latGPSAutoController': latGPSAutoController,
      'longGPSAutoController': longGPSAutoController,
      'altGPSAutoController': altGPSAutoController,
      'accGPSAutoController': accGPSAutoController,
      'selectedOptionNorthSouth': selectedOptionNorthSouth,
      'dlaController': dlaController,
      'selectedOptionEastWest': selectedOptionEastWest,
      'dloController': dloController,
      'selectedInstitution': selectedInstitution,
      'selectedCountry': selectedCountry,
      'selectedRegion': selectedRegion,
      'selectedDistrict': selectedDistrict,
      'locationVillageController': locationVillageController,
      'agroZone': agroZone,
      'falGPSController': falGPSController,
      'dtslfsController': dtslfsController,
      'ncfpslfsController': ncfpslfsController,
      'cropAgeController': cropAgeController,
      'interWithinFieldController': interWithinFieldController,
      'cropAroundFieldController': cropAroundFieldController,
      'managedUnmanaged': managedUnmanaged,
      'weediness': weediness,
      'productionType': productionType,
      'otherProductionTypeController': otherProductionTypeController,
      'afsController': afsController,
      'selectedFieldAreaUnit': selectedFieldAreaUnit,
      'imageFarmPath': imageFarmPath, // le chemin de l'image de la ferme
      'imageFarmSize': imageFarmSize,
      // Clé Etrangère
      'crop_id': crop_id,
      'disease_id': disease_id,

      //Plant01
      'totalSuckerNumberPlant1Controller': totalSuckerNumberPlant1Controller,
      'surveyedSuckerPlant1Controller': surveyedSuckerPlant1Controller,
      'selectedOptionDiseaseStatePlant1': selectedOptionDiseaseStatePlant1,
      'no_symptomsPlant1': no_symptomsPlant1,
      'bunchingPlant1': bunchingPlant1,
      'dotDashSymptomsOnLeavesPlant1': dotDashSymptomsOnLeavesPlant1,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked,
      'selectedOptionSeverityScorePlant1': selectedOptionSeverityScorePlant1,
      'selectedOptionVarietyPlant1': selectedOptionVarietyPlant1,
      'localVarietyOtherPlant1Controller': localVarietyOtherPlant1Controller,
      'selectedImagePlant1Path': selectedImagePlant1Path,
      'selectedImagePlant1Size': selectedImagePlant1Size,
      'numberOfWinglessColoniesLeafSheathPlant1':
          numberOfWinglessColoniesLeafSheathPlant1,
      'numberOfWingedColoniesLeafSheathPlant1':
          numberOfWingedColoniesLeafSheathPlant1,
      'numberOfWinglessColoniesNeckPlant1': numberOfWinglessColoniesNeckPlant1,
      'numberOfWingedColoniesNeckPlant1': numberOfWingedColoniesNeckPlant1,
      'numberOfWinglessColoniesBaseOfPseudostemPlant1':
          numberOfWinglessColoniesBaseOfPseudostemPlant1,
      'numberOfWingedColoniesBaseOfPseudostemPlant1':
          numberOfWingedColoniesBaseOfPseudostemPlant1,
      'selectedOptionCMVPlant1': selectedOptionCMVPlant1,
      'selectedOptionBSVPlant1': selectedOptionBSVPlant1,
      'selectedOptionBXWPlant1': selectedOptionBXWPlant1,
      'selectedOptionSigatokaPlant1': selectedOptionSigatokaPlant1,
      'selectedOptionFusariumWiltPlant1': selectedOptionFusariumWiltPlant1,
      'sampleCollectedPlant1Controller': sampleCollectedPlant1Controller,

      //Plant02
      'totalSuckerNumberPlant2Controller': totalSuckerNumberPlant2Controller,
      'surveyedSuckerPlant2Controller': surveyedSuckerPlant2Controller,
      'selectedOptionDiseaseStatePlant2': selectedOptionDiseaseStatePlant2,
      'no_symptomsPlant2': no_symptomsPlant2,
      'bunchingPlant2': bunchingPlant2,
      'dotDashSymptomsOnLeavesPlant2': dotDashSymptomsOnLeavesPlant2,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked,
      'selectedOptionSeverityScorePlant2': selectedOptionSeverityScorePlant2,
      'selectedOptionVarietyPlant2': selectedOptionVarietyPlant2,
      'localVarietyOtherPlant2Controller': localVarietyOtherPlant2Controller,
      'selectedImagePlant2Path': selectedImagePlant2Path,
      'selectedImagePlant2Size': selectedImagePlant2Size,
      'numberOfWinglessColoniesLeafSheathPlant2':
          numberOfWinglessColoniesLeafSheathPlant2,
      'numberOfWingedColoniesLeafSheathPlant2':
          numberOfWingedColoniesLeafSheathPlant2,
      'numberOfWinglessColoniesNeckPlant2': numberOfWinglessColoniesNeckPlant2,
      'numberOfWingedColoniesNeckPlant2': numberOfWingedColoniesNeckPlant2,
      'numberOfWinglessColoniesBaseOfPseudostemPlant2':
          numberOfWinglessColoniesBaseOfPseudostemPlant2,
      'numberOfWingedColoniesBaseOfPseudostemPlant2':
          numberOfWingedColoniesBaseOfPseudostemPlant2,
      'selectedOptionCMVPlant2': selectedOptionCMVPlant2,
      'selectedOptionBSVPlant2': selectedOptionBSVPlant2,
      'selectedOptionBXWPlant2': selectedOptionBXWPlant2,
      'selectedOptionSigatokaPlant2': selectedOptionSigatokaPlant2,
      'selectedOptionFusariumWiltPlant2': selectedOptionFusariumWiltPlant2,
      'sampleCollectedPlant2Controller': sampleCollectedPlant2Controller,

      //Plant03
      'totalSuckerNumberPlant3Controller': totalSuckerNumberPlant3Controller,
      'surveyedSuckerPlant3Controller': surveyedSuckerPlant3Controller,
      'selectedOptionDiseaseStatePlant3': selectedOptionDiseaseStatePlant3,
      'no_symptomsPlant3': no_symptomsPlant3,
      'bunchingPlant3': bunchingPlant3,
      'dotDashSymptomsOnLeavesPlant3': dotDashSymptomsOnLeavesPlant3,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked,
      'selectedOptionSeverityScorePlant3': selectedOptionSeverityScorePlant3,
      'selectedOptionVarietyPlant3': selectedOptionVarietyPlant3,
      'localVarietyOtherPlant3Controller': localVarietyOtherPlant3Controller,
      'selectedImagePlant3Path': selectedImagePlant3Path,
      'selectedImagePlant3Size': selectedImagePlant3Size,
      'numberOfWinglessColoniesLeafSheathPlant3':
          numberOfWinglessColoniesLeafSheathPlant3,
      'numberOfWingedColoniesLeafSheathPlant3':
          numberOfWingedColoniesLeafSheathPlant3,
      'numberOfWinglessColoniesNeckPlant3': numberOfWinglessColoniesNeckPlant3,
      'numberOfWingedColoniesNeckPlant3': numberOfWingedColoniesNeckPlant3,
      'numberOfWinglessColoniesBaseOfPseudostemPlant3':
          numberOfWinglessColoniesBaseOfPseudostemPlant3,
      'numberOfWingedColoniesBaseOfPseudostemPlant3':
          numberOfWingedColoniesBaseOfPseudostemPlant3,
      'selectedOptionCMVPlant3': selectedOptionCMVPlant3,
      'selectedOptionBSVPlant3': selectedOptionBSVPlant3,
      'selectedOptionBXWPlant3': selectedOptionBXWPlant3,
      'selectedOptionSigatokaPlant3': selectedOptionSigatokaPlant3,
      'selectedOptionFusariumWiltPlant3': selectedOptionFusariumWiltPlant3,
      'sampleCollectedPlant3Controller': sampleCollectedPlant3Controller,

      //Plant04
      'totalSuckerNumberPlant4Controller': totalSuckerNumberPlant4Controller,
      'surveyedSuckerPlant4Controller': surveyedSuckerPlant4Controller,
      'selectedOptionDiseaseStatePlant4': selectedOptionDiseaseStatePlant4,
      'no_symptomsPlant4': no_symptomsPlant4,
      'bunchingPlant4': bunchingPlant4,
      'dotDashSymptomsOnLeavesPlant4': dotDashSymptomsOnLeavesPlant4,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked,
      'selectedOptionSeverityScorePlant4': selectedOptionSeverityScorePlant4,
      'selectedOptionVarietyPlant4': selectedOptionVarietyPlant4,
      'localVarietyOtherPlant4Controller': localVarietyOtherPlant4Controller,
      'selectedImagePlant4Path': selectedImagePlant4Path,
      'selectedImagePlant4Size': selectedImagePlant4Size,
      'numberOfWinglessColoniesLeafSheathPlant4':
          numberOfWinglessColoniesLeafSheathPlant4,
      'numberOfWingedColoniesLeafSheathPlant4':
          numberOfWingedColoniesLeafSheathPlant4,
      'numberOfWinglessColoniesNeckPlant4': numberOfWinglessColoniesNeckPlant4,
      'numberOfWingedColoniesNeckPlant4': numberOfWingedColoniesNeckPlant4,
      'numberOfWinglessColoniesBaseOfPseudostemPlant4':
          numberOfWinglessColoniesBaseOfPseudostemPlant4,
      'numberOfWingedColoniesBaseOfPseudostemPlant4':
          numberOfWingedColoniesBaseOfPseudostemPlant4,
      'selectedOptionCMVPlant4': selectedOptionCMVPlant4,
      'selectedOptionBSVPlant4': selectedOptionBSVPlant4,
      'selectedOptionBXWPlant4': selectedOptionBXWPlant4,
      'selectedOptionSigatokaPlant4': selectedOptionSigatokaPlant4,
      'selectedOptionFusariumWiltPlant4': selectedOptionFusariumWiltPlant4,
      'sampleCollectedPlant4Controller': sampleCollectedPlant4Controller,

      //Plant05
      'totalSuckerNumberPlant5Controller': totalSuckerNumberPlant5Controller,
      'surveyedSuckerPlant5Controller': surveyedSuckerPlant5Controller,
      'selectedOptionDiseaseStatePlant5': selectedOptionDiseaseStatePlant5,
      'no_symptomsPlant5': no_symptomsPlant5,
      'bunchingPlant5': bunchingPlant5,
      'dotDashSymptomsOnLeavesPlant5': dotDashSymptomsOnLeavesPlant5,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked,
      'selectedOptionSeverityScorePlant5': selectedOptionSeverityScorePlant5,
      'selectedOptionVarietyPlant5': selectedOptionVarietyPlant5,
      'localVarietyOtherPlant5Controller': localVarietyOtherPlant5Controller,
      'selectedImagePlant5Path': selectedImagePlant5Path,
      'selectedImagePlant5Size': selectedImagePlant5Size,
      'numberOfWinglessColoniesLeafSheathPlant5':
          numberOfWinglessColoniesLeafSheathPlant5,
      'numberOfWingedColoniesLeafSheathPlant5':
          numberOfWingedColoniesLeafSheathPlant5,
      'numberOfWinglessColoniesNeckPlant5': numberOfWinglessColoniesNeckPlant5,
      'numberOfWingedColoniesNeckPlant5': numberOfWingedColoniesNeckPlant5,
      'numberOfWinglessColoniesBaseOfPseudostemPlant5':
          numberOfWinglessColoniesBaseOfPseudostemPlant5,
      'numberOfWingedColoniesBaseOfPseudostemPlant5':
          numberOfWingedColoniesBaseOfPseudostemPlant5,
      'selectedOptionCMVPlant5': selectedOptionCMVPlant5,
      'selectedOptionBSVPlant5': selectedOptionBSVPlant5,
      'selectedOptionBXWPlant5': selectedOptionBXWPlant5,
      'selectedOptionSigatokaPlant5': selectedOptionSigatokaPlant5,
      'selectedOptionFusariumWiltPlant5': selectedOptionFusariumWiltPlant5,
      'sampleCollectedPlant5Controller': sampleCollectedPlant5Controller,

      //Plant06
      'totalSuckerNumberPlant6Controller': totalSuckerNumberPlant6Controller,
      'surveyedSuckerPlant6Controller': surveyedSuckerPlant6Controller,
      'selectedOptionDiseaseStatePlant6': selectedOptionDiseaseStatePlant6,
      'no_symptomsPlant6': no_symptomsPlant6,
      'bunchingPlant6': bunchingPlant6,
      'dotDashSymptomsOnLeavesPlant6': dotDashSymptomsOnLeavesPlant6,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked,
      'selectedOptionSeverityScorePlant6': selectedOptionSeverityScorePlant6,
      'selectedOptionVarietyPlant6': selectedOptionVarietyPlant6,
      'localVarietyOtherPlant6Controller': localVarietyOtherPlant6Controller,
      'selectedImagePlant6Path': selectedImagePlant6Path,
      'selectedImagePlant6Size': selectedImagePlant6Size,
      'numberOfWinglessColoniesLeafSheathPlant6':
          numberOfWinglessColoniesLeafSheathPlant6,
      'numberOfWingedColoniesLeafSheathPlant6':
          numberOfWingedColoniesLeafSheathPlant6,
      'numberOfWinglessColoniesNeckPlant6': numberOfWinglessColoniesNeckPlant6,
      'numberOfWingedColoniesNeckPlant6': numberOfWingedColoniesNeckPlant6,
      'numberOfWinglessColoniesBaseOfPseudostemPlant6':
          numberOfWinglessColoniesBaseOfPseudostemPlant6,
      'numberOfWingedColoniesBaseOfPseudostemPlant6':
          numberOfWingedColoniesBaseOfPseudostemPlant6,
      'selectedOptionCMVPlant6': selectedOptionCMVPlant6,
      'selectedOptionBSVPlant6': selectedOptionBSVPlant6,
      'selectedOptionBXWPlant6': selectedOptionBXWPlant6,
      'selectedOptionSigatokaPlant6': selectedOptionSigatokaPlant6,
      'selectedOptionFusariumWiltPlant6': selectedOptionFusariumWiltPlant6,
      'sampleCollectedPlant6Controller': sampleCollectedPlant6Controller,

      //Plant07
      'totalSuckerNumberPlant7Controller': totalSuckerNumberPlant7Controller,
      'surveyedSuckerPlant7Controller': surveyedSuckerPlant7Controller,
      'selectedOptionDiseaseStatePlant7': selectedOptionDiseaseStatePlant7,
      'no_symptomsPlant7': no_symptomsPlant7,
      'bunchingPlant7': bunchingPlant7,
      'dotDashSymptomsOnLeavesPlant7': dotDashSymptomsOnLeavesPlant7,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked,
      'selectedOptionSeverityScorePlant7': selectedOptionSeverityScorePlant7,
      'selectedOptionVarietyPlant7': selectedOptionVarietyPlant7,
      'localVarietyOtherPlant7Controller': localVarietyOtherPlant7Controller,
      'selectedImagePlant7Path': selectedImagePlant7Path,
      'selectedImagePlant7Size': selectedImagePlant7Size,
      'numberOfWinglessColoniesLeafSheathPlant7':
          numberOfWinglessColoniesLeafSheathPlant7,
      'numberOfWingedColoniesLeafSheathPlant7':
          numberOfWingedColoniesLeafSheathPlant7,
      'numberOfWinglessColoniesNeckPlant7': numberOfWinglessColoniesNeckPlant7,
      'numberOfWingedColoniesNeckPlant7': numberOfWingedColoniesNeckPlant7,
      'numberOfWinglessColoniesBaseOfPseudostemPlant7':
          numberOfWinglessColoniesBaseOfPseudostemPlant7,
      'numberOfWingedColoniesBaseOfPseudostemPlant7':
          numberOfWingedColoniesBaseOfPseudostemPlant7,
      'selectedOptionCMVPlant7': selectedOptionCMVPlant7,
      'selectedOptionBSVPlant7': selectedOptionBSVPlant7,
      'selectedOptionBXWPlant7': selectedOptionBXWPlant7,
      'selectedOptionSigatokaPlant7': selectedOptionSigatokaPlant7,
      'selectedOptionFusariumWiltPlant7': selectedOptionFusariumWiltPlant7,
      'sampleCollectedPlant7Controller': sampleCollectedPlant7Controller,

      //Plant08
      'totalSuckerNumberPlant8Controller': totalSuckerNumberPlant8Controller,
      'surveyedSuckerPlant8Controller': surveyedSuckerPlant8Controller,
      'selectedOptionDiseaseStatePlant8': selectedOptionDiseaseStatePlant8,
      'no_symptomsPlant8': no_symptomsPlant8,
      'bunchingPlant8': bunchingPlant8,
      'dotDashSymptomsOnLeavesPlant8': dotDashSymptomsOnLeavesPlant8,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked,
      'selectedOptionSeverityScorePlant8': selectedOptionSeverityScorePlant8,
      'selectedOptionVarietyPlant8': selectedOptionVarietyPlant8,
      'localVarietyOtherPlant8Controller': localVarietyOtherPlant8Controller,
      'selectedImagePlant8Path': selectedImagePlant8Path,
      'selectedImagePlant8Size': selectedImagePlant8Size,
      'numberOfWinglessColoniesLeafSheathPlant8':
          numberOfWinglessColoniesLeafSheathPlant8,
      'numberOfWingedColoniesLeafSheathPlant8':
          numberOfWingedColoniesLeafSheathPlant8,
      'numberOfWinglessColoniesNeckPlant8': numberOfWinglessColoniesNeckPlant8,
      'numberOfWingedColoniesNeckPlant8': numberOfWingedColoniesNeckPlant8,
      'numberOfWinglessColoniesBaseOfPseudostemPlant8':
          numberOfWinglessColoniesBaseOfPseudostemPlant8,
      'numberOfWingedColoniesBaseOfPseudostemPlant8':
          numberOfWingedColoniesBaseOfPseudostemPlant8,
      'selectedOptionCMVPlant8': selectedOptionCMVPlant8,
      'selectedOptionBSVPlant8': selectedOptionBSVPlant8,
      'selectedOptionBXWPlant8': selectedOptionBXWPlant8,
      'selectedOptionSigatokaPlant8': selectedOptionSigatokaPlant8,
      'selectedOptionFusariumWiltPlant8': selectedOptionFusariumWiltPlant8,
      'sampleCollectedPlant8Controller': sampleCollectedPlant8Controller,

      //Plant09
      'totalSuckerNumberPlant9Controller': totalSuckerNumberPlant9Controller,
      'surveyedSuckerPlant9Controller': surveyedSuckerPlant9Controller,
      'selectedOptionDiseaseStatePlant9': selectedOptionDiseaseStatePlant9,
      'no_symptomsPlant9': no_symptomsPlant9,
      'bunchingPlant9': bunchingPlant9,
      'dotDashSymptomsOnLeavesPlant9': dotDashSymptomsOnLeavesPlant9,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked,
      'selectedOptionSeverityScorePlant9': selectedOptionSeverityScorePlant9,
      'selectedOptionVarietyPlant9': selectedOptionVarietyPlant9,
      'localVarietyOtherPlant9Controller': localVarietyOtherPlant9Controller,
      'selectedImagePlant9Path': selectedImagePlant9Path,
      'selectedImagePlant9Size': selectedImagePlant9Size,
      'numberOfWinglessColoniesLeafSheathPlant9':
          numberOfWinglessColoniesLeafSheathPlant9,
      'numberOfWingedColoniesLeafSheathPlant9':
          numberOfWingedColoniesLeafSheathPlant9,
      'numberOfWinglessColoniesNeckPlant9': numberOfWinglessColoniesNeckPlant9,
      'numberOfWingedColoniesNeckPlant9': numberOfWingedColoniesNeckPlant9,
      'numberOfWinglessColoniesBaseOfPseudostemPlant9':
          numberOfWinglessColoniesBaseOfPseudostemPlant9,
      'numberOfWingedColoniesBaseOfPseudostemPlant9':
          numberOfWingedColoniesBaseOfPseudostemPlant9,
      'selectedOptionCMVPlant9': selectedOptionCMVPlant9,
      'selectedOptionBSVPlant9': selectedOptionBSVPlant9,
      'selectedOptionBXWPlant9': selectedOptionBXWPlant9,
      'selectedOptionSigatokaPlant9': selectedOptionSigatokaPlant9,
      'selectedOptionFusariumWiltPlant9': selectedOptionFusariumWiltPlant9,
      'sampleCollectedPlant9Controller': sampleCollectedPlant9Controller,

      //Plant10
      'totalSuckerNumberPlant10Controller': totalSuckerNumberPlant10Controller,
      'surveyedSuckerPlant10Controller': surveyedSuckerPlant10Controller,
      'selectedOptionDiseaseStatePlant10': selectedOptionDiseaseStatePlant10,
      'no_symptomsPlant10': no_symptomsPlant10,
      'bunchingPlant10': bunchingPlant10,
      'dotDashSymptomsOnLeavesPlant10': dotDashSymptomsOnLeavesPlant10,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked,
      'selectedOptionSeverityScorePlant10': selectedOptionSeverityScorePlant10,
      'selectedOptionVarietyPlant10': selectedOptionVarietyPlant10,
      'localVarietyOtherPlant10Controller': localVarietyOtherPlant10Controller,
      'selectedImagePlant10Path': selectedImagePlant10Path,
      'selectedImagePlant10Size': selectedImagePlant10Size,
      'numberOfWinglessColoniesLeafSheathPlant10':
          numberOfWinglessColoniesLeafSheathPlant10,
      'numberOfWingedColoniesLeafSheathPlant10':
          numberOfWingedColoniesLeafSheathPlant10,
      'numberOfWinglessColoniesNeckPlant10':
          numberOfWinglessColoniesNeckPlant10,
      'numberOfWingedColoniesNeckPlant10': numberOfWingedColoniesNeckPlant10,
      'numberOfWinglessColoniesBaseOfPseudostemPlant10':
          numberOfWinglessColoniesBaseOfPseudostemPlant10,
      'numberOfWingedColoniesBaseOfPseudostemPlant10':
          numberOfWingedColoniesBaseOfPseudostemPlant10,
      'selectedOptionCMVPlant10': selectedOptionCMVPlant10,
      'selectedOptionBSVPlant10': selectedOptionBSVPlant10,
      'selectedOptionBXWPlant10': selectedOptionBXWPlant10,
      'selectedOptionSigatokaPlant10': selectedOptionSigatokaPlant10,
      'selectedOptionFusariumWiltPlant10': selectedOptionFusariumWiltPlant10,
      'sampleCollectedPlant10Controller': sampleCollectedPlant10Controller,

      //Plant11
      'totalSuckerNumberPlant11Controller': totalSuckerNumberPlant11Controller,
      'surveyedSuckerPlant11Controller': surveyedSuckerPlant11Controller,
      'selectedOptionDiseaseStatePlant11': selectedOptionDiseaseStatePlant11,
      'no_symptomsPlant11': no_symptomsPlant11,
      'bunchingPlant11': bunchingPlant11,
      'dotDashSymptomsOnLeavesPlant11': dotDashSymptomsOnLeavesPlant11,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked,
      'selectedOptionSeverityScorePlant11': selectedOptionSeverityScorePlant11,
      'selectedOptionVarietyPlant11': selectedOptionVarietyPlant11,
      'localVarietyOtherPlant11Controller': localVarietyOtherPlant11Controller,
      'selectedImagePlant11Path': selectedImagePlant11Path,
      'selectedImagePlant11Size': selectedImagePlant11Size,
      'numberOfWinglessColoniesLeafSheathPlant11':
          numberOfWinglessColoniesLeafSheathPlant11,
      'numberOfWingedColoniesLeafSheathPlant11':
          numberOfWingedColoniesLeafSheathPlant11,
      'numberOfWinglessColoniesNeckPlant11':
          numberOfWinglessColoniesNeckPlant11,
      'numberOfWingedColoniesNeckPlant11': numberOfWingedColoniesNeckPlant11,
      'numberOfWinglessColoniesBaseOfPseudostemPlant11':
          numberOfWinglessColoniesBaseOfPseudostemPlant11,
      'numberOfWingedColoniesBaseOfPseudostemPlant11':
          numberOfWingedColoniesBaseOfPseudostemPlant11,
      'selectedOptionCMVPlant11': selectedOptionCMVPlant11,
      'selectedOptionBSVPlant11': selectedOptionBSVPlant11,
      'selectedOptionBXWPlant11': selectedOptionBXWPlant11,
      'selectedOptionSigatokaPlant11': selectedOptionSigatokaPlant11,
      'selectedOptionFusariumWiltPlant11': selectedOptionFusariumWiltPlant11,
      'sampleCollectedPlant11Controller': sampleCollectedPlant11Controller,

      //Plant12
      'totalSuckerNumberPlant12Controller': totalSuckerNumberPlant12Controller,
      'surveyedSuckerPlant12Controller': surveyedSuckerPlant12Controller,
      'selectedOptionDiseaseStatePlant12': selectedOptionDiseaseStatePlant12,
      'no_symptomsPlant12': no_symptomsPlant12,
      'bunchingPlant12': bunchingPlant12,
      'dotDashSymptomsOnLeavesPlant12': dotDashSymptomsOnLeavesPlant12,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked,
      'selectedOptionSeverityScorePlant12': selectedOptionSeverityScorePlant12,
      'selectedOptionVarietyPlant12': selectedOptionVarietyPlant12,
      'localVarietyOtherPlant12Controller': localVarietyOtherPlant12Controller,
      'selectedImagePlant12Path': selectedImagePlant12Path,
      'selectedImagePlant12Size': selectedImagePlant12Size,
      'numberOfWinglessColoniesLeafSheathPlant12':
          numberOfWinglessColoniesLeafSheathPlant12,
      'numberOfWingedColoniesLeafSheathPlant12':
          numberOfWingedColoniesLeafSheathPlant12,
      'numberOfWinglessColoniesNeckPlant12':
          numberOfWinglessColoniesNeckPlant12,
      'numberOfWingedColoniesNeckPlant12': numberOfWingedColoniesNeckPlant12,
      'numberOfWinglessColoniesBaseOfPseudostemPlant12':
          numberOfWinglessColoniesBaseOfPseudostemPlant12,
      'numberOfWingedColoniesBaseOfPseudostemPlant12':
          numberOfWingedColoniesBaseOfPseudostemPlant12,
      'selectedOptionCMVPlant12': selectedOptionCMVPlant12,
      'selectedOptionBSVPlant12': selectedOptionBSVPlant12,
      'selectedOptionBXWPlant12': selectedOptionBXWPlant12,
      'selectedOptionSigatokaPlant12': selectedOptionSigatokaPlant12,
      'selectedOptionFusariumWiltPlant12': selectedOptionFusariumWiltPlant12,
      'sampleCollectedPlant12Controller': sampleCollectedPlant12Controller,

      //Plant13
      'totalSuckerNumberPlant13Controller': totalSuckerNumberPlant13Controller,
      'surveyedSuckerPlant13Controller': surveyedSuckerPlant13Controller,
      'selectedOptionDiseaseStatePlant13': selectedOptionDiseaseStatePlant13,
      'no_symptomsPlant13': no_symptomsPlant13,
      'bunchingPlant13': bunchingPlant13,
      'dotDashSymptomsOnLeavesPlant13': dotDashSymptomsOnLeavesPlant13,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked,
      'selectedOptionSeverityScorePlant13': selectedOptionSeverityScorePlant13,
      'selectedOptionVarietyPlant13': selectedOptionVarietyPlant13,
      'localVarietyOtherPlant13Controller': localVarietyOtherPlant13Controller,
      'selectedImagePlant13Path': selectedImagePlant13Path,
      'selectedImagePlant13Size': selectedImagePlant13Size,
      'numberOfWinglessColoniesLeafSheathPlant13':
          numberOfWinglessColoniesLeafSheathPlant13,
      'numberOfWingedColoniesLeafSheathPlant13':
          numberOfWingedColoniesLeafSheathPlant13,
      'numberOfWinglessColoniesNeckPlant13':
          numberOfWinglessColoniesNeckPlant13,
      'numberOfWingedColoniesNeckPlant13': numberOfWingedColoniesNeckPlant13,
      'numberOfWinglessColoniesBaseOfPseudostemPlant13':
          numberOfWinglessColoniesBaseOfPseudostemPlant13,
      'numberOfWingedColoniesBaseOfPseudostemPlant13':
          numberOfWingedColoniesBaseOfPseudostemPlant13,
      'selectedOptionCMVPlant13': selectedOptionCMVPlant13,
      'selectedOptionBSVPlant13': selectedOptionBSVPlant13,
      'selectedOptionBXWPlant13': selectedOptionBXWPlant13,
      'selectedOptionSigatokaPlant13': selectedOptionSigatokaPlant13,
      'selectedOptionFusariumWiltPlant13': selectedOptionFusariumWiltPlant13,
      'sampleCollectedPlant13Controller': sampleCollectedPlant13Controller,

      //Plant14
      'totalSuckerNumberPlant14Controller': totalSuckerNumberPlant14Controller,
      'surveyedSuckerPlant14Controller': surveyedSuckerPlant14Controller,
      'selectedOptionDiseaseStatePlant14': selectedOptionDiseaseStatePlant14,
      'no_symptomsPlant14': no_symptomsPlant14,
      'bunchingPlant14': bunchingPlant14,
      'dotDashSymptomsOnLeavesPlant14': dotDashSymptomsOnLeavesPlant14,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked,
      'selectedOptionSeverityScorePlant14': selectedOptionSeverityScorePlant14,
      'selectedOptionVarietyPlant14': selectedOptionVarietyPlant14,
      'localVarietyOtherPlant14Controller': localVarietyOtherPlant14Controller,
      'selectedImagePlant14Path': selectedImagePlant14Path,
      'selectedImagePlant14Size': selectedImagePlant14Size,
      'numberOfWinglessColoniesLeafSheathPlant14':
          numberOfWinglessColoniesLeafSheathPlant14,
      'numberOfWingedColoniesLeafSheathPlant14':
          numberOfWingedColoniesLeafSheathPlant14,
      'numberOfWinglessColoniesNeckPlant14':
          numberOfWinglessColoniesNeckPlant14,
      'numberOfWingedColoniesNeckPlant14': numberOfWingedColoniesNeckPlant14,
      'numberOfWinglessColoniesBaseOfPseudostemPlant14':
          numberOfWinglessColoniesBaseOfPseudostemPlant14,
      'numberOfWingedColoniesBaseOfPseudostemPlant14':
          numberOfWingedColoniesBaseOfPseudostemPlant14,
      'selectedOptionCMVPlant14': selectedOptionCMVPlant14,
      'selectedOptionBSVPlant14': selectedOptionBSVPlant14,
      'selectedOptionBXWPlant14': selectedOptionBXWPlant14,
      'selectedOptionSigatokaPlant14': selectedOptionSigatokaPlant14,
      'selectedOptionFusariumWiltPlant14': selectedOptionFusariumWiltPlant14,
      'sampleCollectedPlant14Controller': sampleCollectedPlant14Controller,

      //Plant15
      'totalSuckerNumberPlant15Controller': totalSuckerNumberPlant15Controller,
      'surveyedSuckerPlant15Controller': surveyedSuckerPlant15Controller,
      'selectedOptionDiseaseStatePlant15': selectedOptionDiseaseStatePlant15,
      'no_symptomsPlant15': no_symptomsPlant15,
      'bunchingPlant15': bunchingPlant15,
      'dotDashSymptomsOnLeavesPlant15': dotDashSymptomsOnLeavesPlant15,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked,
      'selectedOptionSeverityScorePlant15': selectedOptionSeverityScorePlant15,
      'selectedOptionVarietyPlant15': selectedOptionVarietyPlant15,
      'localVarietyOtherPlant15Controller': localVarietyOtherPlant15Controller,
      'selectedImagePlant15Path': selectedImagePlant15Path,
      'selectedImagePlant15Size': selectedImagePlant15Size,
      'numberOfWinglessColoniesLeafSheathPlant15':
          numberOfWinglessColoniesLeafSheathPlant15,
      'numberOfWingedColoniesLeafSheathPlant15':
          numberOfWingedColoniesLeafSheathPlant15,
      'numberOfWinglessColoniesNeckPlant15':
          numberOfWinglessColoniesNeckPlant15,
      'numberOfWingedColoniesNeckPlant15': numberOfWingedColoniesNeckPlant15,
      'numberOfWinglessColoniesBaseOfPseudostemPlant15':
          numberOfWinglessColoniesBaseOfPseudostemPlant15,
      'numberOfWingedColoniesBaseOfPseudostemPlant15':
          numberOfWingedColoniesBaseOfPseudostemPlant15,
      'selectedOptionCMVPlant15': selectedOptionCMVPlant15,
      'selectedOptionBSVPlant15': selectedOptionBSVPlant15,
      'selectedOptionBXWPlant15': selectedOptionBXWPlant15,
      'selectedOptionSigatokaPlant15': selectedOptionSigatokaPlant15,
      'selectedOptionFusariumWiltPlant15': selectedOptionFusariumWiltPlant15,
      'sampleCollectedPlant15Controller': sampleCollectedPlant15Controller,

      //Plant16
      'totalSuckerNumberPlant16Controller': totalSuckerNumberPlant16Controller,
      'surveyedSuckerPlant16Controller': surveyedSuckerPlant16Controller,
      'selectedOptionDiseaseStatePlant16': selectedOptionDiseaseStatePlant16,
      'no_symptomsPlant16': no_symptomsPlant16,
      'bunchingPlant16': bunchingPlant16,
      'dotDashSymptomsOnLeavesPlant16': dotDashSymptomsOnLeavesPlant16,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked,
      'selectedOptionSeverityScorePlant16': selectedOptionSeverityScorePlant16,
      'selectedOptionVarietyPlant16': selectedOptionVarietyPlant16,
      'localVarietyOtherPlant16Controller': localVarietyOtherPlant16Controller,
      'selectedImagePlant16Path': selectedImagePlant16Path,
      'selectedImagePlant16Size': selectedImagePlant16Size,
      'numberOfWinglessColoniesLeafSheathPlant16':
          numberOfWinglessColoniesLeafSheathPlant16,
      'numberOfWingedColoniesLeafSheathPlant16':
          numberOfWingedColoniesLeafSheathPlant16,
      'numberOfWinglessColoniesNeckPlant16':
          numberOfWinglessColoniesNeckPlant16,
      'numberOfWingedColoniesNeckPlant16': numberOfWingedColoniesNeckPlant16,
      'numberOfWinglessColoniesBaseOfPseudostemPlant16':
          numberOfWinglessColoniesBaseOfPseudostemPlant16,
      'numberOfWingedColoniesBaseOfPseudostemPlant16':
          numberOfWingedColoniesBaseOfPseudostemPlant16,
      'selectedOptionCMVPlant16': selectedOptionCMVPlant16,
      'selectedOptionBSVPlant16': selectedOptionBSVPlant16,
      'selectedOptionBXWPlant16': selectedOptionBXWPlant16,
      'selectedOptionSigatokaPlant16': selectedOptionSigatokaPlant16,
      'selectedOptionFusariumWiltPlant16': selectedOptionFusariumWiltPlant16,
      'sampleCollectedPlant16Controller': sampleCollectedPlant16Controller,

      //Plant17
      'totalSuckerNumberPlant17Controller': totalSuckerNumberPlant17Controller,
      'surveyedSuckerPlant17Controller': surveyedSuckerPlant17Controller,
      'selectedOptionDiseaseStatePlant17': selectedOptionDiseaseStatePlant17,
      'no_symptomsPlant17': no_symptomsPlant17,
      'bunchingPlant17': bunchingPlant17,
      'dotDashSymptomsOnLeavesPlant17': dotDashSymptomsOnLeavesPlant17,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked,
      'selectedOptionSeverityScorePlant17': selectedOptionSeverityScorePlant17,
      'selectedOptionVarietyPlant17': selectedOptionVarietyPlant17,
      'localVarietyOtherPlant17Controller': localVarietyOtherPlant17Controller,
      'selectedImagePlant17Path': selectedImagePlant17Path,
      'selectedImagePlant17Size': selectedImagePlant17Size,
      'numberOfWinglessColoniesLeafSheathPlant17':
          numberOfWinglessColoniesLeafSheathPlant17,
      'numberOfWingedColoniesLeafSheathPlant17':
          numberOfWingedColoniesLeafSheathPlant17,
      'numberOfWinglessColoniesNeckPlant17':
          numberOfWinglessColoniesNeckPlant17,
      'numberOfWingedColoniesNeckPlant17': numberOfWingedColoniesNeckPlant17,
      'numberOfWinglessColoniesBaseOfPseudostemPlant17':
          numberOfWinglessColoniesBaseOfPseudostemPlant17,
      'numberOfWingedColoniesBaseOfPseudostemPlant17':
          numberOfWingedColoniesBaseOfPseudostemPlant17,
      'selectedOptionCMVPlant17': selectedOptionCMVPlant17,
      'selectedOptionBSVPlant17': selectedOptionBSVPlant17,
      'selectedOptionBXWPlant17': selectedOptionBXWPlant17,
      'selectedOptionSigatokaPlant17': selectedOptionSigatokaPlant17,
      'selectedOptionFusariumWiltPlant17': selectedOptionFusariumWiltPlant17,
      'sampleCollectedPlant17Controller': sampleCollectedPlant17Controller,

      //Plant18
      'totalSuckerNumberPlant18Controller': totalSuckerNumberPlant18Controller,
      'surveyedSuckerPlant18Controller': surveyedSuckerPlant18Controller,
      'selectedOptionDiseaseStatePlant18': selectedOptionDiseaseStatePlant18,
      'no_symptomsPlant18': no_symptomsPlant18,
      'bunchingPlant18': bunchingPlant18,
      'dotDashSymptomsOnLeavesPlant18': dotDashSymptomsOnLeavesPlant18,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked,
      'selectedOptionSeverityScorePlant18': selectedOptionSeverityScorePlant18,
      'selectedOptionVarietyPlant18': selectedOptionVarietyPlant18,
      'localVarietyOtherPlant18Controller': localVarietyOtherPlant18Controller,
      'selectedImagePlant18Path': selectedImagePlant18Path,
      'selectedImagePlant18Size': selectedImagePlant18Size,
      'numberOfWinglessColoniesLeafSheathPlant18':
          numberOfWinglessColoniesLeafSheathPlant18,
      'numberOfWingedColoniesLeafSheathPlant18':
          numberOfWingedColoniesLeafSheathPlant18,
      'numberOfWinglessColoniesNeckPlant18':
          numberOfWinglessColoniesNeckPlant18,
      'numberOfWingedColoniesNeckPlant18': numberOfWingedColoniesNeckPlant18,
      'numberOfWinglessColoniesBaseOfPseudostemPlant18':
          numberOfWinglessColoniesBaseOfPseudostemPlant18,
      'numberOfWingedColoniesBaseOfPseudostemPlant18':
          numberOfWingedColoniesBaseOfPseudostemPlant18,
      'selectedOptionCMVPlant18': selectedOptionCMVPlant18,
      'selectedOptionBSVPlant18': selectedOptionBSVPlant18,
      'selectedOptionBXWPlant18': selectedOptionBXWPlant18,
      'selectedOptionSigatokaPlant18': selectedOptionSigatokaPlant18,
      'selectedOptionFusariumWiltPlant18': selectedOptionFusariumWiltPlant18,
      'sampleCollectedPlant18Controller': sampleCollectedPlant18Controller,

      //Plant19
      'totalSuckerNumberPlant19Controller': totalSuckerNumberPlant19Controller,
      'surveyedSuckerPlant19Controller': surveyedSuckerPlant19Controller,
      'selectedOptionDiseaseStatePlant19': selectedOptionDiseaseStatePlant19,
      'no_symptomsPlant19': no_symptomsPlant19,
      'bunchingPlant19': bunchingPlant19,
      'dotDashSymptomsOnLeavesPlant19': dotDashSymptomsOnLeavesPlant19,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked,
      'selectedOptionSeverityScorePlant19': selectedOptionSeverityScorePlant19,
      'selectedOptionVarietyPlant19': selectedOptionVarietyPlant19,
      'localVarietyOtherPlant19Controller': localVarietyOtherPlant19Controller,
      'selectedImagePlant19Path': selectedImagePlant19Path,
      'selectedImagePlant19Size': selectedImagePlant19Size,
      'numberOfWinglessColoniesLeafSheathPlant19':
          numberOfWinglessColoniesLeafSheathPlant19,
      'numberOfWingedColoniesLeafSheathPlant19':
          numberOfWingedColoniesLeafSheathPlant19,
      'numberOfWinglessColoniesNeckPlant19':
          numberOfWinglessColoniesNeckPlant19,
      'numberOfWingedColoniesNeckPlant19': numberOfWingedColoniesNeckPlant19,
      'numberOfWinglessColoniesBaseOfPseudostemPlant19':
          numberOfWinglessColoniesBaseOfPseudostemPlant19,
      'numberOfWingedColoniesBaseOfPseudostemPlant19':
          numberOfWingedColoniesBaseOfPseudostemPlant19,
      'selectedOptionCMVPlant19': selectedOptionCMVPlant19,
      'selectedOptionBSVPlant19': selectedOptionBSVPlant19,
      'selectedOptionBXWPlant19': selectedOptionBXWPlant19,
      'selectedOptionSigatokaPlant19': selectedOptionSigatokaPlant19,
      'selectedOptionFusariumWiltPlant19': selectedOptionFusariumWiltPlant19,
      'sampleCollectedPlant19Controller': sampleCollectedPlant19Controller,

      //Plant20
      'totalSuckerNumberPlant20Controller': totalSuckerNumberPlant20Controller,
      'surveyedSuckerPlant20Controller': surveyedSuckerPlant20Controller,
      'selectedOptionDiseaseStatePlant20': selectedOptionDiseaseStatePlant20,
      'no_symptomsPlant20': no_symptomsPlant20,
      'bunchingPlant20': bunchingPlant20,
      'dotDashSymptomsOnLeavesPlant20': dotDashSymptomsOnLeavesPlant20,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked,
      'selectedOptionSeverityScorePlant20': selectedOptionSeverityScorePlant20,
      'selectedOptionVarietyPlant20': selectedOptionVarietyPlant20,
      'localVarietyOtherPlant20Controller': localVarietyOtherPlant20Controller,
      'selectedImagePlant20Path': selectedImagePlant20Path,
      'selectedImagePlant20Size': selectedImagePlant20Size,
      'numberOfWinglessColoniesLeafSheathPlant20':
          numberOfWinglessColoniesLeafSheathPlant20,
      'numberOfWingedColoniesLeafSheathPlant20':
          numberOfWingedColoniesLeafSheathPlant20,
      'numberOfWinglessColoniesNeckPlant20':
          numberOfWinglessColoniesNeckPlant20,
      'numberOfWingedColoniesNeckPlant20': numberOfWingedColoniesNeckPlant20,
      'numberOfWinglessColoniesBaseOfPseudostemPlant20':
          numberOfWinglessColoniesBaseOfPseudostemPlant20,
      'numberOfWingedColoniesBaseOfPseudostemPlant20':
          numberOfWingedColoniesBaseOfPseudostemPlant20,
      'selectedOptionCMVPlant20': selectedOptionCMVPlant20,
      'selectedOptionBSVPlant20': selectedOptionBSVPlant20,
      'selectedOptionBXWPlant20': selectedOptionBXWPlant20,
      'selectedOptionSigatokaPlant20': selectedOptionSigatokaPlant20,
      'selectedOptionFusariumWiltPlant20': selectedOptionFusariumWiltPlant20,
      'sampleCollectedPlant20Controller': sampleCollectedPlant20Controller,
    };
  }

  // Convertir un Map en SurveyBananaModel
  factory SurveyBananaModel.fromMap(Map<String, dynamic> map) {
    return SurveyBananaModel(
      id: map['id'],
      user_id: map['user_id'],
      isSynced: map['isSynced'] == 1, // 1 => true,
      tmController: map['tmController'],
      lfssController: map['lfssController'],
      lfsfController: map['lfsfController'],
      dciController: map['dciController'],
      fnController: map['fnController'],
      formattedDatePage1: map['formattedDatePage1'],
      formattedTime: map['formattedTime'],
      spaGPSAutoController: map['spaGPSAutoController'],
      latGPSAutoController: map['latGPSAutoController'],
      longGPSAutoController: map['longGPSAutoController'],
      altGPSAutoController: map['altGPSAutoController'],
      accGPSAutoController: map['accGPSAutoController'],
      selectedOptionNorthSouth: map['selectedOptionNorthSouth'],
      dlaController: map['dlaController'],
      selectedOptionEastWest: map['selectedOptionEastWest'],
      dloController: map['dloController'],
      selectedInstitution: map['selectedInstitution'],
      selectedCountry: map['selectedCountry'],
      selectedRegion: map['selectedRegion'],
      selectedDistrict: map['selectedDistrict'],
      locationVillageController: map['locationVillageController'],
      agroZone: map['agroZone'],
      falGPSController: map['falGPSController'],
      dtslfsController: map['dtslfsController'],
      ncfpslfsController: map['ncfpslfsController'],
      cropAgeController: map['cropAgeController'],
      interWithinFieldController: map['interWithinFieldController'],
      cropAroundFieldController: map['cropAroundFieldController'],
      managedUnmanaged: map['managedUnmanaged'],
      weediness: map['weediness'],
      productionType: map['productionType'],
      otherProductionTypeController: map['otherProductionTypeController'],
      afsController: map['afsController'],
      selectedFieldAreaUnit: map['selectedFieldAreaUnit'],
      imageFarmPath: map['imageFarmPath'], // le chemin de l'image de la ferme
      imageFarmSize: map['imageFarmSize'],
      // Clé Etrangère
      crop_id: map['crop_id'],
      disease_id: map['disease_id'],

      //Plant01
      totalSuckerNumberPlant1Controller:
          map['totalSuckerNumberPlant1Controller'],
      surveyedSuckerPlant1Controller: map['surveyedSuckerPlant1Controller'],
      selectedOptionDiseaseStatePlant1: map['selectedOptionDiseaseStatePlant1'],
      no_symptomsPlant1: map['no_symptomsPlant1'],
      bunchingPlant1: map['bunchingPlant1'],
      dotDashSymptomsOnLeavesPlant1: map['dotDashSymptomsOnLeavesPlant1'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked'],
      selectedOptionSeverityScorePlant1:
          map['selectedOptionSeverityScorePlant1'],
      selectedOptionVarietyPlant1: map['selectedOptionVarietyPlant1'],
      localVarietyOtherPlant1Controller:
          map['localVarietyOtherPlant1Controller'],
      selectedImagePlant1Path: map['selectedImagePlant1Path'],
      selectedImagePlant1Size: map['selectedImagePlant1Size'],
      numberOfWinglessColoniesLeafSheathPlant1:
          map['numberOfWinglessColoniesLeafSheathPlant1'],
      numberOfWingedColoniesLeafSheathPlant1:
          map['numberOfWingedColoniesLeafSheathPlant1'],
      numberOfWinglessColoniesNeckPlant1:
          map['numberOfWinglessColoniesNeckPlant1'],
      numberOfWingedColoniesNeckPlant1: map['numberOfWingedColoniesNeckPlant1'],
      numberOfWinglessColoniesBaseOfPseudostemPlant1:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant1'],
      numberOfWingedColoniesBaseOfPseudostemPlant1:
          map['numberOfWingedColoniesBaseOfPseudostemPlant1'],
      selectedOptionCMVPlant1: map['selectedOptionCMVPlant1'],
      selectedOptionBSVPlant1: map['selectedOptionBSVPlant1'],
      selectedOptionBXWPlant1: map['selectedOptionBXWPlant1'],
      selectedOptionSigatokaPlant1: map['selectedOptionSigatokaPlant1'],
      selectedOptionFusariumWiltPlant1: map['selectedOptionFusariumWiltPlant1'],
      sampleCollectedPlant1Controller: map['sampleCollectedPlant1Controller'],

      //Plant02
      totalSuckerNumberPlant2Controller:
          map['totalSuckerNumberPlant2Controller'],
      surveyedSuckerPlant2Controller: map['surveyedSuckerPlant2Controller'],
      selectedOptionDiseaseStatePlant2: map['selectedOptionDiseaseStatePlant2'],
      no_symptomsPlant2: map['no_symptomsPlant2'],
      bunchingPlant2: map['bunchingPlant2'],
      dotDashSymptomsOnLeavesPlant2: map['dotDashSymptomsOnLeavesPlant2'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked'],
      selectedOptionSeverityScorePlant2:
          map['selectedOptionSeverityScorePlant2'],
      selectedOptionVarietyPlant2: map['selectedOptionVarietyPlant2'],
      localVarietyOtherPlant2Controller:
          map['localVarietyOtherPlant2Controller'],
      selectedImagePlant2Path: map['selectedImagePlant2Path'],
      selectedImagePlant2Size: map['selectedImagePlant2Size'],
      numberOfWinglessColoniesLeafSheathPlant2:
          map['numberOfWinglessColoniesLeafSheathPlant2'],
      numberOfWingedColoniesLeafSheathPlant2:
          map['numberOfWingedColoniesLeafSheathPlant2'],
      numberOfWinglessColoniesNeckPlant2:
          map['numberOfWinglessColoniesNeckPlant2'],
      numberOfWingedColoniesNeckPlant2: map['numberOfWingedColoniesNeckPlant2'],
      numberOfWinglessColoniesBaseOfPseudostemPlant2:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant2'],
      numberOfWingedColoniesBaseOfPseudostemPlant2:
          map['numberOfWingedColoniesBaseOfPseudostemPlant2'],
      selectedOptionCMVPlant2: map['selectedOptionCMVPlant2'],
      selectedOptionBSVPlant2: map['selectedOptionBSVPlant2'],
      selectedOptionBXWPlant2: map['selectedOptionBXWPlant2'],
      selectedOptionSigatokaPlant2: map['selectedOptionSigatokaPlant2'],
      selectedOptionFusariumWiltPlant2: map['selectedOptionFusariumWiltPlant2'],
      sampleCollectedPlant2Controller: map['sampleCollectedPlant2Controller'],

      //Plant03
      totalSuckerNumberPlant3Controller:
          map['totalSuckerNumberPlant3Controller'],
      surveyedSuckerPlant3Controller: map['surveyedSuckerPlant3Controller'],
      selectedOptionDiseaseStatePlant3: map['selectedOptionDiseaseStatePlant3'],
      no_symptomsPlant3: map['no_symptomsPlant3'],
      bunchingPlant3: map['bunchingPlant3'],
      dotDashSymptomsOnLeavesPlant3: map['dotDashSymptomsOnLeavesPlant3'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked'],
      selectedOptionSeverityScorePlant3:
          map['selectedOptionSeverityScorePlant3'],
      selectedOptionVarietyPlant3: map['selectedOptionVarietyPlant3'],
      localVarietyOtherPlant3Controller:
          map['localVarietyOtherPlant3Controller'],
      selectedImagePlant3Path: map['selectedImagePlant3Path'],
      selectedImagePlant3Size: map['selectedImagePlant3Size'],
      numberOfWinglessColoniesLeafSheathPlant3:
          map['numberOfWinglessColoniesLeafSheathPlant3'],
      numberOfWingedColoniesLeafSheathPlant3:
          map['numberOfWingedColoniesLeafSheathPlant3'],
      numberOfWinglessColoniesNeckPlant3:
          map['numberOfWinglessColoniesNeckPlant3'],
      numberOfWingedColoniesNeckPlant3: map['numberOfWingedColoniesNeckPlant3'],
      numberOfWinglessColoniesBaseOfPseudostemPlant3:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant3'],
      numberOfWingedColoniesBaseOfPseudostemPlant3:
          map['numberOfWingedColoniesBaseOfPseudostemPlant3'],
      selectedOptionCMVPlant3: map['selectedOptionCMVPlant3'],
      selectedOptionBSVPlant3: map['selectedOptionBSVPlant3'],
      selectedOptionBXWPlant3: map['selectedOptionBXWPlant3'],
      selectedOptionSigatokaPlant3: map['selectedOptionSigatokaPlant3'],
      selectedOptionFusariumWiltPlant3: map['selectedOptionFusariumWiltPlant3'],
      sampleCollectedPlant3Controller: map['sampleCollectedPlant3Controller'],

      //Plant04
      totalSuckerNumberPlant4Controller:
          map['totalSuckerNumberPlant4Controller'],
      surveyedSuckerPlant4Controller: map['surveyedSuckerPlant4Controller'],
      selectedOptionDiseaseStatePlant4: map['selectedOptionDiseaseStatePlant4'],
      no_symptomsPlant4: map['no_symptomsPlant4'],
      bunchingPlant4: map['bunchingPlant4'],
      dotDashSymptomsOnLeavesPlant4: map['dotDashSymptomsOnLeavesPlant4'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked'],
      selectedOptionSeverityScorePlant4:
          map['selectedOptionSeverityScorePlant4'],
      selectedOptionVarietyPlant4: map['selectedOptionVarietyPlant4'],
      localVarietyOtherPlant4Controller:
          map['localVarietyOtherPlant4Controller'],
      selectedImagePlant4Path: map['selectedImagePlant4Path'],
      selectedImagePlant4Size: map['selectedImagePlant4Size'],
      numberOfWinglessColoniesLeafSheathPlant4:
          map['numberOfWinglessColoniesLeafSheathPlant4'],
      numberOfWingedColoniesLeafSheathPlant4:
          map['numberOfWingedColoniesLeafSheathPlant4'],
      numberOfWinglessColoniesNeckPlant4:
          map['numberOfWinglessColoniesNeckPlant4'],
      numberOfWingedColoniesNeckPlant4: map['numberOfWingedColoniesNeckPlant4'],
      numberOfWinglessColoniesBaseOfPseudostemPlant4:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant4'],
      numberOfWingedColoniesBaseOfPseudostemPlant4:
          map['numberOfWingedColoniesBaseOfPseudostemPlant4'],
      selectedOptionCMVPlant4: map['selectedOptionCMVPlant4'],
      selectedOptionBSVPlant4: map['selectedOptionBSVPlant4'],
      selectedOptionBXWPlant4: map['selectedOptionBXWPlant4'],
      selectedOptionSigatokaPlant4: map['selectedOptionSigatokaPlant4'],
      selectedOptionFusariumWiltPlant4: map['selectedOptionFusariumWiltPlant4'],
      sampleCollectedPlant4Controller: map['sampleCollectedPlant4Controller'],

      //Plant05
      totalSuckerNumberPlant5Controller:
          map['totalSuckerNumberPlant5Controller'],
      surveyedSuckerPlant5Controller: map['surveyedSuckerPlant5Controller'],
      selectedOptionDiseaseStatePlant5: map['selectedOptionDiseaseStatePlant5'],
      no_symptomsPlant5: map['no_symptomsPlant5'],
      bunchingPlant5: map['bunchingPlant5'],
      dotDashSymptomsOnLeavesPlant5: map['dotDashSymptomsOnLeavesPlant5'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant5Checked'],
      selectedOptionSeverityScorePlant5:
          map['selectedOptionSeverityScorePlant5'],
      selectedOptionVarietyPlant5: map['selectedOptionVarietyPlant5'],
      localVarietyOtherPlant5Controller:
          map['localVarietyOtherPlant5Controller'],
      selectedImagePlant5Path: map['selectedImagePlant5Path'],
      selectedImagePlant5Size: map['selectedImagePlant5Size'],
      numberOfWinglessColoniesLeafSheathPlant5:
          map['numberOfWinglessColoniesLeafSheathPlant5'],
      numberOfWingedColoniesLeafSheathPlant5:
          map['numberOfWingedColoniesLeafSheathPlant5'],
      numberOfWinglessColoniesNeckPlant5:
          map['numberOfWinglessColoniesNeckPlant5'],
      numberOfWingedColoniesNeckPlant5: map['numberOfWingedColoniesNeckPlant5'],
      numberOfWinglessColoniesBaseOfPseudostemPlant5:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant5'],
      numberOfWingedColoniesBaseOfPseudostemPlant5:
          map['numberOfWingedColoniesBaseOfPseudostemPlant5'],
      selectedOptionCMVPlant5: map['selectedOptionCMVPlant5'],
      selectedOptionBSVPlant5: map['selectedOptionBSVPlant5'],
      selectedOptionBXWPlant5: map['selectedOptionBXWPlant5'],
      selectedOptionSigatokaPlant5: map['selectedOptionSigatokaPlant5'],
      selectedOptionFusariumWiltPlant5: map['selectedOptionFusariumWiltPlant5'],
      sampleCollectedPlant5Controller: map['sampleCollectedPlant5Controller'],

      //Plant06
      totalSuckerNumberPlant6Controller:
          map['totalSuckerNumberPlant6Controller'],
      surveyedSuckerPlant6Controller: map['surveyedSuckerPlant6Controller'],
      selectedOptionDiseaseStatePlant6: map['selectedOptionDiseaseStatePlant6'],
      no_symptomsPlant6: map['no_symptomsPlant6'],
      bunchingPlant6: map['bunchingPlant6'],
      dotDashSymptomsOnLeavesPlant6: map['dotDashSymptomsOnLeavesPlant6'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant6Checked'],
      selectedOptionSeverityScorePlant6:
          map['selectedOptionSeverityScorePlant6'],
      selectedOptionVarietyPlant6: map['selectedOptionVarietyPlant6'],
      localVarietyOtherPlant6Controller:
          map['localVarietyOtherPlant6Controller'],
      selectedImagePlant6Path: map['selectedImagePlant6Path'],
      selectedImagePlant6Size: map['selectedImagePlant6Size'],
      numberOfWinglessColoniesLeafSheathPlant6:
          map['numberOfWinglessColoniesLeafSheathPlant6'],
      numberOfWingedColoniesLeafSheathPlant6:
          map['numberOfWingedColoniesLeafSheathPlant6'],
      numberOfWinglessColoniesNeckPlant6:
          map['numberOfWinglessColoniesNeckPlant6'],
      numberOfWingedColoniesNeckPlant6: map['numberOfWingedColoniesNeckPlant6'],
      numberOfWinglessColoniesBaseOfPseudostemPlant6:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant6'],
      numberOfWingedColoniesBaseOfPseudostemPlant6:
          map['numberOfWingedColoniesBaseOfPseudostemPlant6'],
      selectedOptionCMVPlant6: map['selectedOptionCMVPlant6'],
      selectedOptionBSVPlant6: map['selectedOptionBSVPlant6'],
      selectedOptionBXWPlant6: map['selectedOptionBXWPlant6'],
      selectedOptionSigatokaPlant6: map['selectedOptionSigatokaPlant6'],
      selectedOptionFusariumWiltPlant6: map['selectedOptionFusariumWiltPlant6'],
      sampleCollectedPlant6Controller: map['sampleCollectedPlant6Controller'],

      //Plant07
      totalSuckerNumberPlant7Controller:
          map['totalSuckerNumberPlant7Controller'],
      surveyedSuckerPlant7Controller: map['surveyedSuckerPlant7Controller'],
      selectedOptionDiseaseStatePlant7: map['selectedOptionDiseaseStatePlant7'],
      no_symptomsPlant7: map['no_symptomsPlant7'],
      bunchingPlant7: map['bunchingPlant7'],
      dotDashSymptomsOnLeavesPlant7: map['dotDashSymptomsOnLeavesPlant7'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked'],
      selectedOptionSeverityScorePlant7:
          map['selectedOptionSeverityScorePlant7'],
      selectedOptionVarietyPlant7: map['selectedOptionVarietyPlant7'],
      localVarietyOtherPlant7Controller:
          map['localVarietyOtherPlant7Controller'],
      selectedImagePlant7Path: map['selectedImagePlant7Path'],
      selectedImagePlant7Size: map['selectedImagePlant7Size'],
      numberOfWinglessColoniesLeafSheathPlant7:
          map['numberOfWinglessColoniesLeafSheathPlant7'],
      numberOfWingedColoniesLeafSheathPlant7:
          map['numberOfWingedColoniesLeafSheathPlant7'],
      numberOfWinglessColoniesNeckPlant7:
          map['numberOfWinglessColoniesNeckPlant7'],
      numberOfWingedColoniesNeckPlant7: map['numberOfWingedColoniesNeckPlant7'],
      numberOfWinglessColoniesBaseOfPseudostemPlant7:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant7'],
      numberOfWingedColoniesBaseOfPseudostemPlant7:
          map['numberOfWingedColoniesBaseOfPseudostemPlant7'],
      selectedOptionCMVPlant7: map['selectedOptionCMVPlant7'],
      selectedOptionBSVPlant7: map['selectedOptionBSVPlant7'],
      selectedOptionBXWPlant7: map['selectedOptionBXWPlant7'],
      selectedOptionSigatokaPlant7: map['selectedOptionSigatokaPlant7'],
      selectedOptionFusariumWiltPlant7: map['selectedOptionFusariumWiltPlant7'],
      sampleCollectedPlant7Controller: map['sampleCollectedPlant7Controller'],

      //Plant08
      totalSuckerNumberPlant8Controller:
          map['totalSuckerNumberPlant8Controller'],
      surveyedSuckerPlant8Controller: map['surveyedSuckerPlant8Controller'],
      selectedOptionDiseaseStatePlant8: map['selectedOptionDiseaseStatePlant8'],
      no_symptomsPlant8: map['no_symptomsPlant8'],
      bunchingPlant8: map['bunchingPlant8'],
      dotDashSymptomsOnLeavesPlant8: map['dotDashSymptomsOnLeavesPlant8'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant8Checked'],
      selectedOptionSeverityScorePlant8:
          map['selectedOptionSeverityScorePlant8'],
      selectedOptionVarietyPlant8: map['selectedOptionVarietyPlant8'],
      localVarietyOtherPlant8Controller:
          map['localVarietyOtherPlant8Controller'],
      selectedImagePlant8Path: map['selectedImagePlant8Path'],
      selectedImagePlant8Size: map['selectedImagePlant8Size'],
      numberOfWinglessColoniesLeafSheathPlant8:
          map['numberOfWinglessColoniesLeafSheathPlant8'],
      numberOfWingedColoniesLeafSheathPlant8:
          map['numberOfWingedColoniesLeafSheathPlant8'],
      numberOfWinglessColoniesNeckPlant8:
          map['numberOfWinglessColoniesNeckPlant8'],
      numberOfWingedColoniesNeckPlant8: map['numberOfWingedColoniesNeckPlant8'],
      numberOfWinglessColoniesBaseOfPseudostemPlant8:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant8'],
      numberOfWingedColoniesBaseOfPseudostemPlant8:
          map['numberOfWingedColoniesBaseOfPseudostemPlant8'],
      selectedOptionCMVPlant8: map['selectedOptionCMVPlant8'],
      selectedOptionBSVPlant8: map['selectedOptionBSVPlant8'],
      selectedOptionBXWPlant8: map['selectedOptionBXWPlant8'],
      selectedOptionSigatokaPlant8: map['selectedOptionSigatokaPlant8'],
      selectedOptionFusariumWiltPlant8: map['selectedOptionFusariumWiltPlant8'],
      sampleCollectedPlant8Controller: map['sampleCollectedPlant8Controller'],

      //Plant09
      totalSuckerNumberPlant9Controller:
          map['totalSuckerNumberPlant9Controller'],
      surveyedSuckerPlant9Controller: map['surveyedSuckerPlant9Controller'],
      selectedOptionDiseaseStatePlant9: map['selectedOptionDiseaseStatePlant9'],
      no_symptomsPlant9: map['no_symptomsPlant9'],
      bunchingPlant9: map['bunchingPlant9'],
      dotDashSymptomsOnLeavesPlant9: map['dotDashSymptomsOnLeavesPlant9'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked'],
      selectedOptionSeverityScorePlant9:
          map['selectedOptionSeverityScorePlant9'],
      selectedOptionVarietyPlant9: map['selectedOptionVarietyPlant9'],
      localVarietyOtherPlant9Controller:
          map['localVarietyOtherPlant9Controller'],
      selectedImagePlant9Path: map['selectedImagePlant9Path'],
      selectedImagePlant9Size: map['selectedImagePlant9Size'],
      numberOfWinglessColoniesLeafSheathPlant9:
          map['numberOfWinglessColoniesLeafSheathPlant9'],
      numberOfWingedColoniesLeafSheathPlant9:
          map['numberOfWingedColoniesLeafSheathPlant9'],
      numberOfWinglessColoniesNeckPlant9:
          map['numberOfWinglessColoniesNeckPlant9'],
      numberOfWingedColoniesNeckPlant9: map['numberOfWingedColoniesNeckPlant9'],
      numberOfWinglessColoniesBaseOfPseudostemPlant9:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant9'],
      numberOfWingedColoniesBaseOfPseudostemPlant9:
          map['numberOfWingedColoniesBaseOfPseudostemPlant9'],
      selectedOptionCMVPlant9: map['selectedOptionCMVPlant9'],
      selectedOptionBSVPlant9: map['selectedOptionBSVPlant9'],
      selectedOptionBXWPlant9: map['selectedOptionBXWPlant9'],
      selectedOptionSigatokaPlant9: map['selectedOptionSigatokaPlant9'],
      selectedOptionFusariumWiltPlant9: map['selectedOptionFusariumWiltPlant9'],
      sampleCollectedPlant9Controller: map['sampleCollectedPlant9Controller'],

      //Plant10
      totalSuckerNumberPlant10Controller:
          map['totalSuckerNumberPlant10Controller'],
      surveyedSuckerPlant10Controller: map['surveyedSuckerPlant10Controller'],
      selectedOptionDiseaseStatePlant10:
          map['selectedOptionDiseaseStatePlant10'],
      no_symptomsPlant10: map['no_symptomsPlant10'],
      bunchingPlant10: map['bunchingPlant10'],
      dotDashSymptomsOnLeavesPlant10: map['dotDashSymptomsOnLeavesPlant10'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant10Checked'],
      selectedOptionSeverityScorePlant10:
          map['selectedOptionSeverityScorePlant10'],
      selectedOptionVarietyPlant10: map['selectedOptionVarietyPlant10'],
      localVarietyOtherPlant10Controller:
          map['localVarietyOtherPlant10Controller'],
      selectedImagePlant10Path: map['selectedImagePlant10Path'],
      selectedImagePlant10Size: map['selectedImagePlant10Size'],
      numberOfWinglessColoniesLeafSheathPlant10:
          map['numberOfWinglessColoniesLeafSheathPlant10'],
      numberOfWingedColoniesLeafSheathPlant10:
          map['numberOfWingedColoniesLeafSheathPlant10'],
      numberOfWinglessColoniesNeckPlant10:
          map['numberOfWinglessColoniesNeckPlant10'],
      numberOfWingedColoniesNeckPlant10:
          map['numberOfWingedColoniesNeckPlant10'],
      numberOfWinglessColoniesBaseOfPseudostemPlant10:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant10'],
      numberOfWingedColoniesBaseOfPseudostemPlant10:
          map['numberOfWingedColoniesBaseOfPseudostemPlant10'],
      selectedOptionCMVPlant10: map['selectedOptionCMVPlant10'],
      selectedOptionBSVPlant10: map['selectedOptionBSVPlant10'],
      selectedOptionBXWPlant10: map['selectedOptionBXWPlant10'],
      selectedOptionSigatokaPlant10: map['selectedOptionSigatokaPlant10'],
      selectedOptionFusariumWiltPlant10:
          map['selectedOptionFusariumWiltPlant10'],
      sampleCollectedPlant10Controller: map['sampleCollectedPlant10Controller'],

      //Plant11
      totalSuckerNumberPlant11Controller:
          map['totalSuckerNumberPlant11Controller'],
      surveyedSuckerPlant11Controller: map['surveyedSuckerPlant11Controller'],
      selectedOptionDiseaseStatePlant11:
          map['selectedOptionDiseaseStatePlant11'],
      no_symptomsPlant11: map['no_symptomsPlant11'],
      bunchingPlant11: map['bunchingPlant11'],
      dotDashSymptomsOnLeavesPlant11: map['dotDashSymptomsOnLeavesPlant11'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant11Checked'],
      selectedOptionSeverityScorePlant11:
          map['selectedOptionSeverityScorePlant11'],
      selectedOptionVarietyPlant11: map['selectedOptionVarietyPlant11'],
      localVarietyOtherPlant11Controller:
          map['localVarietyOtherPlant11Controller'],
      selectedImagePlant11Path: map['selectedImagePlant11Path'],
      selectedImagePlant11Size: map['selectedImagePlant11Size'],
      numberOfWinglessColoniesLeafSheathPlant11:
          map['numberOfWinglessColoniesLeafSheathPlant11'],
      numberOfWingedColoniesLeafSheathPlant11:
          map['numberOfWingedColoniesLeafSheathPlant11'],
      numberOfWinglessColoniesNeckPlant11:
          map['numberOfWinglessColoniesNeckPlant11'],
      numberOfWingedColoniesNeckPlant11:
          map['numberOfWingedColoniesNeckPlant11'],
      numberOfWinglessColoniesBaseOfPseudostemPlant11:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant11'],
      numberOfWingedColoniesBaseOfPseudostemPlant11:
          map['numberOfWingedColoniesBaseOfPseudostemPlant11'],
      selectedOptionCMVPlant11: map['selectedOptionCMVPlant11'],
      selectedOptionBSVPlant11: map['selectedOptionBSVPlant11'],
      selectedOptionBXWPlant11: map['selectedOptionBXWPlant11'],
      selectedOptionSigatokaPlant11: map['selectedOptionSigatokaPlant11'],
      selectedOptionFusariumWiltPlant11:
          map['selectedOptionFusariumWiltPlant11'],
      sampleCollectedPlant11Controller: map['sampleCollectedPlant11Controller'],

      //Plant12
      totalSuckerNumberPlant12Controller:
          map['totalSuckerNumberPlant12Controller'],
      surveyedSuckerPlant12Controller: map['surveyedSuckerPlant12Controller'],
      selectedOptionDiseaseStatePlant12:
          map['selectedOptionDiseaseStatePlant12'],
      no_symptomsPlant12: map['no_symptomsPlant12'],
      bunchingPlant12: map['bunchingPlant12'],
      dotDashSymptomsOnLeavesPlant12: map['dotDashSymptomsOnLeavesPlant12'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked'],
      selectedOptionSeverityScorePlant12:
          map['selectedOptionSeverityScorePlant12'],
      selectedOptionVarietyPlant12: map['selectedOptionVarietyPlant12'],
      localVarietyOtherPlant12Controller:
          map['localVarietyOtherPlant12Controller'],
      selectedImagePlant12Path: map['selectedImagePlant12Path'],
      selectedImagePlant12Size: map['selectedImagePlant12Size'],
      numberOfWinglessColoniesLeafSheathPlant12:
          map['numberOfWinglessColoniesLeafSheathPlant12'],
      numberOfWingedColoniesLeafSheathPlant12:
          map['numberOfWingedColoniesLeafSheathPlant12'],
      numberOfWinglessColoniesNeckPlant12:
          map['numberOfWinglessColoniesNeckPlant12'],
      numberOfWingedColoniesNeckPlant12:
          map['numberOfWingedColoniesNeckPlant12'],
      numberOfWinglessColoniesBaseOfPseudostemPlant12:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant12'],
      numberOfWingedColoniesBaseOfPseudostemPlant12:
          map['numberOfWingedColoniesBaseOfPseudostemPlant12'],
      selectedOptionCMVPlant12: map['selectedOptionCMVPlant12'],
      selectedOptionBSVPlant12: map['selectedOptionBSVPlant12'],
      selectedOptionBXWPlant12: map['selectedOptionBXWPlant12'],
      selectedOptionSigatokaPlant12: map['selectedOptionSigatokaPlant12'],
      selectedOptionFusariumWiltPlant12:
          map['selectedOptionFusariumWiltPlant12'],
      sampleCollectedPlant12Controller: map['sampleCollectedPlant12Controller'],

      //Plant13
      totalSuckerNumberPlant13Controller:
          map['totalSuckerNumberPlant13Controller'],
      surveyedSuckerPlant13Controller: map['surveyedSuckerPlant13Controller'],
      selectedOptionDiseaseStatePlant13:
          map['selectedOptionDiseaseStatePlant13'],
      no_symptomsPlant13: map['no_symptomsPlant13'],
      bunchingPlant13: map['bunchingPlant13'],
      dotDashSymptomsOnLeavesPlant13: map['dotDashSymptomsOnLeavesPlant13'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked'],
      selectedOptionSeverityScorePlant13:
          map['selectedOptionSeverityScorePlant13'],
      selectedOptionVarietyPlant13: map['selectedOptionVarietyPlant13'],
      localVarietyOtherPlant13Controller:
          map['localVarietyOtherPlant13Controller'],
      selectedImagePlant13Path: map['selectedImagePlant13Path'],
      selectedImagePlant13Size: map['selectedImagePlant13Size'],
      numberOfWinglessColoniesLeafSheathPlant13:
          map['numberOfWinglessColoniesLeafSheathPlant13'],
      numberOfWingedColoniesLeafSheathPlant13:
          map['numberOfWingedColoniesLeafSheathPlant13'],
      numberOfWinglessColoniesNeckPlant13:
          map['numberOfWinglessColoniesNeckPlant13'],
      numberOfWingedColoniesNeckPlant13:
          map['numberOfWingedColoniesNeckPlant13'],
      numberOfWinglessColoniesBaseOfPseudostemPlant13:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant13'],
      numberOfWingedColoniesBaseOfPseudostemPlant13:
          map['numberOfWingedColoniesBaseOfPseudostemPlant13'],
      selectedOptionCMVPlant13: map['selectedOptionCMVPlant13'],
      selectedOptionBSVPlant13: map['selectedOptionBSVPlant13'],
      selectedOptionBXWPlant13: map['selectedOptionBXWPlant13'],
      selectedOptionSigatokaPlant13: map['selectedOptionSigatokaPlant13'],
      selectedOptionFusariumWiltPlant13:
          map['selectedOptionFusariumWiltPlant13'],
      sampleCollectedPlant13Controller: map['sampleCollectedPlant13Controller'],

      //Plant14
      totalSuckerNumberPlant14Controller:
          map['totalSuckerNumberPlant14Controller'],
      surveyedSuckerPlant14Controller: map['surveyedSuckerPlant14Controller'],
      selectedOptionDiseaseStatePlant14:
          map['selectedOptionDiseaseStatePlant14'],
      no_symptomsPlant14: map['no_symptomsPlant14'],
      bunchingPlant14: map['bunchingPlant14'],
      dotDashSymptomsOnLeavesPlant14: map['dotDashSymptomsOnLeavesPlant14'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant14Checked'],
      selectedOptionSeverityScorePlant14:
          map['selectedOptionSeverityScorePlant14'],
      selectedOptionVarietyPlant14: map['selectedOptionVarietyPlant14'],
      localVarietyOtherPlant14Controller:
          map['localVarietyOtherPlant14Controller'],
      selectedImagePlant14Path: map['selectedImagePlant14Path'],
      selectedImagePlant14Size: map['selectedImagePlant14Size'],
      numberOfWinglessColoniesLeafSheathPlant14:
          map['numberOfWinglessColoniesLeafSheathPlant14'],
      numberOfWingedColoniesLeafSheathPlant14:
          map['numberOfWingedColoniesLeafSheathPlant14'],
      numberOfWinglessColoniesNeckPlant14:
          map['numberOfWinglessColoniesNeckPlant14'],
      numberOfWingedColoniesNeckPlant14:
          map['numberOfWingedColoniesNeckPlant14'],
      numberOfWinglessColoniesBaseOfPseudostemPlant14:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant14'],
      numberOfWingedColoniesBaseOfPseudostemPlant14:
          map['numberOfWingedColoniesBaseOfPseudostemPlant14'],
      selectedOptionCMVPlant14: map['selectedOptionCMVPlant14'],
      selectedOptionBSVPlant14: map['selectedOptionBSVPlant14'],
      selectedOptionBXWPlant14: map['selectedOptionBXWPlant14'],
      selectedOptionSigatokaPlant14: map['selectedOptionSigatokaPlant14'],
      selectedOptionFusariumWiltPlant14:
          map['selectedOptionFusariumWiltPlant14'],
      sampleCollectedPlant14Controller: map['sampleCollectedPlant14Controller'],

      //Plant15
      totalSuckerNumberPlant15Controller:
          map['totalSuckerNumberPlant15Controller'],
      surveyedSuckerPlant15Controller: map['surveyedSuckerPlant15Controller'],
      selectedOptionDiseaseStatePlant15:
          map['selectedOptionDiseaseStatePlant15'],
      no_symptomsPlant15: map['no_symptomsPlant15'],
      bunchingPlant15: map['bunchingPlant15'],
      dotDashSymptomsOnLeavesPlant15: map['dotDashSymptomsOnLeavesPlant15'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant15Checked'],
      selectedOptionSeverityScorePlant15:
          map['selectedOptionSeverityScorePlant15'],
      selectedOptionVarietyPlant15: map['selectedOptionVarietyPlant15'],
      localVarietyOtherPlant15Controller:
          map['localVarietyOtherPlant15Controller'],
      selectedImagePlant15Path: map['selectedImagePlant15Path'],
      selectedImagePlant15Size: map['selectedImagePlant15Size'],
      numberOfWinglessColoniesLeafSheathPlant15:
          map['numberOfWinglessColoniesLeafSheathPlant15'],
      numberOfWingedColoniesLeafSheathPlant15:
          map['numberOfWingedColoniesLeafSheathPlant15'],
      numberOfWinglessColoniesNeckPlant15:
          map['numberOfWinglessColoniesNeckPlant15'],
      numberOfWingedColoniesNeckPlant15:
          map['numberOfWingedColoniesNeckPlant15'],
      numberOfWinglessColoniesBaseOfPseudostemPlant15:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant15'],
      numberOfWingedColoniesBaseOfPseudostemPlant15:
          map['numberOfWingedColoniesBaseOfPseudostemPlant15'],
      selectedOptionCMVPlant15: map['selectedOptionCMVPlant15'],
      selectedOptionBSVPlant15: map['selectedOptionBSVPlant15'],
      selectedOptionBXWPlant15: map['selectedOptionBXWPlant15'],
      selectedOptionSigatokaPlant15: map['selectedOptionSigatokaPlant15'],
      selectedOptionFusariumWiltPlant15:
          map['selectedOptionFusariumWiltPlant15'],
      sampleCollectedPlant15Controller: map['sampleCollectedPlant15Controller'],

      //Plant16
      totalSuckerNumberPlant16Controller:
          map['totalSuckerNumberPlant16Controller'],
      surveyedSuckerPlant16Controller: map['surveyedSuckerPlant16Controller'],
      selectedOptionDiseaseStatePlant16:
          map['selectedOptionDiseaseStatePlant16'],
      no_symptomsPlant16: map['no_symptomsPlant16'],
      bunchingPlant16: map['bunchingPlant16'],
      dotDashSymptomsOnLeavesPlant16: map['dotDashSymptomsOnLeavesPlant16'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant16Checked'],
      selectedOptionSeverityScorePlant16:
          map['selectedOptionSeverityScorePlant16'],
      selectedOptionVarietyPlant16: map['selectedOptionVarietyPlant16'],
      localVarietyOtherPlant16Controller:
          map['localVarietyOtherPlant16Controller'],
      selectedImagePlant16Path: map['selectedImagePlant16Path'],
      selectedImagePlant16Size: map['selectedImagePlant16Size'],
      numberOfWinglessColoniesLeafSheathPlant16:
          map['numberOfWinglessColoniesLeafSheathPlant16'],
      numberOfWingedColoniesLeafSheathPlant16:
          map['numberOfWingedColoniesLeafSheathPlant16'],
      numberOfWinglessColoniesNeckPlant16:
          map['numberOfWinglessColoniesNeckPlant16'],
      numberOfWingedColoniesNeckPlant16:
          map['numberOfWingedColoniesNeckPlant16'],
      numberOfWinglessColoniesBaseOfPseudostemPlant16:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant16'],
      numberOfWingedColoniesBaseOfPseudostemPlant16:
          map['numberOfWingedColoniesBaseOfPseudostemPlant16'],
      selectedOptionCMVPlant16: map['selectedOptionCMVPlant16'],
      selectedOptionBSVPlant16: map['selectedOptionBSVPlant16'],
      selectedOptionBXWPlant16: map['selectedOptionBXWPlant16'],
      selectedOptionSigatokaPlant16: map['selectedOptionSigatokaPlant16'],
      selectedOptionFusariumWiltPlant16:
          map['selectedOptionFusariumWiltPlant16'],
      sampleCollectedPlant16Controller: map['sampleCollectedPlant16Controller'],

      //Plant17
      totalSuckerNumberPlant17Controller:
          map['totalSuckerNumberPlant17Controller'],
      surveyedSuckerPlant17Controller: map['surveyedSuckerPlant17Controller'],
      selectedOptionDiseaseStatePlant17:
          map['selectedOptionDiseaseStatePlant17'],
      no_symptomsPlant17: map['no_symptomsPlant17'],
      bunchingPlant17: map['bunchingPlant17'],
      dotDashSymptomsOnLeavesPlant17: map['dotDashSymptomsOnLeavesPlant17'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant17Checked'],
      selectedOptionSeverityScorePlant17:
          map['selectedOptionSeverityScorePlant17'],
      selectedOptionVarietyPlant17: map['selectedOptionVarietyPlant17'],
      localVarietyOtherPlant17Controller:
          map['localVarietyOtherPlant17Controller'],
      selectedImagePlant17Path: map['selectedImagePlant17Path'],
      selectedImagePlant17Size: map['selectedImagePlant17Size'],
      numberOfWinglessColoniesLeafSheathPlant17:
          map['numberOfWinglessColoniesLeafSheathPlant17'],
      numberOfWingedColoniesLeafSheathPlant17:
          map['numberOfWingedColoniesLeafSheathPlant17'],
      numberOfWinglessColoniesNeckPlant17:
          map['numberOfWinglessColoniesNeckPlant17'],
      numberOfWingedColoniesNeckPlant17:
          map['numberOfWingedColoniesNeckPlant17'],
      numberOfWinglessColoniesBaseOfPseudostemPlant17:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant17'],
      numberOfWingedColoniesBaseOfPseudostemPlant17:
          map['numberOfWingedColoniesBaseOfPseudostemPlant17'],
      selectedOptionCMVPlant17: map['selectedOptionCMVPlant17'],
      selectedOptionBSVPlant17: map['selectedOptionBSVPlant17'],
      selectedOptionBXWPlant17: map['selectedOptionBXWPlant17'],
      selectedOptionSigatokaPlant17: map['selectedOptionSigatokaPlant17'],
      selectedOptionFusariumWiltPlant17:
          map['selectedOptionFusariumWiltPlant17'],
      sampleCollectedPlant17Controller: map['sampleCollectedPlant17Controller'],

      //Plant18
      totalSuckerNumberPlant18Controller:
          map['totalSuckerNumberPlant18Controller'],
      surveyedSuckerPlant18Controller: map['surveyedSuckerPlant18Controller'],
      selectedOptionDiseaseStatePlant18:
          map['selectedOptionDiseaseStatePlant18'],
      no_symptomsPlant18: map['no_symptomsPlant18'],
      bunchingPlant18: map['bunchingPlant18'],
      dotDashSymptomsOnLeavesPlant18: map['dotDashSymptomsOnLeavesPlant18'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant18Checked'],
      selectedOptionSeverityScorePlant18:
          map['selectedOptionSeverityScorePlant18'],
      selectedOptionVarietyPlant18: map['selectedOptionVarietyPlant18'],
      localVarietyOtherPlant18Controller:
          map['localVarietyOtherPlant18Controller'],
      selectedImagePlant18Path: map['selectedImagePlant18Path'],
      selectedImagePlant18Size: map['selectedImagePlant18Size'],
      numberOfWinglessColoniesLeafSheathPlant18:
          map['numberOfWinglessColoniesLeafSheathPlant18'],
      numberOfWingedColoniesLeafSheathPlant18:
          map['numberOfWingedColoniesLeafSheathPlant18'],
      numberOfWinglessColoniesNeckPlant18:
          map['numberOfWinglessColoniesNeckPlant18'],
      numberOfWingedColoniesNeckPlant18:
          map['numberOfWingedColoniesNeckPlant18'],
      numberOfWinglessColoniesBaseOfPseudostemPlant18:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant18'],
      numberOfWingedColoniesBaseOfPseudostemPlant18:
          map['numberOfWingedColoniesBaseOfPseudostemPlant18'],
      selectedOptionCMVPlant18: map['selectedOptionCMVPlant18'],
      selectedOptionBSVPlant18: map['selectedOptionBSVPlant18'],
      selectedOptionBXWPlant18: map['selectedOptionBXWPlant18'],
      selectedOptionSigatokaPlant18: map['selectedOptionSigatokaPlant18'],
      selectedOptionFusariumWiltPlant18:
          map['selectedOptionFusariumWiltPlant18'],
      sampleCollectedPlant18Controller: map['sampleCollectedPlant18Controller'],

      //Plant19
      totalSuckerNumberPlant19Controller:
          map['totalSuckerNumberPlant19Controller'],
      surveyedSuckerPlant19Controller: map['surveyedSuckerPlant19Controller'],
      selectedOptionDiseaseStatePlant19:
          map['selectedOptionDiseaseStatePlant19'],
      no_symptomsPlant19: map['no_symptomsPlant19'],
      bunchingPlant19: map['bunchingPlant19'],
      dotDashSymptomsOnLeavesPlant19: map['dotDashSymptomsOnLeavesPlant19'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant19Checked'],
      selectedOptionSeverityScorePlant19:
          map['selectedOptionSeverityScorePlant19'],
      selectedOptionVarietyPlant19: map['selectedOptionVarietyPlant19'],
      localVarietyOtherPlant19Controller:
          map['localVarietyOtherPlant19Controller'],
      selectedImagePlant19Path: map['selectedImagePlant19Path'],
      selectedImagePlant19Size: map['selectedImagePlant19Size'],
      numberOfWinglessColoniesLeafSheathPlant19:
          map['numberOfWinglessColoniesLeafSheathPlant19'],
      numberOfWingedColoniesLeafSheathPlant19:
          map['numberOfWingedColoniesLeafSheathPlant19'],
      numberOfWinglessColoniesNeckPlant19:
          map['numberOfWinglessColoniesNeckPlant19'],
      numberOfWingedColoniesNeckPlant19:
          map['numberOfWingedColoniesNeckPlant19'],
      numberOfWinglessColoniesBaseOfPseudostemPlant19:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant19'],
      numberOfWingedColoniesBaseOfPseudostemPlant19:
          map['numberOfWingedColoniesBaseOfPseudostemPlant19'],
      selectedOptionCMVPlant19: map['selectedOptionCMVPlant19'],
      selectedOptionBSVPlant19: map['selectedOptionBSVPlant19'],
      selectedOptionBXWPlant19: map['selectedOptionBXWPlant19'],
      selectedOptionSigatokaPlant19: map['selectedOptionSigatokaPlant19'],
      selectedOptionFusariumWiltPlant19:
          map['selectedOptionFusariumWiltPlant19'],
      sampleCollectedPlant19Controller: map['sampleCollectedPlant19Controller'],

      //Plant20
      totalSuckerNumberPlant20Controller:
          map['totalSuckerNumberPlant20Controller'],
      surveyedSuckerPlant20Controller: map['surveyedSuckerPlant20Controller'],
      selectedOptionDiseaseStatePlant20:
          map['selectedOptionDiseaseStatePlant20'],
      no_symptomsPlant20: map['no_symptomsPlant20'],
      bunchingPlant20: map['bunchingPlant20'],
      dotDashSymptomsOnLeavesPlant20: map['dotDashSymptomsOnLeavesPlant20'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked'],
      selectedOptionSeverityScorePlant20:
          map['selectedOptionSeverityScorePlant20'],
      selectedOptionVarietyPlant20: map['selectedOptionVarietyPlant20'],
      localVarietyOtherPlant20Controller:
          map['localVarietyOtherPlant20Controller'],
      selectedImagePlant20Path: map['selectedImagePlant20Path'],
      selectedImagePlant20Size: map['selectedImagePlant20Size'],
      numberOfWinglessColoniesLeafSheathPlant20:
          map['numberOfWinglessColoniesLeafSheathPlant20'],
      numberOfWingedColoniesLeafSheathPlant20:
          map['numberOfWingedColoniesLeafSheathPlant20'],
      numberOfWinglessColoniesNeckPlant20:
          map['numberOfWinglessColoniesNeckPlant20'],
      numberOfWingedColoniesNeckPlant20:
          map['numberOfWingedColoniesNeckPlant20'],
      numberOfWinglessColoniesBaseOfPseudostemPlant20:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant20'],
      numberOfWingedColoniesBaseOfPseudostemPlant20:
          map['numberOfWingedColoniesBaseOfPseudostemPlant20'],
      selectedOptionCMVPlant20: map['selectedOptionCMVPlant20'],
      selectedOptionBSVPlant20: map['selectedOptionBSVPlant20'],
      selectedOptionBXWPlant20: map['selectedOptionBXWPlant20'],
      selectedOptionSigatokaPlant20: map['selectedOptionSigatokaPlant20'],
      selectedOptionFusariumWiltPlant20:
          map['selectedOptionFusariumWiltPlant20'],
      sampleCollectedPlant20Controller: map['sampleCollectedPlant20Controller'],
    );
  }
}

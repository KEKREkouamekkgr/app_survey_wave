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

  //Plant21
  int totalSuckerNumberPlant21Controller;
  int surveyedSuckerPlant21Controller;
  String selectedOptionDiseaseStatePlant21;
  String no_symptomsPlant21;
  String bunchingPlant21;
  String dotDashSymptomsOnLeavesPlant21;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked;
  String selectedOptionSeverityScorePlant21;
  String selectedOptionVarietyPlant21;
  String localVarietyOtherPlant21Controller;
  String selectedImagePlant21Path;
  String selectedImagePlant21Size;
  int numberOfWinglessColoniesLeafSheathPlant21;
  int numberOfWingedColoniesLeafSheathPlant21;
  int numberOfWinglessColoniesNeckPlant21;
  int numberOfWingedColoniesNeckPlant21;
  int numberOfWinglessColoniesBaseOfPseudostemPlant21;
  int numberOfWingedColoniesBaseOfPseudostemPlant21;
  String selectedOptionCMVPlant21;
  String selectedOptionBSVPlant21;
  String selectedOptionBXWPlant21;
  String selectedOptionSigatokaPlant21;
  String selectedOptionFusariumWiltPlant21;
  String sampleCollectedPlant21Controller;

  //Plant22
  int totalSuckerNumberPlant22Controller;
  int surveyedSuckerPlant22Controller;
  String selectedOptionDiseaseStatePlant22;
  String no_symptomsPlant22;
  String bunchingPlant22;
  String dotDashSymptomsOnLeavesPlant22;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked;
  String selectedOptionSeverityScorePlant22;
  String selectedOptionVarietyPlant22;
  String localVarietyOtherPlant22Controller;
  String selectedImagePlant22Path;
  String selectedImagePlant22Size;
  int numberOfWinglessColoniesLeafSheathPlant22;
  int numberOfWingedColoniesLeafSheathPlant22;
  int numberOfWinglessColoniesNeckPlant22;
  int numberOfWingedColoniesNeckPlant22;
  int numberOfWinglessColoniesBaseOfPseudostemPlant22;
  int numberOfWingedColoniesBaseOfPseudostemPlant22;
  String selectedOptionCMVPlant22;
  String selectedOptionBSVPlant22;
  String selectedOptionBXWPlant22;
  String selectedOptionSigatokaPlant22;
  String selectedOptionFusariumWiltPlant22;
  String sampleCollectedPlant22Controller;

  //Plant23
  int totalSuckerNumberPlant23Controller;
  int surveyedSuckerPlant23Controller;
  String selectedOptionDiseaseStatePlant23;
  String no_symptomsPlant23;
  String bunchingPlant23;
  String dotDashSymptomsOnLeavesPlant23;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked;
  String selectedOptionSeverityScorePlant23;
  String selectedOptionVarietyPlant23;
  String localVarietyOtherPlant23Controller;
  String selectedImagePlant23Path;
  String selectedImagePlant23Size;
  int numberOfWinglessColoniesLeafSheathPlant23;
  int numberOfWingedColoniesLeafSheathPlant23;
  int numberOfWinglessColoniesNeckPlant23;
  int numberOfWingedColoniesNeckPlant23;
  int numberOfWinglessColoniesBaseOfPseudostemPlant23;
  int numberOfWingedColoniesBaseOfPseudostemPlant23;
  String selectedOptionCMVPlant23;
  String selectedOptionBSVPlant23;
  String selectedOptionBXWPlant23;
  String selectedOptionSigatokaPlant23;
  String selectedOptionFusariumWiltPlant23;
  String sampleCollectedPlant23Controller;

  //Plant24
  int totalSuckerNumberPlant24Controller;
  int surveyedSuckerPlant24Controller;
  String selectedOptionDiseaseStatePlant24;
  String no_symptomsPlant24;
  String bunchingPlant24;
  String dotDashSymptomsOnLeavesPlant24;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked;
  String selectedOptionSeverityScorePlant24;
  String selectedOptionVarietyPlant24;
  String localVarietyOtherPlant24Controller;
  String selectedImagePlant24Path;
  String selectedImagePlant24Size;
  int numberOfWinglessColoniesLeafSheathPlant24;
  int numberOfWingedColoniesLeafSheathPlant24;
  int numberOfWinglessColoniesNeckPlant24;
  int numberOfWingedColoniesNeckPlant24;
  int numberOfWinglessColoniesBaseOfPseudostemPlant24;
  int numberOfWingedColoniesBaseOfPseudostemPlant24;
  String selectedOptionCMVPlant24;
  String selectedOptionBSVPlant24;
  String selectedOptionBXWPlant24;
  String selectedOptionSigatokaPlant24;
  String selectedOptionFusariumWiltPlant24;
  String sampleCollectedPlant24Controller;

  //Plant25
  int totalSuckerNumberPlant25Controller;
  int surveyedSuckerPlant25Controller;
  String selectedOptionDiseaseStatePlant25;
  String no_symptomsPlant25;
  String bunchingPlant25;
  String dotDashSymptomsOnLeavesPlant25;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked;
  String selectedOptionSeverityScorePlant25;
  String selectedOptionVarietyPlant25;
  String localVarietyOtherPlant25Controller;
  String selectedImagePlant25Path;
  String selectedImagePlant25Size;
  int numberOfWinglessColoniesLeafSheathPlant25;
  int numberOfWingedColoniesLeafSheathPlant25;
  int numberOfWinglessColoniesNeckPlant25;
  int numberOfWingedColoniesNeckPlant25;
  int numberOfWinglessColoniesBaseOfPseudostemPlant25;
  int numberOfWingedColoniesBaseOfPseudostemPlant25;
  String selectedOptionCMVPlant25;
  String selectedOptionBSVPlant25;
  String selectedOptionBXWPlant25;
  String selectedOptionSigatokaPlant25;
  String selectedOptionFusariumWiltPlant25;
  String sampleCollectedPlant25Controller;

  //Plant26
  int totalSuckerNumberPlant26Controller;
  int surveyedSuckerPlant26Controller;
  String selectedOptionDiseaseStatePlant26;
  String no_symptomsPlant26;
  String bunchingPlant26;
  String dotDashSymptomsOnLeavesPlant26;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked;
  String selectedOptionSeverityScorePlant26;
  String selectedOptionVarietyPlant26;
  String localVarietyOtherPlant26Controller;
  String selectedImagePlant26Path;
  String selectedImagePlant26Size;
  int numberOfWinglessColoniesLeafSheathPlant26;
  int numberOfWingedColoniesLeafSheathPlant26;
  int numberOfWinglessColoniesNeckPlant26;
  int numberOfWingedColoniesNeckPlant26;
  int numberOfWinglessColoniesBaseOfPseudostemPlant26;
  int numberOfWingedColoniesBaseOfPseudostemPlant26;
  String selectedOptionCMVPlant26;
  String selectedOptionBSVPlant26;
  String selectedOptionBXWPlant26;
  String selectedOptionSigatokaPlant26;
  String selectedOptionFusariumWiltPlant26;
  String sampleCollectedPlant26Controller;

  //Plant27
  int totalSuckerNumberPlant27Controller;
  int surveyedSuckerPlant27Controller;
  String selectedOptionDiseaseStatePlant27;
  String no_symptomsPlant27;
  String bunchingPlant27;
  String dotDashSymptomsOnLeavesPlant27;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked;
  String selectedOptionSeverityScorePlant27;
  String selectedOptionVarietyPlant27;
  String localVarietyOtherPlant27Controller;
  String selectedImagePlant27Path;
  String selectedImagePlant27Size;
  int numberOfWinglessColoniesLeafSheathPlant27;
  int numberOfWingedColoniesLeafSheathPlant27;
  int numberOfWinglessColoniesNeckPlant27;
  int numberOfWingedColoniesNeckPlant27;
  int numberOfWinglessColoniesBaseOfPseudostemPlant27;
  int numberOfWingedColoniesBaseOfPseudostemPlant27;
  String selectedOptionCMVPlant27;
  String selectedOptionBSVPlant27;
  String selectedOptionBXWPlant27;
  String selectedOptionSigatokaPlant27;
  String selectedOptionFusariumWiltPlant27;
  String sampleCollectedPlant27Controller;

  //Plant28
  int totalSuckerNumberPlant28Controller;
  int surveyedSuckerPlant28Controller;
  String selectedOptionDiseaseStatePlant28;
  String no_symptomsPlant28;
  String bunchingPlant28;
  String dotDashSymptomsOnLeavesPlant28;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked;
  String selectedOptionSeverityScorePlant28;
  String selectedOptionVarietyPlant28;
  String localVarietyOtherPlant28Controller;
  String selectedImagePlant28Path;
  String selectedImagePlant28Size;
  int numberOfWinglessColoniesLeafSheathPlant28;
  int numberOfWingedColoniesLeafSheathPlant28;
  int numberOfWinglessColoniesNeckPlant28;
  int numberOfWingedColoniesNeckPlant28;
  int numberOfWinglessColoniesBaseOfPseudostemPlant28;
  int numberOfWingedColoniesBaseOfPseudostemPlant28;
  String selectedOptionCMVPlant28;
  String selectedOptionBSVPlant28;
  String selectedOptionBXWPlant28;
  String selectedOptionSigatokaPlant28;
  String selectedOptionFusariumWiltPlant28;
  String sampleCollectedPlant28Controller;

  //Plant29
  int totalSuckerNumberPlant29Controller;
  int surveyedSuckerPlant29Controller;
  String selectedOptionDiseaseStatePlant29;
  String no_symptomsPlant29;
  String bunchingPlant29;
  String dotDashSymptomsOnLeavesPlant29;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked;
  String selectedOptionSeverityScorePlant29;
  String selectedOptionVarietyPlant29;
  String localVarietyOtherPlant29Controller;
  String selectedImagePlant29Path;
  String selectedImagePlant29Size;
  int numberOfWinglessColoniesLeafSheathPlant29;
  int numberOfWingedColoniesLeafSheathPlant29;
  int numberOfWinglessColoniesNeckPlant29;
  int numberOfWingedColoniesNeckPlant29;
  int numberOfWinglessColoniesBaseOfPseudostemPlant29;
  int numberOfWingedColoniesBaseOfPseudostemPlant29;
  String selectedOptionCMVPlant29;
  String selectedOptionBSVPlant29;
  String selectedOptionBXWPlant29;
  String selectedOptionSigatokaPlant29;
  String selectedOptionFusariumWiltPlant29;
  String sampleCollectedPlant29Controller;

  //Plant30
  int totalSuckerNumberPlant30Controller;
  int surveyedSuckerPlant30Controller;
  String selectedOptionDiseaseStatePlant30;
  String no_symptomsPlant30;
  String bunchingPlant30;
  String dotDashSymptomsOnLeavesPlant30;
  String dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked;
  String selectedOptionSeverityScorePlant30;
  String selectedOptionVarietyPlant30;
  String localVarietyOtherPlant30Controller;
  String selectedImagePlant30Path;
  String selectedImagePlant30Size;
  int numberOfWinglessColoniesLeafSheathPlant30;
  int numberOfWingedColoniesLeafSheathPlant30;
  int numberOfWinglessColoniesNeckPlant30;
  int numberOfWingedColoniesNeckPlant30;
  int numberOfWinglessColoniesBaseOfPseudostemPlant30;
  int numberOfWingedColoniesBaseOfPseudostemPlant30;
  String selectedOptionCMVPlant30;
  String selectedOptionBSVPlant30;
  String selectedOptionBXWPlant30;
  String selectedOptionSigatokaPlant30;
  String selectedOptionFusariumWiltPlant30;
  String sampleCollectedPlant30Controller;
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

    // Plant21
    required this.totalSuckerNumberPlant21Controller,
    required this.surveyedSuckerPlant21Controller,
    required this.selectedOptionDiseaseStatePlant21,
    required this.no_symptomsPlant21,
    required this.bunchingPlant21,
    required this.dotDashSymptomsOnLeavesPlant21,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked,
    required this.selectedOptionSeverityScorePlant21,
    required this.selectedOptionVarietyPlant21,
    required this.localVarietyOtherPlant21Controller,
    required this.selectedImagePlant21Path,
    required this.selectedImagePlant21Size,
    required this.numberOfWinglessColoniesLeafSheathPlant21,
    required this.numberOfWingedColoniesLeafSheathPlant21,
    required this.numberOfWinglessColoniesNeckPlant21,
    required this.numberOfWingedColoniesNeckPlant21,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant21,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant21,
    required this.selectedOptionCMVPlant21,
    required this.selectedOptionBSVPlant21,
    required this.selectedOptionBXWPlant21,
    required this.selectedOptionSigatokaPlant21,
    required this.selectedOptionFusariumWiltPlant21,
    required this.sampleCollectedPlant21Controller,

    // Plant22
    required this.totalSuckerNumberPlant22Controller,
    required this.surveyedSuckerPlant22Controller,
    required this.selectedOptionDiseaseStatePlant22,
    required this.no_symptomsPlant22,
    required this.bunchingPlant22,
    required this.dotDashSymptomsOnLeavesPlant22,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked,
    required this.selectedOptionSeverityScorePlant22,
    required this.selectedOptionVarietyPlant22,
    required this.localVarietyOtherPlant22Controller,
    required this.selectedImagePlant22Path,
    required this.selectedImagePlant22Size,
    required this.numberOfWinglessColoniesLeafSheathPlant22,
    required this.numberOfWingedColoniesLeafSheathPlant22,
    required this.numberOfWinglessColoniesNeckPlant22,
    required this.numberOfWingedColoniesNeckPlant22,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant22,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant22,
    required this.selectedOptionCMVPlant22,
    required this.selectedOptionBSVPlant22,
    required this.selectedOptionBXWPlant22,
    required this.selectedOptionSigatokaPlant22,
    required this.selectedOptionFusariumWiltPlant22,
    required this.sampleCollectedPlant22Controller,

    // Plant23
    required this.totalSuckerNumberPlant23Controller,
    required this.surveyedSuckerPlant23Controller,
    required this.selectedOptionDiseaseStatePlant23,
    required this.no_symptomsPlant23,
    required this.bunchingPlant23,
    required this.dotDashSymptomsOnLeavesPlant23,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked,
    required this.selectedOptionSeverityScorePlant23,
    required this.selectedOptionVarietyPlant23,
    required this.localVarietyOtherPlant23Controller,
    required this.selectedImagePlant23Path,
    required this.selectedImagePlant23Size,
    required this.numberOfWinglessColoniesLeafSheathPlant23,
    required this.numberOfWingedColoniesLeafSheathPlant23,
    required this.numberOfWinglessColoniesNeckPlant23,
    required this.numberOfWingedColoniesNeckPlant23,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant23,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant23,
    required this.selectedOptionCMVPlant23,
    required this.selectedOptionBSVPlant23,
    required this.selectedOptionBXWPlant23,
    required this.selectedOptionSigatokaPlant23,
    required this.selectedOptionFusariumWiltPlant23,
    required this.sampleCollectedPlant23Controller,

    // Plant24
    required this.totalSuckerNumberPlant24Controller,
    required this.surveyedSuckerPlant24Controller,
    required this.selectedOptionDiseaseStatePlant24,
    required this.no_symptomsPlant24,
    required this.bunchingPlant24,
    required this.dotDashSymptomsOnLeavesPlant24,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked,
    required this.selectedOptionSeverityScorePlant24,
    required this.selectedOptionVarietyPlant24,
    required this.localVarietyOtherPlant24Controller,
    required this.selectedImagePlant24Path,
    required this.selectedImagePlant24Size,
    required this.numberOfWinglessColoniesLeafSheathPlant24,
    required this.numberOfWingedColoniesLeafSheathPlant24,
    required this.numberOfWinglessColoniesNeckPlant24,
    required this.numberOfWingedColoniesNeckPlant24,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant24,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant24,
    required this.selectedOptionCMVPlant24,
    required this.selectedOptionBSVPlant24,
    required this.selectedOptionBXWPlant24,
    required this.selectedOptionSigatokaPlant24,
    required this.selectedOptionFusariumWiltPlant24,
    required this.sampleCollectedPlant24Controller,

    // Plant25
    required this.totalSuckerNumberPlant25Controller,
    required this.surveyedSuckerPlant25Controller,
    required this.selectedOptionDiseaseStatePlant25,
    required this.no_symptomsPlant25,
    required this.bunchingPlant25,
    required this.dotDashSymptomsOnLeavesPlant25,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked,
    required this.selectedOptionSeverityScorePlant25,
    required this.selectedOptionVarietyPlant25,
    required this.localVarietyOtherPlant25Controller,
    required this.selectedImagePlant25Path,
    required this.selectedImagePlant25Size,
    required this.numberOfWinglessColoniesLeafSheathPlant25,
    required this.numberOfWingedColoniesLeafSheathPlant25,
    required this.numberOfWinglessColoniesNeckPlant25,
    required this.numberOfWingedColoniesNeckPlant25,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant25,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant25,
    required this.selectedOptionCMVPlant25,
    required this.selectedOptionBSVPlant25,
    required this.selectedOptionBXWPlant25,
    required this.selectedOptionSigatokaPlant25,
    required this.selectedOptionFusariumWiltPlant25,
    required this.sampleCollectedPlant25Controller,

    // Plant26
    required this.totalSuckerNumberPlant26Controller,
    required this.surveyedSuckerPlant26Controller,
    required this.selectedOptionDiseaseStatePlant26,
    required this.no_symptomsPlant26,
    required this.bunchingPlant26,
    required this.dotDashSymptomsOnLeavesPlant26,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked,
    required this.selectedOptionSeverityScorePlant26,
    required this.selectedOptionVarietyPlant26,
    required this.localVarietyOtherPlant26Controller,
    required this.selectedImagePlant26Path,
    required this.selectedImagePlant26Size,
    required this.numberOfWinglessColoniesLeafSheathPlant26,
    required this.numberOfWingedColoniesLeafSheathPlant26,
    required this.numberOfWinglessColoniesNeckPlant26,
    required this.numberOfWingedColoniesNeckPlant26,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant26,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant26,
    required this.selectedOptionCMVPlant26,
    required this.selectedOptionBSVPlant26,
    required this.selectedOptionBXWPlant26,
    required this.selectedOptionSigatokaPlant26,
    required this.selectedOptionFusariumWiltPlant26,
    required this.sampleCollectedPlant26Controller,

    // Plant27
    required this.totalSuckerNumberPlant27Controller,
    required this.surveyedSuckerPlant27Controller,
    required this.selectedOptionDiseaseStatePlant27,
    required this.no_symptomsPlant27,
    required this.bunchingPlant27,
    required this.dotDashSymptomsOnLeavesPlant27,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked,
    required this.selectedOptionSeverityScorePlant27,
    required this.selectedOptionVarietyPlant27,
    required this.localVarietyOtherPlant27Controller,
    required this.selectedImagePlant27Path,
    required this.selectedImagePlant27Size,
    required this.numberOfWinglessColoniesLeafSheathPlant27,
    required this.numberOfWingedColoniesLeafSheathPlant27,
    required this.numberOfWinglessColoniesNeckPlant27,
    required this.numberOfWingedColoniesNeckPlant27,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant27,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant27,
    required this.selectedOptionCMVPlant27,
    required this.selectedOptionBSVPlant27,
    required this.selectedOptionBXWPlant27,
    required this.selectedOptionSigatokaPlant27,
    required this.selectedOptionFusariumWiltPlant27,
    required this.sampleCollectedPlant27Controller,

    // Plant28
    required this.totalSuckerNumberPlant28Controller,
    required this.surveyedSuckerPlant28Controller,
    required this.selectedOptionDiseaseStatePlant28,
    required this.no_symptomsPlant28,
    required this.bunchingPlant28,
    required this.dotDashSymptomsOnLeavesPlant28,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked,
    required this.selectedOptionSeverityScorePlant28,
    required this.selectedOptionVarietyPlant28,
    required this.localVarietyOtherPlant28Controller,
    required this.selectedImagePlant28Path,
    required this.selectedImagePlant28Size,
    required this.numberOfWinglessColoniesLeafSheathPlant28,
    required this.numberOfWingedColoniesLeafSheathPlant28,
    required this.numberOfWinglessColoniesNeckPlant28,
    required this.numberOfWingedColoniesNeckPlant28,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant28,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant28,
    required this.selectedOptionCMVPlant28,
    required this.selectedOptionBSVPlant28,
    required this.selectedOptionBXWPlant28,
    required this.selectedOptionSigatokaPlant28,
    required this.selectedOptionFusariumWiltPlant28,
    required this.sampleCollectedPlant28Controller,

    // Plant29
    required this.totalSuckerNumberPlant29Controller,
    required this.surveyedSuckerPlant29Controller,
    required this.selectedOptionDiseaseStatePlant29,
    required this.no_symptomsPlant29,
    required this.bunchingPlant29,
    required this.dotDashSymptomsOnLeavesPlant29,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked,
    required this.selectedOptionSeverityScorePlant29,
    required this.selectedOptionVarietyPlant29,
    required this.localVarietyOtherPlant29Controller,
    required this.selectedImagePlant29Path,
    required this.selectedImagePlant29Size,
    required this.numberOfWinglessColoniesLeafSheathPlant29,
    required this.numberOfWingedColoniesLeafSheathPlant29,
    required this.numberOfWinglessColoniesNeckPlant29,
    required this.numberOfWingedColoniesNeckPlant29,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant29,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant29,
    required this.selectedOptionCMVPlant29,
    required this.selectedOptionBSVPlant29,
    required this.selectedOptionBXWPlant29,
    required this.selectedOptionSigatokaPlant29,
    required this.selectedOptionFusariumWiltPlant29,
    required this.sampleCollectedPlant29Controller,

    // Plant30
    required this.totalSuckerNumberPlant30Controller,
    required this.surveyedSuckerPlant30Controller,
    required this.selectedOptionDiseaseStatePlant30,
    required this.no_symptomsPlant30,
    required this.bunchingPlant30,
    required this.dotDashSymptomsOnLeavesPlant30,
    required this.dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked,
    required this.selectedOptionSeverityScorePlant30,
    required this.selectedOptionVarietyPlant30,
    required this.localVarietyOtherPlant30Controller,
    required this.selectedImagePlant30Path,
    required this.selectedImagePlant30Size,
    required this.numberOfWinglessColoniesLeafSheathPlant30,
    required this.numberOfWingedColoniesLeafSheathPlant30,
    required this.numberOfWinglessColoniesNeckPlant30,
    required this.numberOfWingedColoniesNeckPlant30,
    required this.numberOfWinglessColoniesBaseOfPseudostemPlant30,
    required this.numberOfWingedColoniesBaseOfPseudostemPlant30,
    required this.selectedOptionCMVPlant30,
    required this.selectedOptionBSVPlant30,
    required this.selectedOptionBXWPlant30,
    required this.selectedOptionSigatokaPlant30,
    required this.selectedOptionFusariumWiltPlant30,
    required this.sampleCollectedPlant30Controller,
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

      //Plant21
      'totalSuckerNumberPlant21Controller': totalSuckerNumberPlant21Controller,
      'surveyedSuckerPlant21Controller': surveyedSuckerPlant21Controller,
      'selectedOptionDiseaseStatePlant21': selectedOptionDiseaseStatePlant21,
      'no_symptomsPlant21': no_symptomsPlant21,
      'bunchingPlant21': bunchingPlant21,
      'dotDashSymptomsOnLeavesPlant21': dotDashSymptomsOnLeavesPlant21,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked,
      'selectedOptionSeverityScorePlant21': selectedOptionSeverityScorePlant21,
      'selectedOptionVarietyPlant21': selectedOptionVarietyPlant21,
      'localVarietyOtherPlant21Controller': localVarietyOtherPlant21Controller,
      'selectedImagePlant21Path': selectedImagePlant21Path,
      'selectedImagePlant21Size': selectedImagePlant21Size,
      'numberOfWinglessColoniesLeafSheathPlant21':
          numberOfWinglessColoniesLeafSheathPlant21,
      'numberOfWingedColoniesLeafSheathPlant21':
          numberOfWingedColoniesLeafSheathPlant21,
      'numberOfWinglessColoniesNeckPlant21':
          numberOfWinglessColoniesNeckPlant21,
      'numberOfWingedColoniesNeckPlant21': numberOfWingedColoniesNeckPlant21,
      'numberOfWinglessColoniesBaseOfPseudostemPlant21':
          numberOfWinglessColoniesBaseOfPseudostemPlant21,
      'numberOfWingedColoniesBaseOfPseudostemPlant21':
          numberOfWingedColoniesBaseOfPseudostemPlant21,
      'selectedOptionCMVPlant21': selectedOptionCMVPlant21,
      'selectedOptionBSVPlant21': selectedOptionBSVPlant21,
      'selectedOptionBXWPlant21': selectedOptionBXWPlant21,
      'selectedOptionSigatokaPlant21': selectedOptionSigatokaPlant21,
      'selectedOptionFusariumWiltPlant21': selectedOptionFusariumWiltPlant21,
      'sampleCollectedPlant21Controller': sampleCollectedPlant21Controller,

      //Plant22
      'totalSuckerNumberPlant22Controller': totalSuckerNumberPlant22Controller,
      'surveyedSuckerPlant22Controller': surveyedSuckerPlant22Controller,
      'selectedOptionDiseaseStatePlant22': selectedOptionDiseaseStatePlant22,
      'no_symptomsPlant22': no_symptomsPlant22,
      'bunchingPlant22': bunchingPlant22,
      'dotDashSymptomsOnLeavesPlant22': dotDashSymptomsOnLeavesPlant22,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked,
      'selectedOptionSeverityScorePlant22': selectedOptionSeverityScorePlant22,
      'selectedOptionVarietyPlant22': selectedOptionVarietyPlant22,
      'localVarietyOtherPlant22Controller': localVarietyOtherPlant22Controller,
      'selectedImagePlant22Path': selectedImagePlant22Path,
      'selectedImagePlant22Size': selectedImagePlant22Size,
      'numberOfWinglessColoniesLeafSheathPlant22':
          numberOfWinglessColoniesLeafSheathPlant22,
      'numberOfWingedColoniesLeafSheathPlant22':
          numberOfWingedColoniesLeafSheathPlant22,
      'numberOfWinglessColoniesNeckPlant22':
          numberOfWinglessColoniesNeckPlant22,
      'numberOfWingedColoniesNeckPlant22': numberOfWingedColoniesNeckPlant22,
      'numberOfWinglessColoniesBaseOfPseudostemPlant22':
          numberOfWinglessColoniesBaseOfPseudostemPlant22,
      'numberOfWingedColoniesBaseOfPseudostemPlant22':
          numberOfWingedColoniesBaseOfPseudostemPlant22,
      'selectedOptionCMVPlant22': selectedOptionCMVPlant22,
      'selectedOptionBSVPlant22': selectedOptionBSVPlant22,
      'selectedOptionBXWPlant22': selectedOptionBXWPlant22,
      'selectedOptionSigatokaPlant22': selectedOptionSigatokaPlant22,
      'selectedOptionFusariumWiltPlant22': selectedOptionFusariumWiltPlant22,
      'sampleCollectedPlant22Controller': sampleCollectedPlant22Controller,

      //Plant23
      'totalSuckerNumberPlant23Controller': totalSuckerNumberPlant23Controller,
      'surveyedSuckerPlant23Controller': surveyedSuckerPlant23Controller,
      'selectedOptionDiseaseStatePlant23': selectedOptionDiseaseStatePlant23,
      'no_symptomsPlant23': no_symptomsPlant23,
      'bunchingPlant23': bunchingPlant23,
      'dotDashSymptomsOnLeavesPlant23': dotDashSymptomsOnLeavesPlant23,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked,
      'selectedOptionSeverityScorePlant23': selectedOptionSeverityScorePlant23,
      'selectedOptionVarietyPlant23': selectedOptionVarietyPlant23,
      'localVarietyOtherPlant23Controller': localVarietyOtherPlant23Controller,
      'selectedImagePlant23Path': selectedImagePlant23Path,
      'selectedImagePlant23Size': selectedImagePlant23Size,
      'numberOfWinglessColoniesLeafSheathPlant23':
          numberOfWinglessColoniesLeafSheathPlant23,
      'numberOfWingedColoniesLeafSheathPlant23':
          numberOfWingedColoniesLeafSheathPlant23,
      'numberOfWinglessColoniesNeckPlant23':
          numberOfWinglessColoniesNeckPlant23,
      'numberOfWingedColoniesNeckPlant23': numberOfWingedColoniesNeckPlant23,
      'numberOfWinglessColoniesBaseOfPseudostemPlant23':
          numberOfWinglessColoniesBaseOfPseudostemPlant23,
      'numberOfWingedColoniesBaseOfPseudostemPlant23':
          numberOfWingedColoniesBaseOfPseudostemPlant23,
      'selectedOptionCMVPlant23': selectedOptionCMVPlant23,
      'selectedOptionBSVPlant23': selectedOptionBSVPlant23,
      'selectedOptionBXWPlant23': selectedOptionBXWPlant23,
      'selectedOptionSigatokaPlant23': selectedOptionSigatokaPlant23,
      'selectedOptionFusariumWiltPlant23': selectedOptionFusariumWiltPlant23,
      'sampleCollectedPlant23Controller': sampleCollectedPlant23Controller,

      //Plant24
      'totalSuckerNumberPlant24Controller': totalSuckerNumberPlant24Controller,
      'surveyedSuckerPlant24Controller': surveyedSuckerPlant24Controller,
      'selectedOptionDiseaseStatePlant24': selectedOptionDiseaseStatePlant24,
      'no_symptomsPlant24': no_symptomsPlant24,
      'bunchingPlant24': bunchingPlant24,
      'dotDashSymptomsOnLeavesPlant24': dotDashSymptomsOnLeavesPlant24,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked,
      'selectedOptionSeverityScorePlant24': selectedOptionSeverityScorePlant24,
      'selectedOptionVarietyPlant24': selectedOptionVarietyPlant24,
      'localVarietyOtherPlant24Controller': localVarietyOtherPlant24Controller,
      'selectedImagePlant24Path': selectedImagePlant24Path,
      'selectedImagePlant24Size': selectedImagePlant24Size,
      'numberOfWinglessColoniesLeafSheathPlant24':
          numberOfWinglessColoniesLeafSheathPlant24,
      'numberOfWingedColoniesLeafSheathPlant24':
          numberOfWingedColoniesLeafSheathPlant24,
      'numberOfWinglessColoniesNeckPlant24':
          numberOfWinglessColoniesNeckPlant24,
      'numberOfWingedColoniesNeckPlant24': numberOfWingedColoniesNeckPlant24,
      'numberOfWinglessColoniesBaseOfPseudostemPlant24':
          numberOfWinglessColoniesBaseOfPseudostemPlant24,
      'numberOfWingedColoniesBaseOfPseudostemPlant24':
          numberOfWingedColoniesBaseOfPseudostemPlant24,
      'selectedOptionCMVPlant24': selectedOptionCMVPlant24,
      'selectedOptionBSVPlant24': selectedOptionBSVPlant24,
      'selectedOptionBXWPlant24': selectedOptionBXWPlant24,
      'selectedOptionSigatokaPlant24': selectedOptionSigatokaPlant24,
      'selectedOptionFusariumWiltPlant24': selectedOptionFusariumWiltPlant24,
      'sampleCollectedPlant24Controller': sampleCollectedPlant24Controller,

      //Plant25
      'totalSuckerNumberPlant25Controller': totalSuckerNumberPlant25Controller,
      'surveyedSuckerPlant25Controller': surveyedSuckerPlant25Controller,
      'selectedOptionDiseaseStatePlant25': selectedOptionDiseaseStatePlant25,
      'no_symptomsPlant25': no_symptomsPlant25,
      'bunchingPlant25': bunchingPlant25,
      'dotDashSymptomsOnLeavesPlant25': dotDashSymptomsOnLeavesPlant25,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked,
      'selectedOptionSeverityScorePlant25': selectedOptionSeverityScorePlant25,
      'selectedOptionVarietyPlant25': selectedOptionVarietyPlant25,
      'localVarietyOtherPlant25Controller': localVarietyOtherPlant25Controller,
      'selectedImagePlant25Path': selectedImagePlant25Path,
      'selectedImagePlant25Size': selectedImagePlant25Size,
      'numberOfWinglessColoniesLeafSheathPlant25':
          numberOfWinglessColoniesLeafSheathPlant25,
      'numberOfWingedColoniesLeafSheathPlant25':
          numberOfWingedColoniesLeafSheathPlant25,
      'numberOfWinglessColoniesNeckPlant25':
          numberOfWinglessColoniesNeckPlant25,
      'numberOfWingedColoniesNeckPlant25': numberOfWingedColoniesNeckPlant25,
      'numberOfWinglessColoniesBaseOfPseudostemPlant25':
          numberOfWinglessColoniesBaseOfPseudostemPlant25,
      'numberOfWingedColoniesBaseOfPseudostemPlant25':
          numberOfWingedColoniesBaseOfPseudostemPlant25,
      'selectedOptionCMVPlant25': selectedOptionCMVPlant25,
      'selectedOptionBSVPlant25': selectedOptionBSVPlant25,
      'selectedOptionBXWPlant25': selectedOptionBXWPlant25,
      'selectedOptionSigatokaPlant25': selectedOptionSigatokaPlant25,
      'selectedOptionFusariumWiltPlant25': selectedOptionFusariumWiltPlant25,
      'sampleCollectedPlant25Controller': sampleCollectedPlant25Controller,

      //Plant26
      'totalSuckerNumberPlant26Controller': totalSuckerNumberPlant26Controller,
      'surveyedSuckerPlant26Controller': surveyedSuckerPlant26Controller,
      'selectedOptionDiseaseStatePlant26': selectedOptionDiseaseStatePlant26,
      'no_symptomsPlant26': no_symptomsPlant26,
      'bunchingPlant26': bunchingPlant26,
      'dotDashSymptomsOnLeavesPlant26': dotDashSymptomsOnLeavesPlant26,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked,
      'selectedOptionSeverityScorePlant26': selectedOptionSeverityScorePlant26,
      'selectedOptionVarietyPlant26': selectedOptionVarietyPlant26,
      'localVarietyOtherPlant26Controller': localVarietyOtherPlant26Controller,
      'selectedImagePlant26Path': selectedImagePlant26Path,
      'selectedImagePlant26Size': selectedImagePlant26Size,
      'numberOfWinglessColoniesLeafSheathPlant26':
          numberOfWinglessColoniesLeafSheathPlant26,
      'numberOfWingedColoniesLeafSheathPlant26':
          numberOfWingedColoniesLeafSheathPlant26,
      'numberOfWinglessColoniesNeckPlant26':
          numberOfWinglessColoniesNeckPlant26,
      'numberOfWingedColoniesNeckPlant26': numberOfWingedColoniesNeckPlant26,
      'numberOfWinglessColoniesBaseOfPseudostemPlant26':
          numberOfWinglessColoniesBaseOfPseudostemPlant26,
      'numberOfWingedColoniesBaseOfPseudostemPlant26':
          numberOfWingedColoniesBaseOfPseudostemPlant26,
      'selectedOptionCMVPlant26': selectedOptionCMVPlant26,
      'selectedOptionBSVPlant26': selectedOptionBSVPlant26,
      'selectedOptionBXWPlant26': selectedOptionBXWPlant26,
      'selectedOptionSigatokaPlant26': selectedOptionSigatokaPlant26,
      'selectedOptionFusariumWiltPlant26': selectedOptionFusariumWiltPlant26,
      'sampleCollectedPlant26Controller': sampleCollectedPlant26Controller,

      //Plant27
      'totalSuckerNumberPlant27Controller': totalSuckerNumberPlant27Controller,
      'surveyedSuckerPlant27Controller': surveyedSuckerPlant27Controller,
      'selectedOptionDiseaseStatePlant27': selectedOptionDiseaseStatePlant27,
      'no_symptomsPlant27': no_symptomsPlant27,
      'bunchingPlant27': bunchingPlant27,
      'dotDashSymptomsOnLeavesPlant27': dotDashSymptomsOnLeavesPlant27,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked,
      'selectedOptionSeverityScorePlant27': selectedOptionSeverityScorePlant27,
      'selectedOptionVarietyPlant27': selectedOptionVarietyPlant27,
      'localVarietyOtherPlant27Controller': localVarietyOtherPlant27Controller,
      'selectedImagePlant27Path': selectedImagePlant27Path,
      'selectedImagePlant27Size': selectedImagePlant27Size,
      'numberOfWinglessColoniesLeafSheathPlant27':
          numberOfWinglessColoniesLeafSheathPlant27,
      'numberOfWingedColoniesLeafSheathPlant27':
          numberOfWingedColoniesLeafSheathPlant27,
      'numberOfWinglessColoniesNeckPlant27':
          numberOfWinglessColoniesNeckPlant27,
      'numberOfWingedColoniesNeckPlant27': numberOfWingedColoniesNeckPlant27,
      'numberOfWinglessColoniesBaseOfPseudostemPlant27':
          numberOfWinglessColoniesBaseOfPseudostemPlant27,
      'numberOfWingedColoniesBaseOfPseudostemPlant27':
          numberOfWingedColoniesBaseOfPseudostemPlant27,
      'selectedOptionCMVPlant27': selectedOptionCMVPlant27,
      'selectedOptionBSVPlant27': selectedOptionBSVPlant27,
      'selectedOptionBXWPlant27': selectedOptionBXWPlant27,
      'selectedOptionSigatokaPlant27': selectedOptionSigatokaPlant27,
      'selectedOptionFusariumWiltPlant27': selectedOptionFusariumWiltPlant27,
      'sampleCollectedPlant27Controller': sampleCollectedPlant27Controller,

      //Plant28
      'totalSuckerNumberPlant28Controller': totalSuckerNumberPlant28Controller,
      'surveyedSuckerPlant28Controller': surveyedSuckerPlant28Controller,
      'selectedOptionDiseaseStatePlant28': selectedOptionDiseaseStatePlant28,
      'no_symptomsPlant28': no_symptomsPlant28,
      'bunchingPlant28': bunchingPlant28,
      'dotDashSymptomsOnLeavesPlant28': dotDashSymptomsOnLeavesPlant28,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked,
      'selectedOptionSeverityScorePlant28': selectedOptionSeverityScorePlant28,
      'selectedOptionVarietyPlant28': selectedOptionVarietyPlant28,
      'localVarietyOtherPlant28Controller': localVarietyOtherPlant28Controller,
      'selectedImagePlant28Path': selectedImagePlant28Path,
      'selectedImagePlant28Size': selectedImagePlant28Size,
      'numberOfWinglessColoniesLeafSheathPlant28':
          numberOfWinglessColoniesLeafSheathPlant28,
      'numberOfWingedColoniesLeafSheathPlant28':
          numberOfWingedColoniesLeafSheathPlant28,
      'numberOfWinglessColoniesNeckPlant28':
          numberOfWinglessColoniesNeckPlant28,
      'numberOfWingedColoniesNeckPlant28': numberOfWingedColoniesNeckPlant28,
      'numberOfWinglessColoniesBaseOfPseudostemPlant28':
          numberOfWinglessColoniesBaseOfPseudostemPlant28,
      'numberOfWingedColoniesBaseOfPseudostemPlant28':
          numberOfWingedColoniesBaseOfPseudostemPlant28,
      'selectedOptionCMVPlant28': selectedOptionCMVPlant28,
      'selectedOptionBSVPlant28': selectedOptionBSVPlant28,
      'selectedOptionBXWPlant28': selectedOptionBXWPlant28,
      'selectedOptionSigatokaPlant28': selectedOptionSigatokaPlant28,
      'selectedOptionFusariumWiltPlant28': selectedOptionFusariumWiltPlant28,
      'sampleCollectedPlant28Controller': sampleCollectedPlant28Controller,

      //Plant29
      'totalSuckerNumberPlant29Controller': totalSuckerNumberPlant29Controller,
      'surveyedSuckerPlant29Controller': surveyedSuckerPlant29Controller,
      'selectedOptionDiseaseStatePlant29': selectedOptionDiseaseStatePlant29,
      'no_symptomsPlant29': no_symptomsPlant29,
      'bunchingPlant29': bunchingPlant29,
      'dotDashSymptomsOnLeavesPlant29': dotDashSymptomsOnLeavesPlant29,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked,
      'selectedOptionSeverityScorePlant29': selectedOptionSeverityScorePlant29,
      'selectedOptionVarietyPlant29': selectedOptionVarietyPlant29,
      'localVarietyOtherPlant29Controller': localVarietyOtherPlant29Controller,
      'selectedImagePlant29Path': selectedImagePlant29Path,
      'selectedImagePlant29Size': selectedImagePlant29Size,
      'numberOfWinglessColoniesLeafSheathPlant29':
          numberOfWinglessColoniesLeafSheathPlant29,
      'numberOfWingedColoniesLeafSheathPlant29':
          numberOfWingedColoniesLeafSheathPlant29,
      'numberOfWinglessColoniesNeckPlant29':
          numberOfWinglessColoniesNeckPlant29,
      'numberOfWingedColoniesNeckPlant29': numberOfWingedColoniesNeckPlant29,
      'numberOfWinglessColoniesBaseOfPseudostemPlant29':
          numberOfWinglessColoniesBaseOfPseudostemPlant29,
      'numberOfWingedColoniesBaseOfPseudostemPlant29':
          numberOfWingedColoniesBaseOfPseudostemPlant29,
      'selectedOptionCMVPlant29': selectedOptionCMVPlant29,
      'selectedOptionBSVPlant29': selectedOptionBSVPlant29,
      'selectedOptionBXWPlant29': selectedOptionBXWPlant29,
      'selectedOptionSigatokaPlant29': selectedOptionSigatokaPlant29,
      'selectedOptionFusariumWiltPlant29': selectedOptionFusariumWiltPlant29,
      'sampleCollectedPlant29Controller': sampleCollectedPlant29Controller,

      //Plant30
      'totalSuckerNumberPlant30Controller': totalSuckerNumberPlant30Controller,
      'surveyedSuckerPlant30Controller': surveyedSuckerPlant30Controller,
      'selectedOptionDiseaseStatePlant30': selectedOptionDiseaseStatePlant30,
      'no_symptomsPlant30': no_symptomsPlant30,
      'bunchingPlant30': bunchingPlant30,
      'dotDashSymptomsOnLeavesPlant30': dotDashSymptomsOnLeavesPlant30,
      'dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked':
          dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked,
      'selectedOptionSeverityScorePlant30': selectedOptionSeverityScorePlant30,
      'selectedOptionVarietyPlant30': selectedOptionVarietyPlant30,
      'localVarietyOtherPlant30Controller': localVarietyOtherPlant30Controller,
      'selectedImagePlant30Path': selectedImagePlant30Path,
      'selectedImagePlant30Size': selectedImagePlant30Size,
      'numberOfWinglessColoniesLeafSheathPlant30':
          numberOfWinglessColoniesLeafSheathPlant30,
      'numberOfWingedColoniesLeafSheathPlant30':
          numberOfWingedColoniesLeafSheathPlant30,
      'numberOfWinglessColoniesNeckPlant30':
          numberOfWinglessColoniesNeckPlant30,
      'numberOfWingedColoniesNeckPlant30': numberOfWingedColoniesNeckPlant30,
      'numberOfWinglessColoniesBaseOfPseudostemPlant30':
          numberOfWinglessColoniesBaseOfPseudostemPlant30,
      'numberOfWingedColoniesBaseOfPseudostemPlant30':
          numberOfWingedColoniesBaseOfPseudostemPlant30,
      'selectedOptionCMVPlant30': selectedOptionCMVPlant30,
      'selectedOptionBSVPlant30': selectedOptionBSVPlant30,
      'selectedOptionBXWPlant30': selectedOptionBXWPlant30,
      'selectedOptionSigatokaPlant30': selectedOptionSigatokaPlant30,
      'selectedOptionFusariumWiltPlant30': selectedOptionFusariumWiltPlant30,
      'sampleCollectedPlant30Controller': sampleCollectedPlant30Controller,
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

      //Plant21
      totalSuckerNumberPlant21Controller:
          map['totalSuckerNumberPlant21Controller'],
      surveyedSuckerPlant21Controller: map['surveyedSuckerPlant21Controller'],
      selectedOptionDiseaseStatePlant21:
          map['selectedOptionDiseaseStatePlant21'],
      no_symptomsPlant21: map['no_symptomsPlant21'],
      bunchingPlant21: map['bunchingPlant21'],
      dotDashSymptomsOnLeavesPlant21: map['dotDashSymptomsOnLeavesPlant21'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant21Checked'],
      selectedOptionSeverityScorePlant21:
          map['selectedOptionSeverityScorePlant21'],
      selectedOptionVarietyPlant21: map['selectedOptionVarietyPlant21'],
      localVarietyOtherPlant21Controller:
          map['localVarietyOtherPlant21Controller'],
      selectedImagePlant21Path: map['selectedImagePlant21Path'],
      selectedImagePlant21Size: map['selectedImagePlant21Size'],
      numberOfWinglessColoniesLeafSheathPlant21:
          map['numberOfWinglessColoniesLeafSheathPlant21'],
      numberOfWingedColoniesLeafSheathPlant21:
          map['numberOfWingedColoniesLeafSheathPlant21'],
      numberOfWinglessColoniesNeckPlant21:
          map['numberOfWinglessColoniesNeckPlant21'],
      numberOfWingedColoniesNeckPlant21:
          map['numberOfWingedColoniesNeckPlant21'],
      numberOfWinglessColoniesBaseOfPseudostemPlant21:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant21'],
      numberOfWingedColoniesBaseOfPseudostemPlant21:
          map['numberOfWingedColoniesBaseOfPseudostemPlant21'],
      selectedOptionCMVPlant21: map['selectedOptionCMVPlant21'],
      selectedOptionBSVPlant21: map['selectedOptionBSVPlant21'],
      selectedOptionBXWPlant21: map['selectedOptionBXWPlant21'],
      selectedOptionSigatokaPlant21: map['selectedOptionSigatokaPlant21'],
      selectedOptionFusariumWiltPlant21:
          map['selectedOptionFusariumWiltPlant21'],
      sampleCollectedPlant21Controller: map['sampleCollectedPlant21Controller'],

      //Plant22
      totalSuckerNumberPlant22Controller:
          map['totalSuckerNumberPlant22Controller'],
      surveyedSuckerPlant22Controller: map['surveyedSuckerPlant22Controller'],
      selectedOptionDiseaseStatePlant22:
          map['selectedOptionDiseaseStatePlant22'],
      no_symptomsPlant22: map['no_symptomsPlant22'],
      bunchingPlant22: map['bunchingPlant22'],
      dotDashSymptomsOnLeavesPlant22: map['dotDashSymptomsOnLeavesPlant22'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked'],
      selectedOptionSeverityScorePlant22:
          map['selectedOptionSeverityScorePlant22'],
      selectedOptionVarietyPlant22: map['selectedOptionVarietyPlant22'],
      localVarietyOtherPlant22Controller:
          map['localVarietyOtherPlant22Controller'],
      selectedImagePlant22Path: map['selectedImagePlant22Path'],
      selectedImagePlant22Size: map['selectedImagePlant22Size'],
      numberOfWinglessColoniesLeafSheathPlant22:
          map['numberOfWinglessColoniesLeafSheathPlant22'],
      numberOfWingedColoniesLeafSheathPlant22:
          map['numberOfWingedColoniesLeafSheathPlant22'],
      numberOfWinglessColoniesNeckPlant22:
          map['numberOfWinglessColoniesNeckPlant22'],
      numberOfWingedColoniesNeckPlant22:
          map['numberOfWingedColoniesNeckPlant22'],
      numberOfWinglessColoniesBaseOfPseudostemPlant22:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant22'],
      numberOfWingedColoniesBaseOfPseudostemPlant22:
          map['numberOfWingedColoniesBaseOfPseudostemPlant22'],
      selectedOptionCMVPlant22: map['selectedOptionCMVPlant22'],
      selectedOptionBSVPlant22: map['selectedOptionBSVPlant22'],
      selectedOptionBXWPlant22: map['selectedOptionBXWPlant22'],
      selectedOptionSigatokaPlant22: map['selectedOptionSigatokaPlant22'],
      selectedOptionFusariumWiltPlant22:
          map['selectedOptionFusariumWiltPlant22'],
      sampleCollectedPlant22Controller: map['sampleCollectedPlant22Controller'],

      //Plant23
      totalSuckerNumberPlant23Controller:
          map['totalSuckerNumberPlant23Controller'],
      surveyedSuckerPlant23Controller: map['surveyedSuckerPlant23Controller'],
      selectedOptionDiseaseStatePlant23:
          map['selectedOptionDiseaseStatePlant23'],
      no_symptomsPlant23: map['no_symptomsPlant23'],
      bunchingPlant23: map['bunchingPlant23'],
      dotDashSymptomsOnLeavesPlant23: map['dotDashSymptomsOnLeavesPlant23'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant23Checked'],
      selectedOptionSeverityScorePlant23:
          map['selectedOptionSeverityScorePlant23'],
      selectedOptionVarietyPlant23: map['selectedOptionVarietyPlant23'],
      localVarietyOtherPlant23Controller:
          map['localVarietyOtherPlant23Controller'],
      selectedImagePlant23Path: map['selectedImagePlant23Path'],
      selectedImagePlant23Size: map['selectedImagePlant23Size'],
      numberOfWinglessColoniesLeafSheathPlant23:
          map['numberOfWinglessColoniesLeafSheathPlant23'],
      numberOfWingedColoniesLeafSheathPlant23:
          map['numberOfWingedColoniesLeafSheathPlant23'],
      numberOfWinglessColoniesNeckPlant23:
          map['numberOfWinglessColoniesNeckPlant23'],
      numberOfWingedColoniesNeckPlant23:
          map['numberOfWingedColoniesNeckPlant23'],
      numberOfWinglessColoniesBaseOfPseudostemPlant23:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant23'],
      numberOfWingedColoniesBaseOfPseudostemPlant23:
          map['numberOfWingedColoniesBaseOfPseudostemPlant23'],
      selectedOptionCMVPlant23: map['selectedOptionCMVPlant23'],
      selectedOptionBSVPlant23: map['selectedOptionBSVPlant23'],
      selectedOptionBXWPlant23: map['selectedOptionBXWPlant23'],
      selectedOptionSigatokaPlant23: map['selectedOptionSigatokaPlant23'],
      selectedOptionFusariumWiltPlant23:
          map['selectedOptionFusariumWiltPlant23'],
      sampleCollectedPlant23Controller: map['sampleCollectedPlant23Controller'],

      //Plant24
      totalSuckerNumberPlant24Controller:
          map['totalSuckerNumberPlant24Controller'],
      surveyedSuckerPlant24Controller: map['surveyedSuckerPlant24Controller'],
      selectedOptionDiseaseStatePlant24:
          map['selectedOptionDiseaseStatePlant24'],
      no_symptomsPlant24: map['no_symptomsPlant24'],
      bunchingPlant24: map['bunchingPlant24'],
      dotDashSymptomsOnLeavesPlant24: map['dotDashSymptomsOnLeavesPlant24'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant24Checked'],
      selectedOptionSeverityScorePlant24:
          map['selectedOptionSeverityScorePlant24'],
      selectedOptionVarietyPlant24: map['selectedOptionVarietyPlant24'],
      localVarietyOtherPlant24Controller:
          map['localVarietyOtherPlant24Controller'],
      selectedImagePlant24Path: map['selectedImagePlant24Path'],
      selectedImagePlant24Size: map['selectedImagePlant24Size'],
      numberOfWinglessColoniesLeafSheathPlant24:
          map['numberOfWinglessColoniesLeafSheathPlant24'],
      numberOfWingedColoniesLeafSheathPlant24:
          map['numberOfWingedColoniesLeafSheathPlant24'],
      numberOfWinglessColoniesNeckPlant24:
          map['numberOfWinglessColoniesNeckPlant24'],
      numberOfWingedColoniesNeckPlant24:
          map['numberOfWingedColoniesNeckPlant24'],
      numberOfWinglessColoniesBaseOfPseudostemPlant24:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant24'],
      numberOfWingedColoniesBaseOfPseudostemPlant24:
          map['numberOfWingedColoniesBaseOfPseudostemPlant24'],
      selectedOptionCMVPlant24: map['selectedOptionCMVPlant24'],
      selectedOptionBSVPlant24: map['selectedOptionBSVPlant24'],
      selectedOptionBXWPlant24: map['selectedOptionBXWPlant24'],
      selectedOptionSigatokaPlant24: map['selectedOptionSigatokaPlant24'],
      selectedOptionFusariumWiltPlant24:
          map['selectedOptionFusariumWiltPlant24'],
      sampleCollectedPlant24Controller: map['sampleCollectedPlant24Controller'],

      //Plant25
      totalSuckerNumberPlant25Controller:
          map['totalSuckerNumberPlant25Controller'],
      surveyedSuckerPlant25Controller: map['surveyedSuckerPlant25Controller'],
      selectedOptionDiseaseStatePlant25:
          map['selectedOptionDiseaseStatePlant25'],
      no_symptomsPlant25: map['no_symptomsPlant25'],
      bunchingPlant25: map['bunchingPlant25'],
      dotDashSymptomsOnLeavesPlant25: map['dotDashSymptomsOnLeavesPlant25'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant25Checked'],
      selectedOptionSeverityScorePlant25:
          map['selectedOptionSeverityScorePlant25'],
      selectedOptionVarietyPlant25: map['selectedOptionVarietyPlant25'],
      localVarietyOtherPlant25Controller:
          map['localVarietyOtherPlant25Controller'],
      selectedImagePlant25Path: map['selectedImagePlant25Path'],
      selectedImagePlant25Size: map['selectedImagePlant25Size'],
      numberOfWinglessColoniesLeafSheathPlant25:
          map['numberOfWinglessColoniesLeafSheathPlant25'],
      numberOfWingedColoniesLeafSheathPlant25:
          map['numberOfWingedColoniesLeafSheathPlant25'],
      numberOfWinglessColoniesNeckPlant25:
          map['numberOfWinglessColoniesNeckPlant25'],
      numberOfWingedColoniesNeckPlant25:
          map['numberOfWingedColoniesNeckPlant25'],
      numberOfWinglessColoniesBaseOfPseudostemPlant25:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant25'],
      numberOfWingedColoniesBaseOfPseudostemPlant25:
          map['numberOfWingedColoniesBaseOfPseudostemPlant25'],
      selectedOptionCMVPlant25: map['selectedOptionCMVPlant25'],
      selectedOptionBSVPlant25: map['selectedOptionBSVPlant25'],
      selectedOptionBXWPlant25: map['selectedOptionBXWPlant25'],
      selectedOptionSigatokaPlant25: map['selectedOptionSigatokaPlant25'],
      selectedOptionFusariumWiltPlant25:
          map['selectedOptionFusariumWiltPlant25'],
      sampleCollectedPlant25Controller: map['sampleCollectedPlant25Controller'],

      //Plant26
      totalSuckerNumberPlant26Controller:
          map['totalSuckerNumberPlant26Controller'],
      surveyedSuckerPlant26Controller: map['surveyedSuckerPlant26Controller'],
      selectedOptionDiseaseStatePlant26:
          map['selectedOptionDiseaseStatePlant26'],
      no_symptomsPlant26: map['no_symptomsPlant26'],
      bunchingPlant26: map['bunchingPlant26'],
      dotDashSymptomsOnLeavesPlant26: map['dotDashSymptomsOnLeavesPlant26'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant26Checked'],
      selectedOptionSeverityScorePlant26:
          map['selectedOptionSeverityScorePlant26'],
      selectedOptionVarietyPlant26: map['selectedOptionVarietyPlant26'],
      localVarietyOtherPlant26Controller:
          map['localVarietyOtherPlant26Controller'],
      selectedImagePlant26Path: map['selectedImagePlant26Path'],
      selectedImagePlant26Size: map['selectedImagePlant26Size'],
      numberOfWinglessColoniesLeafSheathPlant26:
          map['numberOfWinglessColoniesLeafSheathPlant26'],
      numberOfWingedColoniesLeafSheathPlant26:
          map['numberOfWingedColoniesLeafSheathPlant26'],
      numberOfWinglessColoniesNeckPlant26:
          map['numberOfWinglessColoniesNeckPlant26'],
      numberOfWingedColoniesNeckPlant26:
          map['numberOfWingedColoniesNeckPlant26'],
      numberOfWinglessColoniesBaseOfPseudostemPlant26:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant26'],
      numberOfWingedColoniesBaseOfPseudostemPlant26:
          map['numberOfWingedColoniesBaseOfPseudostemPlant26'],
      selectedOptionCMVPlant26: map['selectedOptionCMVPlant26'],
      selectedOptionBSVPlant26: map['selectedOptionBSVPlant26'],
      selectedOptionBXWPlant26: map['selectedOptionBXWPlant26'],
      selectedOptionSigatokaPlant26: map['selectedOptionSigatokaPlant26'],
      selectedOptionFusariumWiltPlant26:
          map['selectedOptionFusariumWiltPlant26'],
      sampleCollectedPlant26Controller: map['sampleCollectedPlant26Controller'],

      //Plant27
      totalSuckerNumberPlant27Controller:
          map['totalSuckerNumberPlant27Controller'],
      surveyedSuckerPlant27Controller: map['surveyedSuckerPlant27Controller'],
      selectedOptionDiseaseStatePlant27:
          map['selectedOptionDiseaseStatePlant27'],
      no_symptomsPlant27: map['no_symptomsPlant27'],
      bunchingPlant27: map['bunchingPlant27'],
      dotDashSymptomsOnLeavesPlant27: map['dotDashSymptomsOnLeavesPlant27'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant27Checked'],
      selectedOptionSeverityScorePlant27:
          map['selectedOptionSeverityScorePlant27'],
      selectedOptionVarietyPlant27: map['selectedOptionVarietyPlant27'],
      localVarietyOtherPlant27Controller:
          map['localVarietyOtherPlant27Controller'],
      selectedImagePlant27Path: map['selectedImagePlant27Path'],
      selectedImagePlant27Size: map['selectedImagePlant27Size'],
      numberOfWinglessColoniesLeafSheathPlant27:
          map['numberOfWinglessColoniesLeafSheathPlant27'],
      numberOfWingedColoniesLeafSheathPlant27:
          map['numberOfWingedColoniesLeafSheathPlant27'],
      numberOfWinglessColoniesNeckPlant27:
          map['numberOfWinglessColoniesNeckPlant27'],
      numberOfWingedColoniesNeckPlant27:
          map['numberOfWingedColoniesNeckPlant27'],
      numberOfWinglessColoniesBaseOfPseudostemPlant27:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant27'],
      numberOfWingedColoniesBaseOfPseudostemPlant27:
          map['numberOfWingedColoniesBaseOfPseudostemPlant27'],
      selectedOptionCMVPlant27: map['selectedOptionCMVPlant27'],
      selectedOptionBSVPlant27: map['selectedOptionBSVPlant27'],
      selectedOptionBXWPlant27: map['selectedOptionBXWPlant27'],
      selectedOptionSigatokaPlant27: map['selectedOptionSigatokaPlant27'],
      selectedOptionFusariumWiltPlant27:
          map['selectedOptionFusariumWiltPlant27'],
      sampleCollectedPlant27Controller: map['sampleCollectedPlant27Controller'],

      //Plant28
      totalSuckerNumberPlant28Controller:
          map['totalSuckerNumberPlant28Controller'],
      surveyedSuckerPlant28Controller: map['surveyedSuckerPlant28Controller'],
      selectedOptionDiseaseStatePlant28:
          map['selectedOptionDiseaseStatePlant28'],
      no_symptomsPlant28: map['no_symptomsPlant28'],
      bunchingPlant28: map['bunchingPlant28'],
      dotDashSymptomsOnLeavesPlant28: map['dotDashSymptomsOnLeavesPlant28'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant28Checked'],
      selectedOptionSeverityScorePlant28:
          map['selectedOptionSeverityScorePlant28'],
      selectedOptionVarietyPlant28: map['selectedOptionVarietyPlant28'],
      localVarietyOtherPlant28Controller:
          map['localVarietyOtherPlant28Controller'],
      selectedImagePlant28Path: map['selectedImagePlant28Path'],
      selectedImagePlant28Size: map['selectedImagePlant28Size'],
      numberOfWinglessColoniesLeafSheathPlant28:
          map['numberOfWinglessColoniesLeafSheathPlant28'],
      numberOfWingedColoniesLeafSheathPlant28:
          map['numberOfWingedColoniesLeafSheathPlant28'],
      numberOfWinglessColoniesNeckPlant28:
          map['numberOfWinglessColoniesNeckPlant28'],
      numberOfWingedColoniesNeckPlant28:
          map['numberOfWingedColoniesNeckPlant28'],
      numberOfWinglessColoniesBaseOfPseudostemPlant28:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant28'],
      numberOfWingedColoniesBaseOfPseudostemPlant28:
          map['numberOfWingedColoniesBaseOfPseudostemPlant28'],
      selectedOptionCMVPlant28: map['selectedOptionCMVPlant28'],
      selectedOptionBSVPlant28: map['selectedOptionBSVPlant28'],
      selectedOptionBXWPlant28: map['selectedOptionBXWPlant28'],
      selectedOptionSigatokaPlant28: map['selectedOptionSigatokaPlant28'],
      selectedOptionFusariumWiltPlant28:
          map['selectedOptionFusariumWiltPlant28'],
      sampleCollectedPlant28Controller: map['sampleCollectedPlant28Controller'],

      //Plant29
      totalSuckerNumberPlant29Controller:
          map['totalSuckerNumberPlant29Controller'],
      surveyedSuckerPlant29Controller: map['surveyedSuckerPlant29Controller'],
      selectedOptionDiseaseStatePlant29:
          map['selectedOptionDiseaseStatePlant29'],
      no_symptomsPlant29: map['no_symptomsPlant29'],
      bunchingPlant29: map['bunchingPlant29'],
      dotDashSymptomsOnLeavesPlant29: map['dotDashSymptomsOnLeavesPlant29'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant29Checked'],
      selectedOptionSeverityScorePlant29:
          map['selectedOptionSeverityScorePlant29'],
      selectedOptionVarietyPlant29: map['selectedOptionVarietyPlant29'],
      localVarietyOtherPlant29Controller:
          map['localVarietyOtherPlant29Controller'],
      selectedImagePlant29Path: map['selectedImagePlant29Path'],
      selectedImagePlant29Size: map['selectedImagePlant29Size'],
      numberOfWinglessColoniesLeafSheathPlant29:
          map['numberOfWinglessColoniesLeafSheathPlant29'],
      numberOfWingedColoniesLeafSheathPlant29:
          map['numberOfWingedColoniesLeafSheathPlant29'],
      numberOfWinglessColoniesNeckPlant29:
          map['numberOfWinglessColoniesNeckPlant29'],
      numberOfWingedColoniesNeckPlant29:
          map['numberOfWingedColoniesNeckPlant29'],
      numberOfWinglessColoniesBaseOfPseudostemPlant29:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant29'],
      numberOfWingedColoniesBaseOfPseudostemPlant29:
          map['numberOfWingedColoniesBaseOfPseudostemPlant29'],
      selectedOptionCMVPlant29: map['selectedOptionCMVPlant29'],
      selectedOptionBSVPlant29: map['selectedOptionBSVPlant29'],
      selectedOptionBXWPlant29: map['selectedOptionBXWPlant29'],
      selectedOptionSigatokaPlant29: map['selectedOptionSigatokaPlant29'],
      selectedOptionFusariumWiltPlant29:
          map['selectedOptionFusariumWiltPlant29'],
      sampleCollectedPlant29Controller: map['sampleCollectedPlant29Controller'],

      //Plant30
      totalSuckerNumberPlant30Controller:
          map['totalSuckerNumberPlant30Controller'],
      surveyedSuckerPlant30Controller: map['surveyedSuckerPlant30Controller'],
      selectedOptionDiseaseStatePlant30:
          map['selectedOptionDiseaseStatePlant30'],
      no_symptomsPlant30: map['no_symptomsPlant30'],
      bunchingPlant30: map['bunchingPlant30'],
      dotDashSymptomsOnLeavesPlant30: map['dotDashSymptomsOnLeavesPlant30'],
      dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked:
          map['dotDashSymptomsOnPetiolesOrPseudostemPlant30Checked'],
      selectedOptionSeverityScorePlant30:
          map['selectedOptionSeverityScorePlant30'],
      selectedOptionVarietyPlant30: map['selectedOptionVarietyPlant30'],
      localVarietyOtherPlant30Controller:
          map['localVarietyOtherPlant30Controller'],
      selectedImagePlant30Path: map['selectedImagePlant30Path'],
      selectedImagePlant30Size: map['selectedImagePlant30Size'],
      numberOfWinglessColoniesLeafSheathPlant30:
          map['numberOfWinglessColoniesLeafSheathPlant30'],
      numberOfWingedColoniesLeafSheathPlant30:
          map['numberOfWingedColoniesLeafSheathPlant30'],
      numberOfWinglessColoniesNeckPlant30:
          map['numberOfWinglessColoniesNeckPlant30'],
      numberOfWingedColoniesNeckPlant30:
          map['numberOfWingedColoniesNeckPlant30'],
      numberOfWinglessColoniesBaseOfPseudostemPlant30:
          map['numberOfWinglessColoniesBaseOfPseudostemPlant30'],
      numberOfWingedColoniesBaseOfPseudostemPlant30:
          map['numberOfWingedColoniesBaseOfPseudostemPlant30'],
      selectedOptionCMVPlant30: map['selectedOptionCMVPlant30'],
      selectedOptionBSVPlant30: map['selectedOptionBSVPlant30'],
      selectedOptionBXWPlant30: map['selectedOptionBXWPlant30'],
      selectedOptionSigatokaPlant30: map['selectedOptionSigatokaPlant30'],
      selectedOptionFusariumWiltPlant30:
          map['selectedOptionFusariumWiltPlant30'],
      sampleCollectedPlant30Controller: map['sampleCollectedPlant30Controller'],
    );
  }
}

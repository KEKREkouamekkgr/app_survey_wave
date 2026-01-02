class SurveyModel {
  //InfoGeneral
  int? id;
  bool isSynced; //Sync
// Clé Etrangère
  int? user_id;
  int crop_id;
  int disease_id;
  String tmController;
  String? lfssController;
  String? lfsfController;
  String? fnController;
  String? formattedDatePage1;
  String? formattedTime;
  String? scController;
  String? spaGPSAutoController;
  String? latGPSAutoController;
  String? longGPSAutoController;
  String? altGPSAutoController;
  String? accGPSAutoController;
  String? selectedOptionNorthSouth;
  String? dlaController;
  String? selectedOptionEastWest;
  String? dloController;
  String selectedInstitution;
  String? selectedCountry;
  String? selectedRegion;
  String? selectedDistrict;
  String? locationVillageController;
  String? falGPSController;
  String? dtslfsController;
  String? ncfpslfsController;
  String? cropAgeController;
  String? dCulController;
  String? sdCulController;
  String? thdCulController;
  String? novController;
  String? afsController;
  String? selectedFieldAreaUnit;
  String? selectedFieldPlantingType;
  String? ninterfieldController;
  String? imageFarmPath;

  //Plant1
  String? plant1Name;
  String? selectedPlant1Cultivar;
  String? whiteflyCountChoicePlant1;
  String? tnawl1Plant1Controller;
  String? tnawl2Plant1Controller;
  String? tnawl3Plant1Controller;
  String? tnawl4Plant1Controller;
  String? tnawl5Plant1Controller;
  int? selectedCmdSymptomSeverityPlant1;
  String? selectedCmdInfectionSourcePlant1;
  String? selectedCmdLeafSymptomLocationPlant1;
  String? cmdSystemicityNISControllerPlant1;
  String? cmdSystemicityTNSControllerPlant1;
  String? mosaicCMDSymptomsPlant1Checked;
  String? leafDiscortionCMDSymptomsPlant1Checked;
  String? veinClearingCMDSymptomsPlant1Checked;
  String? chloroticBlotchCMDSymptomsPlant1Checked;
  String? filiformsCMDSymptomsPlant1Checked;
  String? diebackCMDSymptomsPlant1Checked;
  String? cmdAdditionalNotesPlant1Controller;
  int? selectedCBSDLeafSymptomSeverityPlant1;
  String? selectCBSDLeafSymptomLocationPlant1;
  int? selectedCBSDStemSymptomSeverityPlant1;
  int? selectedCBSDRootSymptomSeverityPlant1;
  String? cbsdAdditionalNotesPlant1Controller;
  String? sbnPlant1Controller;
  String? msiPlant1Controller;
  String? imagePath1; // le chemin de l'image

  //Plant2
  String? plant2Name;
  String? selectedPlant2Cultivar;
  String? whiteflyCountChoicePlant2;
  String? tnawl1Plant2Controller;
  String? tnawl2Plant2Controller;
  String? tnawl3Plant2Controller;
  String? tnawl4Plant2Controller;
  String? tnawl5Plant2Controller;
  int? selectedCmdSymptomSeverityPlant2;
  String? selectedCmdInfectionSourcePlant2;
  String? selectedCmdLeafSymptomLocationPlant2;
  String? cmdSystemicityNISControllerPlant2;
  String? cmdSystemicityTNSControllerPlant2;
  String? mosaicCMDSymptomsPlant2Checked;
  String? leafDiscortionCMDSymptomsPlant2Checked;
  String? veinClearingCMDSymptomsPlant2Checked;
  String? chloroticBlotchCMDSymptomsPlant2Checked;
  String? filiformsCMDSymptomsPlant2Checked;
  String? diebackCMDSymptomsPlant2Checked;
  String? cmdAdditionalNotesPlant2Controller;
  int? selectedCBSDLeafSymptomSeverityPlant2;
  String? selectCBSDLeafSymptomLocationPlant2;
  int? selectedCBSDStemSymptomSeverityPlant2;
  int? selectedCBSDRootSymptomSeverityPlant2;
  String? cbsdAdditionalNotesPlant2Controller;
  String? sbnPlant2Controller;
  String? msiPlant2Controller;
  String? imagePath2; // le chemin de l'image

  //Plant3
  String? plant3Name;
  String? selectedPlant3Cultivar;
  String? whiteflyCountChoicePlant3;
  String? tnawl1Plant3Controller;
  String? tnawl2Plant3Controller;
  String? tnawl3Plant3Controller;
  String? tnawl4Plant3Controller;
  String? tnawl5Plant3Controller;
  int? selectedCmdSymptomSeverityPlant3;
  String? selectedCmdInfectionSourcePlant3;
  String? selectedCmdLeafSymptomLocationPlant3;
  String? cmdSystemicityNISControllerPlant3;
  String? cmdSystemicityTNSControllerPlant3;
  String? mosaicCMDSymptomsPlant3Checked;
  String? leafDiscortionCMDSymptomsPlant3Checked;
  String? veinClearingCMDSymptomsPlant3Checked;
  String? chloroticBlotchCMDSymptomsPlant3Checked;
  String? filiformsCMDSymptomsPlant3Checked;
  String? diebackCMDSymptomsPlant3Checked;
  String? cmdAdditionalNotesPlant3Controller;
  int? selectedCBSDLeafSymptomSeverityPlant3;
  String? selectCBSDLeafSymptomLocationPlant3;
  int? selectedCBSDStemSymptomSeverityPlant3;
  int? selectedCBSDRootSymptomSeverityPlant3;
  String? cbsdAdditionalNotesPlant3Controller;
  String? sbnPlant3Controller;
  String? msiPlant3Controller;
  String? imagePath3; // le chemin de l'image

  //Plant4
  String? plant4Name;
  String? selectedPlant4Cultivar;
  String? whiteflyCountChoicePlant4;
  String? tnawl1Plant4Controller;
  String? tnawl2Plant4Controller;
  String? tnawl3Plant4Controller;
  String? tnawl4Plant4Controller;
  String? tnawl5Plant4Controller;
  int? selectedCmdSymptomSeverityPlant4;
  String? selectedCmdInfectionSourcePlant4;
  String? selectedCmdLeafSymptomLocationPlant4;
  String? cmdSystemicityNISControllerPlant4;
  String? cmdSystemicityTNSControllerPlant4;
  String? mosaicCMDSymptomsPlant4Checked;
  String? leafDiscortionCMDSymptomsPlant4Checked;
  String? veinClearingCMDSymptomsPlant4Checked;
  String? chloroticBlotchCMDSymptomsPlant4Checked;
  String? filiformsCMDSymptomsPlant4Checked;
  String? diebackCMDSymptomsPlant4Checked;
  String? cmdAdditionalNotesPlant4Controller;
  int? selectedCBSDLeafSymptomSeverityPlant4;
  String? selectCBSDLeafSymptomLocationPlant4;
  int? selectedCBSDStemSymptomSeverityPlant4;
  int? selectedCBSDRootSymptomSeverityPlant4;
  String? cbsdAdditionalNotesPlant4Controller;
  String? sbnPlant4Controller;
  String? msiPlant4Controller;
  String? imagePath4; // le chemin de l'image

  //Plant5
  String? plant5Name;
  String? selectedPlant5Cultivar;
  String? whiteflyCountChoicePlant5;
  String? tnawl1Plant5Controller;
  String? tnawl2Plant5Controller;
  String? tnawl3Plant5Controller;
  String? tnawl4Plant5Controller;
  String? tnawl5Plant5Controller;
  int? selectedCmdSymptomSeverityPlant5;
  String? selectedCmdInfectionSourcePlant5;
  String? selectedCmdLeafSymptomLocationPlant5;
  String? cmdSystemicityNISControllerPlant5;
  String? cmdSystemicityTNSControllerPlant5;
  String? mosaicCMDSymptomsPlant5Checked;
  String? leafDiscortionCMDSymptomsPlant5Checked;
  String? veinClearingCMDSymptomsPlant5Checked;
  String? chloroticBlotchCMDSymptomsPlant5Checked;
  String? filiformsCMDSymptomsPlant5Checked;
  String? diebackCMDSymptomsPlant5Checked;
  String? cmdAdditionalNotesPlant5Controller;
  int? selectedCBSDLeafSymptomSeverityPlant5;
  String? selectCBSDLeafSymptomLocationPlant5;
  int? selectedCBSDStemSymptomSeverityPlant5;
  int? selectedCBSDRootSymptomSeverityPlant5;
  String? cbsdAdditionalNotesPlant5Controller;
  String? sbnPlant5Controller;
  String? msiPlant5Controller;
  String? imagePath5; // le chemin de l'image

  //Plant6
  String? plant6Name;
  String? selectedPlant6Cultivar;
  String? whiteflyCountChoicePlant6;
  String? tnawl1Plant6Controller;
  String? tnawl2Plant6Controller;
  String? tnawl3Plant6Controller;
  String? tnawl4Plant6Controller;
  String? tnawl5Plant6Controller;
  int? selectedCmdSymptomSeverityPlant6;
  String? selectedCmdInfectionSourcePlant6;
  String? selectedCmdLeafSymptomLocationPlant6;
  String? cmdSystemicityNISControllerPlant6;
  String? cmdSystemicityTNSControllerPlant6;
  String? mosaicCMDSymptomsPlant6Checked;
  String? leafDiscortionCMDSymptomsPlant6Checked;
  String? veinClearingCMDSymptomsPlant6Checked;
  String? chloroticBlotchCMDSymptomsPlant6Checked;
  String? filiformsCMDSymptomsPlant6Checked;
  String? diebackCMDSymptomsPlant6Checked;
  String? cmdAdditionalNotesPlant6Controller;
  int? selectedCBSDLeafSymptomSeverityPlant6;
  String? selectCBSDLeafSymptomLocationPlant6;
  int? selectedCBSDStemSymptomSeverityPlant6;
  int? selectedCBSDRootSymptomSeverityPlant6;
  String? cbsdAdditionalNotesPlant6Controller;
  String? sbnPlant6Controller;
  String? msiPlant6Controller;
  String? imagePath6; // le chemin de l'image

  //Plant7
  String? plant7Name;
  String? selectedPlant7Cultivar;
  String? whiteflyCountChoicePlant7;
  String? tnawl1Plant7Controller;
  String? tnawl2Plant7Controller;
  String? tnawl3Plant7Controller;
  String? tnawl4Plant7Controller;
  String? tnawl5Plant7Controller;
  int? selectedCmdSymptomSeverityPlant7;
  String? selectedCmdInfectionSourcePlant7;
  String? selectedCmdLeafSymptomLocationPlant7;
  String? cmdSystemicityNISControllerPlant7;
  String? cmdSystemicityTNSControllerPlant7;
  String? mosaicCMDSymptomsPlant7Checked;
  String? leafDiscortionCMDSymptomsPlant7Checked;
  String? veinClearingCMDSymptomsPlant7Checked;
  String? chloroticBlotchCMDSymptomsPlant7Checked;
  String? filiformsCMDSymptomsPlant7Checked;
  String? diebackCMDSymptomsPlant7Checked;
  String? cmdAdditionalNotesPlant7Controller;
  int? selectedCBSDLeafSymptomSeverityPlant7;
  String? selectCBSDLeafSymptomLocationPlant7;
  int? selectedCBSDStemSymptomSeverityPlant7;
  int? selectedCBSDRootSymptomSeverityPlant7;
  String? cbsdAdditionalNotesPlant7Controller;
  String? sbnPlant7Controller;
  String? msiPlant7Controller;
  String? imagePath7; // le chemin de l'image

  //Plant8
  String? plant8Name;
  String? selectedPlant8Cultivar;
  String? whiteflyCountChoicePlant8;
  String? tnawl1Plant8Controller;
  String? tnawl2Plant8Controller;
  String? tnawl3Plant8Controller;
  String? tnawl4Plant8Controller;
  String? tnawl5Plant8Controller;
  int? selectedCmdSymptomSeverityPlant8;
  String? selectedCmdInfectionSourcePlant8;
  String? selectedCmdLeafSymptomLocationPlant8;
  String? cmdSystemicityNISControllerPlant8;
  String? cmdSystemicityTNSControllerPlant8;
  String? mosaicCMDSymptomsPlant8Checked;
  String? leafDiscortionCMDSymptomsPlant8Checked;
  String? veinClearingCMDSymptomsPlant8Checked;
  String? chloroticBlotchCMDSymptomsPlant8Checked;
  String? filiformsCMDSymptomsPlant8Checked;
  String? diebackCMDSymptomsPlant8Checked;
  String? cmdAdditionalNotesPlant8Controller;
  int? selectedCBSDLeafSymptomSeverityPlant8;
  String? selectCBSDLeafSymptomLocationPlant8;
  int? selectedCBSDStemSymptomSeverityPlant8;
  int? selectedCBSDRootSymptomSeverityPlant8;
  String? cbsdAdditionalNotesPlant8Controller;
  String? sbnPlant8Controller;
  String? msiPlant8Controller;
  String? imagePath8; // le chemin de l'image

  //Plant9
  String? plant9Name;
  String? selectedPlant9Cultivar;
  String? whiteflyCountChoicePlant9;
  String? tnawl1Plant9Controller;
  String? tnawl2Plant9Controller;
  String? tnawl3Plant9Controller;
  String? tnawl4Plant9Controller;
  String? tnawl5Plant9Controller;
  int? selectedCmdSymptomSeverityPlant9;
  String? selectedCmdInfectionSourcePlant9;
  String? selectedCmdLeafSymptomLocationPlant9;
  String? cmdSystemicityNISControllerPlant9;
  String? cmdSystemicityTNSControllerPlant9;
  String? mosaicCMDSymptomsPlant9Checked;
  String? leafDiscortionCMDSymptomsPlant9Checked;
  String? veinClearingCMDSymptomsPlant9Checked;
  String? chloroticBlotchCMDSymptomsPlant9Checked;
  String? filiformsCMDSymptomsPlant9Checked;
  String? diebackCMDSymptomsPlant9Checked;
  String? cmdAdditionalNotesPlant9Controller;
  int? selectedCBSDLeafSymptomSeverityPlant9;
  String? selectCBSDLeafSymptomLocationPlant9;
  int? selectedCBSDStemSymptomSeverityPlant9;
  int? selectedCBSDRootSymptomSeverityPlant9;
  String? cbsdAdditionalNotesPlant9Controller;
  String? sbnPlant9Controller;
  String? msiPlant9Controller;
  String? imagePath9; // le chemin de l'image

  //Plant10
  String? plant10Name;
  String? selectedPlant10Cultivar;
  String? whiteflyCountChoicePlant10;
  String? tnawl1Plant10Controller;
  String? tnawl2Plant10Controller;
  String? tnawl3Plant10Controller;
  String? tnawl4Plant10Controller;
  String? tnawl5Plant10Controller;
  int? selectedCmdSymptomSeverityPlant10;
  String? selectedCmdInfectionSourcePlant10;
  String? selectedCmdLeafSymptomLocationPlant10;
  String? cmdSystemicityNISControllerPlant10;
  String? cmdSystemicityTNSControllerPlant10;
  String? mosaicCMDSymptomsPlant10Checked;
  String? leafDiscortionCMDSymptomsPlant10Checked;
  String? veinClearingCMDSymptomsPlant10Checked;
  String? chloroticBlotchCMDSymptomsPlant10Checked;
  String? filiformsCMDSymptomsPlant10Checked;
  String? diebackCMDSymptomsPlant10Checked;
  String? cmdAdditionalNotesPlant10Controller;
  int? selectedCBSDLeafSymptomSeverityPlant10;
  String? selectCBSDLeafSymptomLocationPlant10;
  int? selectedCBSDStemSymptomSeverityPlant10;
  int? selectedCBSDRootSymptomSeverityPlant10;
  String? cbsdAdditionalNotesPlant10Controller;
  String? sbnPlant10Controller;
  String? msiPlant10Controller;
  String? imagePath10; // le chemin de l'image

  //Plant11
  String? plant11Name;
  String? selectedPlant11Cultivar;
  String? whiteflyCountChoicePlant11;
  String? tnawl1Plant11Controller;
  String? tnawl2Plant11Controller;
  String? tnawl3Plant11Controller;
  String? tnawl4Plant11Controller;
  String? tnawl5Plant11Controller;
  int? selectedCmdSymptomSeverityPlant11;
  String? selectedCmdInfectionSourcePlant11;
  String? selectedCmdLeafSymptomLocationPlant11;
  String? cmdSystemicityNISControllerPlant11;
  String? cmdSystemicityTNSControllerPlant11;
  String? mosaicCMDSymptomsPlant11Checked;
  String? leafDiscortionCMDSymptomsPlant11Checked;
  String? veinClearingCMDSymptomsPlant11Checked;
  String? chloroticBlotchCMDSymptomsPlant11Checked;
  String? filiformsCMDSymptomsPlant11Checked;
  String? diebackCMDSymptomsPlant11Checked;
  String? cmdAdditionalNotesPlant11Controller;
  int? selectedCBSDLeafSymptomSeverityPlant11;
  String? selectCBSDLeafSymptomLocationPlant11;
  int? selectedCBSDStemSymptomSeverityPlant11;
  int? selectedCBSDRootSymptomSeverityPlant11;
  String? cbsdAdditionalNotesPlant11Controller;
  String? sbnPlant11Controller;
  String? msiPlant11Controller;
  String? imagePath11; // le chemin de l'image

  //Plant12
  String? plant12Name;
  String? selectedPlant12Cultivar;
  String? whiteflyCountChoicePlant12;
  String? tnawl1Plant12Controller;
  String? tnawl2Plant12Controller;
  String? tnawl3Plant12Controller;
  String? tnawl4Plant12Controller;
  String? tnawl5Plant12Controller;
  int? selectedCmdSymptomSeverityPlant12;
  String? selectedCmdInfectionSourcePlant12;
  String? selectedCmdLeafSymptomLocationPlant12;
  String? cmdSystemicityNISControllerPlant12;
  String? cmdSystemicityTNSControllerPlant12;
  String? mosaicCMDSymptomsPlant12Checked;
  String? leafDiscortionCMDSymptomsPlant12Checked;
  String? veinClearingCMDSymptomsPlant12Checked;
  String? chloroticBlotchCMDSymptomsPlant12Checked;
  String? filiformsCMDSymptomsPlant12Checked;
  String? diebackCMDSymptomsPlant12Checked;
  String? cmdAdditionalNotesPlant12Controller;
  int? selectedCBSDLeafSymptomSeverityPlant12;
  String? selectCBSDLeafSymptomLocationPlant12;
  int? selectedCBSDStemSymptomSeverityPlant12;
  int? selectedCBSDRootSymptomSeverityPlant12;
  String? cbsdAdditionalNotesPlant12Controller;
  String? sbnPlant12Controller;
  String? msiPlant12Controller;
  String? imagePath12; // le chemin de l'image

  //Plant13
  String? plant13Name;
  String? selectedPlant13Cultivar;
  String? whiteflyCountChoicePlant13;
  String? tnawl1Plant13Controller;
  String? tnawl2Plant13Controller;
  String? tnawl3Plant13Controller;
  String? tnawl4Plant13Controller;
  String? tnawl5Plant13Controller;
  int? selectedCmdSymptomSeverityPlant13;
  String? selectedCmdInfectionSourcePlant13;
  String? selectedCmdLeafSymptomLocationPlant13;
  String? cmdSystemicityNISControllerPlant13;
  String? cmdSystemicityTNSControllerPlant13;
  String? mosaicCMDSymptomsPlant13Checked;
  String? leafDiscortionCMDSymptomsPlant13Checked;
  String? veinClearingCMDSymptomsPlant13Checked;
  String? chloroticBlotchCMDSymptomsPlant13Checked;
  String? filiformsCMDSymptomsPlant13Checked;
  String? diebackCMDSymptomsPlant13Checked;
  String? cmdAdditionalNotesPlant13Controller;
  int? selectedCBSDLeafSymptomSeverityPlant13;
  String? selectCBSDLeafSymptomLocationPlant13;
  int? selectedCBSDStemSymptomSeverityPlant13;
  int? selectedCBSDRootSymptomSeverityPlant13;
  String? cbsdAdditionalNotesPlant13Controller;
  String? sbnPlant13Controller;
  String? msiPlant13Controller;
  String? imagePath13; // le chemin de l'image

  //Plant14
  String? plant14Name;
  String? selectedPlant14Cultivar;
  String? whiteflyCountChoicePlant14;
  String? tnawl1Plant14Controller;
  String? tnawl2Plant14Controller;
  String? tnawl3Plant14Controller;
  String? tnawl4Plant14Controller;
  String? tnawl5Plant14Controller;
  int? selectedCmdSymptomSeverityPlant14;
  String? selectedCmdInfectionSourcePlant14;
  String? selectedCmdLeafSymptomLocationPlant14;
  String? cmdSystemicityNISControllerPlant14;
  String? cmdSystemicityTNSControllerPlant14;
  String? mosaicCMDSymptomsPlant14Checked;
  String? leafDiscortionCMDSymptomsPlant14Checked;
  String? veinClearingCMDSymptomsPlant14Checked;
  String? chloroticBlotchCMDSymptomsPlant14Checked;
  String? filiformsCMDSymptomsPlant14Checked;
  String? diebackCMDSymptomsPlant14Checked;
  String? cmdAdditionalNotesPlant14Controller;
  int? selectedCBSDLeafSymptomSeverityPlant14;
  String? selectCBSDLeafSymptomLocationPlant14;
  int? selectedCBSDStemSymptomSeverityPlant14;
  int? selectedCBSDRootSymptomSeverityPlant14;
  String? cbsdAdditionalNotesPlant14Controller;
  String? sbnPlant14Controller;
  String? msiPlant14Controller;
  String? imagePath14; // le chemin de l'image

  //Plant15
  String? plant15Name;
  String? selectedPlant15Cultivar;
  String? whiteflyCountChoicePlant15;
  String? tnawl1Plant15Controller;
  String? tnawl2Plant15Controller;
  String? tnawl3Plant15Controller;
  String? tnawl4Plant15Controller;
  String? tnawl5Plant15Controller;
  int? selectedCmdSymptomSeverityPlant15;
  String? selectedCmdInfectionSourcePlant15;
  String? selectedCmdLeafSymptomLocationPlant15;
  String? cmdSystemicityNISControllerPlant15;
  String? cmdSystemicityTNSControllerPlant15;
  String? mosaicCMDSymptomsPlant15Checked;
  String? leafDiscortionCMDSymptomsPlant15Checked;
  String? veinClearingCMDSymptomsPlant15Checked;
  String? chloroticBlotchCMDSymptomsPlant15Checked;
  String? filiformsCMDSymptomsPlant15Checked;
  String? diebackCMDSymptomsPlant15Checked;
  String? cmdAdditionalNotesPlant15Controller;
  int? selectedCBSDLeafSymptomSeverityPlant15;
  String? selectCBSDLeafSymptomLocationPlant15;
  int? selectedCBSDStemSymptomSeverityPlant15;
  int? selectedCBSDRootSymptomSeverityPlant15;
  String? cbsdAdditionalNotesPlant15Controller;
  String? sbnPlant15Controller;
  String? msiPlant15Controller;
  String? imagePath15; // le chemin de l'image

  //Plant16
  String? plant16Name;
  String? selectedPlant16Cultivar;
  String? whiteflyCountChoicePlant16;
  String? tnawl1Plant16Controller;
  String? tnawl2Plant16Controller;
  String? tnawl3Plant16Controller;
  String? tnawl4Plant16Controller;
  String? tnawl5Plant16Controller;
  int? selectedCmdSymptomSeverityPlant16;
  String? selectedCmdInfectionSourcePlant16;
  String? selectedCmdLeafSymptomLocationPlant16;
  String? cmdSystemicityNISControllerPlant16;
  String? cmdSystemicityTNSControllerPlant16;
  String? mosaicCMDSymptomsPlant16Checked;
  String? leafDiscortionCMDSymptomsPlant16Checked;
  String? veinClearingCMDSymptomsPlant16Checked;
  String? chloroticBlotchCMDSymptomsPlant16Checked;
  String? filiformsCMDSymptomsPlant16Checked;
  String? diebackCMDSymptomsPlant16Checked;
  String? cmdAdditionalNotesPlant16Controller;
  int? selectedCBSDLeafSymptomSeverityPlant16;
  String? selectCBSDLeafSymptomLocationPlant16;
  int? selectedCBSDStemSymptomSeverityPlant16;
  int? selectedCBSDRootSymptomSeverityPlant16;
  String? cbsdAdditionalNotesPlant16Controller;
  String? sbnPlant16Controller;
  String? msiPlant16Controller;
  String? imagePath16; // le chemin de l'image

  //Plant17
  String? plant17Name;
  String? selectedPlant17Cultivar;
  String? whiteflyCountChoicePlant17;
  String? tnawl1Plant17Controller;
  String? tnawl2Plant17Controller;
  String? tnawl3Plant17Controller;
  String? tnawl4Plant17Controller;
  String? tnawl5Plant17Controller;
  int? selectedCmdSymptomSeverityPlant17;
  String? selectedCmdInfectionSourcePlant17;
  String? selectedCmdLeafSymptomLocationPlant17;
  String? cmdSystemicityNISControllerPlant17;
  String? cmdSystemicityTNSControllerPlant17;
  String? mosaicCMDSymptomsPlant17Checked;
  String? leafDiscortionCMDSymptomsPlant17Checked;
  String? veinClearingCMDSymptomsPlant17Checked;
  String? chloroticBlotchCMDSymptomsPlant17Checked;
  String? filiformsCMDSymptomsPlant17Checked;
  String? diebackCMDSymptomsPlant17Checked;
  String? cmdAdditionalNotesPlant17Controller;
  int? selectedCBSDLeafSymptomSeverityPlant17;
  String? selectCBSDLeafSymptomLocationPlant17;
  int? selectedCBSDStemSymptomSeverityPlant17;
  int? selectedCBSDRootSymptomSeverityPlant17;
  String? cbsdAdditionalNotesPlant17Controller;
  String? sbnPlant17Controller;
  String? msiPlant17Controller;
  String? imagePath17; // le chemin de l'image

  //Plant18
  String? plant18Name;
  String? selectedPlant18Cultivar;
  String? whiteflyCountChoicePlant18;
  String? tnawl1Plant18Controller;
  String? tnawl2Plant18Controller;
  String? tnawl3Plant18Controller;
  String? tnawl4Plant18Controller;
  String? tnawl5Plant18Controller;
  int? selectedCmdSymptomSeverityPlant18;
  String? selectedCmdInfectionSourcePlant18;
  String? selectedCmdLeafSymptomLocationPlant18;
  String? cmdSystemicityNISControllerPlant18;
  String? cmdSystemicityTNSControllerPlant18;
  String? mosaicCMDSymptomsPlant18Checked;
  String? leafDiscortionCMDSymptomsPlant18Checked;
  String? veinClearingCMDSymptomsPlant18Checked;
  String? chloroticBlotchCMDSymptomsPlant18Checked;
  String? filiformsCMDSymptomsPlant18Checked;
  String? diebackCMDSymptomsPlant18Checked;
  String? cmdAdditionalNotesPlant18Controller;
  int? selectedCBSDLeafSymptomSeverityPlant18;
  String? selectCBSDLeafSymptomLocationPlant18;
  int? selectedCBSDStemSymptomSeverityPlant18;
  int? selectedCBSDRootSymptomSeverityPlant18;
  String? cbsdAdditionalNotesPlant18Controller;
  String? sbnPlant18Controller;
  String? msiPlant18Controller;
  String? imagePath18; // le chemin de l'image

  //Plant19
  String? plant19Name;
  String? selectedPlant19Cultivar;
  String? whiteflyCountChoicePlant19;
  String? tnawl1Plant19Controller;
  String? tnawl2Plant19Controller;
  String? tnawl3Plant19Controller;
  String? tnawl4Plant19Controller;
  String? tnawl5Plant19Controller;
  int? selectedCmdSymptomSeverityPlant19;
  String? selectedCmdInfectionSourcePlant19;
  String? selectedCmdLeafSymptomLocationPlant19;
  String? cmdSystemicityNISControllerPlant19;
  String? cmdSystemicityTNSControllerPlant19;
  String? mosaicCMDSymptomsPlant19Checked;
  String? leafDiscortionCMDSymptomsPlant19Checked;
  String? veinClearingCMDSymptomsPlant19Checked;
  String? chloroticBlotchCMDSymptomsPlant19Checked;
  String? filiformsCMDSymptomsPlant19Checked;
  String? diebackCMDSymptomsPlant19Checked;
  String? cmdAdditionalNotesPlant19Controller;
  int? selectedCBSDLeafSymptomSeverityPlant19;
  String? selectCBSDLeafSymptomLocationPlant19;
  int? selectedCBSDStemSymptomSeverityPlant19;
  int? selectedCBSDRootSymptomSeverityPlant19;
  String? cbsdAdditionalNotesPlant19Controller;
  String? sbnPlant19Controller;
  String? msiPlant19Controller;
  String? imagePath19; // le chemin de l'image

  //Plant20
  String? plant20Name;
  String? selectedPlant20Cultivar;
  String? whiteflyCountChoicePlant20;
  String? tnawl1Plant20Controller;
  String? tnawl2Plant20Controller;
  String? tnawl3Plant20Controller;
  String? tnawl4Plant20Controller;
  String? tnawl5Plant20Controller;
  int? selectedCmdSymptomSeverityPlant20;
  String? selectedCmdInfectionSourcePlant20;
  String? selectedCmdLeafSymptomLocationPlant20;
  String? cmdSystemicityNISControllerPlant20;
  String? cmdSystemicityTNSControllerPlant20;
  String? mosaicCMDSymptomsPlant20Checked;
  String? leafDiscortionCMDSymptomsPlant20Checked;
  String? veinClearingCMDSymptomsPlant20Checked;
  String? chloroticBlotchCMDSymptomsPlant20Checked;
  String? filiformsCMDSymptomsPlant20Checked;
  String? diebackCMDSymptomsPlant20Checked;
  String? cmdAdditionalNotesPlant20Controller;
  int? selectedCBSDLeafSymptomSeverityPlant20;
  String? selectCBSDLeafSymptomLocationPlant20;
  int? selectedCBSDStemSymptomSeverityPlant20;
  int? selectedCBSDRootSymptomSeverityPlant20;
  String? cbsdAdditionalNotesPlant20Controller;
  String? sbnPlant20Controller;
  String? msiPlant20Controller;
  String? imagePath20; // le chemin de l'image

  //Plant21
  String? plant21Name;
  String? selectedPlant21Cultivar;
  String? whiteflyCountChoicePlant21;
  String? tnawl1Plant21Controller;
  String? tnawl2Plant21Controller;
  String? tnawl3Plant21Controller;
  String? tnawl4Plant21Controller;
  String? tnawl5Plant21Controller;
  int? selectedCmdSymptomSeverityPlant21;
  String? selectedCmdInfectionSourcePlant21;
  String? selectedCmdLeafSymptomLocationPlant21;
  String? cmdSystemicityNISControllerPlant21;
  String? cmdSystemicityTNSControllerPlant21;
  String? mosaicCMDSymptomsPlant21Checked;
  String? leafDiscortionCMDSymptomsPlant21Checked;
  String? veinClearingCMDSymptomsPlant21Checked;
  String? chloroticBlotchCMDSymptomsPlant21Checked;
  String? filiformsCMDSymptomsPlant21Checked;
  String? diebackCMDSymptomsPlant21Checked;
  String? cmdAdditionalNotesPlant21Controller;
  int? selectedCBSDLeafSymptomSeverityPlant21;
  String? selectCBSDLeafSymptomLocationPlant21;
  int? selectedCBSDStemSymptomSeverityPlant21;
  int? selectedCBSDRootSymptomSeverityPlant21;
  String? cbsdAdditionalNotesPlant21Controller;
  String? sbnPlant21Controller;
  String? msiPlant21Controller;
  String? imagePath21; // le chemin de l'image

  //Plant22
  String? plant22Name;
  String? selectedPlant22Cultivar;
  String? whiteflyCountChoicePlant22;
  String? tnawl1Plant22Controller;
  String? tnawl2Plant22Controller;
  String? tnawl3Plant22Controller;
  String? tnawl4Plant22Controller;
  String? tnawl5Plant22Controller;
  int? selectedCmdSymptomSeverityPlant22;
  String? selectedCmdInfectionSourcePlant22;
  String? selectedCmdLeafSymptomLocationPlant22;
  String? cmdSystemicityNISControllerPlant22;
  String? cmdSystemicityTNSControllerPlant22;
  String? mosaicCMDSymptomsPlant22Checked;
  String? leafDiscortionCMDSymptomsPlant22Checked;
  String? veinClearingCMDSymptomsPlant22Checked;
  String? chloroticBlotchCMDSymptomsPlant22Checked;
  String? filiformsCMDSymptomsPlant22Checked;
  String? diebackCMDSymptomsPlant22Checked;
  String? cmdAdditionalNotesPlant22Controller;
  int? selectedCBSDLeafSymptomSeverityPlant22;
  String? selectCBSDLeafSymptomLocationPlant22;
  int? selectedCBSDStemSymptomSeverityPlant22;
  int? selectedCBSDRootSymptomSeverityPlant22;
  String? cbsdAdditionalNotesPlant22Controller;
  String? sbnPlant22Controller;
  String? msiPlant22Controller;
  String? imagePath22; // le chemin de l'image

  //Plant23
  String? plant23Name;
  String? selectedPlant23Cultivar;
  String? whiteflyCountChoicePlant23;
  String? tnawl1Plant23Controller;
  String? tnawl2Plant23Controller;
  String? tnawl3Plant23Controller;
  String? tnawl4Plant23Controller;
  String? tnawl5Plant23Controller;
  int? selectedCmdSymptomSeverityPlant23;
  String? selectedCmdInfectionSourcePlant23;
  String? selectedCmdLeafSymptomLocationPlant23;
  String? cmdSystemicityNISControllerPlant23;
  String? cmdSystemicityTNSControllerPlant23;
  String? mosaicCMDSymptomsPlant23Checked;
  String? leafDiscortionCMDSymptomsPlant23Checked;
  String? veinClearingCMDSymptomsPlant23Checked;
  String? chloroticBlotchCMDSymptomsPlant23Checked;
  String? filiformsCMDSymptomsPlant23Checked;
  String? diebackCMDSymptomsPlant23Checked;
  String? cmdAdditionalNotesPlant23Controller;
  int? selectedCBSDLeafSymptomSeverityPlant23;
  String? selectCBSDLeafSymptomLocationPlant23;
  int? selectedCBSDStemSymptomSeverityPlant23;
  int? selectedCBSDRootSymptomSeverityPlant23;
  String? cbsdAdditionalNotesPlant23Controller;
  String? sbnPlant23Controller;
  String? msiPlant23Controller;
  String? imagePath23; // le chemin de l'image

  //Plant24
  String? plant24Name;
  String? selectedPlant24Cultivar;
  String? whiteflyCountChoicePlant24;
  String? tnawl1Plant24Controller;
  String? tnawl2Plant24Controller;
  String? tnawl3Plant24Controller;
  String? tnawl4Plant24Controller;
  String? tnawl5Plant24Controller;
  int? selectedCmdSymptomSeverityPlant24;
  String? selectedCmdInfectionSourcePlant24;
  String? selectedCmdLeafSymptomLocationPlant24;
  String? cmdSystemicityNISControllerPlant24;
  String? cmdSystemicityTNSControllerPlant24;
  String? mosaicCMDSymptomsPlant24Checked;
  String? leafDiscortionCMDSymptomsPlant24Checked;
  String? veinClearingCMDSymptomsPlant24Checked;
  String? chloroticBlotchCMDSymptomsPlant24Checked;
  String? filiformsCMDSymptomsPlant24Checked;
  String? diebackCMDSymptomsPlant24Checked;
  String? cmdAdditionalNotesPlant24Controller;
  int? selectedCBSDLeafSymptomSeverityPlant24;
  String? selectCBSDLeafSymptomLocationPlant24;
  int? selectedCBSDStemSymptomSeverityPlant24;
  int? selectedCBSDRootSymptomSeverityPlant24;
  String? cbsdAdditionalNotesPlant24Controller;
  String? sbnPlant24Controller;
  String? msiPlant24Controller;
  String? imagePath24; // le chemin de l'image

  //Plant25
  String? plant25Name;
  String? selectedPlant25Cultivar;
  String? whiteflyCountChoicePlant25;
  String? tnawl1Plant25Controller;
  String? tnawl2Plant25Controller;
  String? tnawl3Plant25Controller;
  String? tnawl4Plant25Controller;
  String? tnawl5Plant25Controller;
  int? selectedCmdSymptomSeverityPlant25;
  String? selectedCmdInfectionSourcePlant25;
  String? selectedCmdLeafSymptomLocationPlant25;
  String? cmdSystemicityNISControllerPlant25;
  String? cmdSystemicityTNSControllerPlant25;
  String? mosaicCMDSymptomsPlant25Checked;
  String? leafDiscortionCMDSymptomsPlant25Checked;
  String? veinClearingCMDSymptomsPlant25Checked;
  String? chloroticBlotchCMDSymptomsPlant25Checked;
  String? filiformsCMDSymptomsPlant25Checked;
  String? diebackCMDSymptomsPlant25Checked;
  String? cmdAdditionalNotesPlant25Controller;
  int? selectedCBSDLeafSymptomSeverityPlant25;
  String? selectCBSDLeafSymptomLocationPlant25;
  int? selectedCBSDStemSymptomSeverityPlant25;
  int? selectedCBSDRootSymptomSeverityPlant25;
  String? cbsdAdditionalNotesPlant25Controller;
  String? sbnPlant25Controller;
  String? msiPlant25Controller;
  String? imagePath25; // le chemin de l'image

  //Plant26
  String? plant26Name;
  String? selectedPlant26Cultivar;
  String? whiteflyCountChoicePlant26;
  String? tnawl1Plant26Controller;
  String? tnawl2Plant26Controller;
  String? tnawl3Plant26Controller;
  String? tnawl4Plant26Controller;
  String? tnawl5Plant26Controller;
  int? selectedCmdSymptomSeverityPlant26;
  String? selectedCmdInfectionSourcePlant26;
  String? selectedCmdLeafSymptomLocationPlant26;
  String? cmdSystemicityNISControllerPlant26;
  String? cmdSystemicityTNSControllerPlant26;
  String? mosaicCMDSymptomsPlant26Checked;
  String? leafDiscortionCMDSymptomsPlant26Checked;
  String? veinClearingCMDSymptomsPlant26Checked;
  String? chloroticBlotchCMDSymptomsPlant26Checked;
  String? filiformsCMDSymptomsPlant26Checked;
  String? diebackCMDSymptomsPlant26Checked;
  String? cmdAdditionalNotesPlant26Controller;
  int? selectedCBSDLeafSymptomSeverityPlant26;
  String? selectCBSDLeafSymptomLocationPlant26;
  int? selectedCBSDStemSymptomSeverityPlant26;
  int? selectedCBSDRootSymptomSeverityPlant26;
  String? cbsdAdditionalNotesPlant26Controller;
  String? sbnPlant26Controller;
  String? msiPlant26Controller;
  String? imagePath26; // le chemin de l'image

  //Plant27
  String? plant27Name;
  String? selectedPlant27Cultivar;
  String? whiteflyCountChoicePlant27;
  String? tnawl1Plant27Controller;
  String? tnawl2Plant27Controller;
  String? tnawl3Plant27Controller;
  String? tnawl4Plant27Controller;
  String? tnawl5Plant27Controller;
  int? selectedCmdSymptomSeverityPlant27;
  String? selectedCmdInfectionSourcePlant27;
  String? selectedCmdLeafSymptomLocationPlant27;
  String? cmdSystemicityNISControllerPlant27;
  String? cmdSystemicityTNSControllerPlant27;
  String? mosaicCMDSymptomsPlant27Checked;
  String? leafDiscortionCMDSymptomsPlant27Checked;
  String? veinClearingCMDSymptomsPlant27Checked;
  String? chloroticBlotchCMDSymptomsPlant27Checked;
  String? filiformsCMDSymptomsPlant27Checked;
  String? diebackCMDSymptomsPlant27Checked;
  String? cmdAdditionalNotesPlant27Controller;
  int? selectedCBSDLeafSymptomSeverityPlant27;
  String? selectCBSDLeafSymptomLocationPlant27;
  int? selectedCBSDStemSymptomSeverityPlant27;
  int? selectedCBSDRootSymptomSeverityPlant27;
  String? cbsdAdditionalNotesPlant27Controller;
  String? sbnPlant27Controller;
  String? msiPlant27Controller;
  String? imagePath27; // le chemin de l'image

  //Plant28
  String? plant28Name;
  String? selectedPlant28Cultivar;
  String? whiteflyCountChoicePlant28;
  String? tnawl1Plant28Controller;
  String? tnawl2Plant28Controller;
  String? tnawl3Plant28Controller;
  String? tnawl4Plant28Controller;
  String? tnawl5Plant28Controller;
  int? selectedCmdSymptomSeverityPlant28;
  String? selectedCmdInfectionSourcePlant28;
  String? selectedCmdLeafSymptomLocationPlant28;
  String? cmdSystemicityNISControllerPlant28;
  String? cmdSystemicityTNSControllerPlant28;
  String? mosaicCMDSymptomsPlant28Checked;
  String? leafDiscortionCMDSymptomsPlant28Checked;
  String? veinClearingCMDSymptomsPlant28Checked;
  String? chloroticBlotchCMDSymptomsPlant28Checked;
  String? filiformsCMDSymptomsPlant28Checked;
  String? diebackCMDSymptomsPlant28Checked;
  String? cmdAdditionalNotesPlant28Controller;
  int? selectedCBSDLeafSymptomSeverityPlant28;
  String? selectCBSDLeafSymptomLocationPlant28;
  int? selectedCBSDStemSymptomSeverityPlant28;
  int? selectedCBSDRootSymptomSeverityPlant28;
  String? cbsdAdditionalNotesPlant28Controller;
  String? sbnPlant28Controller;
  String? msiPlant28Controller;
  String? imagePath28; // le chemin de l'image

  //Plant29
  String? plant29Name;
  String? selectedPlant29Cultivar;
  String? whiteflyCountChoicePlant29;
  String? tnawl1Plant29Controller;
  String? tnawl2Plant29Controller;
  String? tnawl3Plant29Controller;
  String? tnawl4Plant29Controller;
  String? tnawl5Plant29Controller;
  int? selectedCmdSymptomSeverityPlant29;
  String? selectedCmdInfectionSourcePlant29;
  String? selectedCmdLeafSymptomLocationPlant29;
  String? cmdSystemicityNISControllerPlant29;
  String? cmdSystemicityTNSControllerPlant29;
  String? mosaicCMDSymptomsPlant29Checked;
  String? leafDiscortionCMDSymptomsPlant29Checked;
  String? veinClearingCMDSymptomsPlant29Checked;
  String? chloroticBlotchCMDSymptomsPlant29Checked;
  String? filiformsCMDSymptomsPlant29Checked;
  String? diebackCMDSymptomsPlant29Checked;
  String? cmdAdditionalNotesPlant29Controller;
  int? selectedCBSDLeafSymptomSeverityPlant29;
  String? selectCBSDLeafSymptomLocationPlant29;
  int? selectedCBSDStemSymptomSeverityPlant29;
  int? selectedCBSDRootSymptomSeverityPlant29;
  String? cbsdAdditionalNotesPlant29Controller;
  String? sbnPlant29Controller;
  String? msiPlant29Controller;
  String? imagePath29; // le chemin de l'image

  //Plant30
  String? plant30Name;
  String? selectedPlant30Cultivar;
  String? whiteflyCountChoicePlant30;
  String? tnawl1Plant30Controller;
  String? tnawl2Plant30Controller;
  String? tnawl3Plant30Controller;
  String? tnawl4Plant30Controller;
  String? tnawl5Plant30Controller;
  int? selectedCmdSymptomSeverityPlant30;
  String? selectedCmdInfectionSourcePlant30;
  String? selectedCmdLeafSymptomLocationPlant30;
  String? cmdSystemicityNISControllerPlant30;
  String? cmdSystemicityTNSControllerPlant30;
  String? mosaicCMDSymptomsPlant30Checked;
  String? leafDiscortionCMDSymptomsPlant30Checked;
  String? veinClearingCMDSymptomsPlant30Checked;
  String? chloroticBlotchCMDSymptomsPlant30Checked;
  String? filiformsCMDSymptomsPlant30Checked;
  String? diebackCMDSymptomsPlant30Checked;
  String? cmdAdditionalNotesPlant30Controller;
  int? selectedCBSDLeafSymptomSeverityPlant30;
  String? selectCBSDLeafSymptomLocationPlant30;
  int? selectedCBSDStemSymptomSeverityPlant30;
  int? selectedCBSDRootSymptomSeverityPlant30;
  String? cbsdAdditionalNotesPlant30Controller;
  String? sbnPlant30Controller;
  String? msiPlant30Controller;
  String? imagePath30; // le chemin de l'image

  //Constructor
  SurveyModel({
    //InfoGeneral
    this.id,
    this.isSynced = false, // Valeur par défaut à false
    this.user_id,
    required this.tmController,
    this.lfssController,
    this.lfsfController,
    this.fnController,
    this.formattedDatePage1,
    this.formattedTime,
    this.scController,
    this.spaGPSAutoController,
    this.latGPSAutoController,
    this.longGPSAutoController,
    this.altGPSAutoController,
    this.accGPSAutoController,
    this.selectedOptionNorthSouth,
    this.dlaController,
    this.selectedOptionEastWest,
    this.dloController,
    required this.selectedInstitution,
    this.selectedCountry,
    this.selectedRegion,
    this.selectedDistrict,
    this.locationVillageController,
    this.falGPSController,
    this.dtslfsController,
    this.ncfpslfsController,
    this.cropAgeController,
    this.dCulController,
    this.sdCulController,
    this.thdCulController,
    this.novController,
    this.afsController,
    this.selectedFieldAreaUnit,
    this.selectedFieldPlantingType,
    this.ninterfieldController,
    this.imageFarmPath,
    //Plant1
    this.plant1Name,
    this.selectedPlant1Cultivar,
    this.whiteflyCountChoicePlant1,
    this.tnawl1Plant1Controller,
    this.tnawl2Plant1Controller,
    this.tnawl3Plant1Controller,
    this.tnawl4Plant1Controller,
    this.tnawl5Plant1Controller,
    this.selectedCmdSymptomSeverityPlant1,
    this.selectedCmdInfectionSourcePlant1,
    this.selectedCmdLeafSymptomLocationPlant1,
    this.cmdSystemicityNISControllerPlant1,
    this.cmdSystemicityTNSControllerPlant1,
    this.mosaicCMDSymptomsPlant1Checked,
    this.leafDiscortionCMDSymptomsPlant1Checked,
    this.veinClearingCMDSymptomsPlant1Checked,
    this.chloroticBlotchCMDSymptomsPlant1Checked,
    this.filiformsCMDSymptomsPlant1Checked,
    this.diebackCMDSymptomsPlant1Checked,
    this.cmdAdditionalNotesPlant1Controller,
    this.selectedCBSDLeafSymptomSeverityPlant1,
    this.selectCBSDLeafSymptomLocationPlant1,
    this.selectedCBSDStemSymptomSeverityPlant1,
    this.selectedCBSDRootSymptomSeverityPlant1,
    this.cbsdAdditionalNotesPlant1Controller,
    this.sbnPlant1Controller,
    this.msiPlant1Controller,
    this.imagePath1, // le chemin de l'image

    //Plant2
    this.plant2Name,
    this.selectedPlant2Cultivar,
    this.whiteflyCountChoicePlant2,
    this.tnawl1Plant2Controller,
    this.tnawl2Plant2Controller,
    this.tnawl3Plant2Controller,
    this.tnawl4Plant2Controller,
    this.tnawl5Plant2Controller,
    this.selectedCmdSymptomSeverityPlant2,
    this.selectedCmdInfectionSourcePlant2,
    this.selectedCmdLeafSymptomLocationPlant2,
    this.cmdSystemicityNISControllerPlant2,
    this.cmdSystemicityTNSControllerPlant2,
    this.mosaicCMDSymptomsPlant2Checked,
    this.leafDiscortionCMDSymptomsPlant2Checked,
    this.veinClearingCMDSymptomsPlant2Checked,
    this.chloroticBlotchCMDSymptomsPlant2Checked,
    this.filiformsCMDSymptomsPlant2Checked,
    this.diebackCMDSymptomsPlant2Checked,
    this.cmdAdditionalNotesPlant2Controller,
    this.selectedCBSDLeafSymptomSeverityPlant2,
    this.selectCBSDLeafSymptomLocationPlant2,
    this.selectedCBSDStemSymptomSeverityPlant2,
    this.selectedCBSDRootSymptomSeverityPlant2,
    this.cbsdAdditionalNotesPlant2Controller,
    this.sbnPlant2Controller,
    this.msiPlant2Controller,
    this.imagePath2, // le chemin de l'image

    //Plant3
    this.plant3Name,
    this.selectedPlant3Cultivar,
    this.whiteflyCountChoicePlant3,
    this.tnawl1Plant3Controller,
    this.tnawl2Plant3Controller,
    this.tnawl3Plant3Controller,
    this.tnawl4Plant3Controller,
    this.tnawl5Plant3Controller,
    this.selectedCmdSymptomSeverityPlant3,
    this.selectedCmdInfectionSourcePlant3,
    this.selectedCmdLeafSymptomLocationPlant3,
    this.cmdSystemicityNISControllerPlant3,
    this.cmdSystemicityTNSControllerPlant3,
    this.mosaicCMDSymptomsPlant3Checked,
    this.leafDiscortionCMDSymptomsPlant3Checked,
    this.veinClearingCMDSymptomsPlant3Checked,
    this.chloroticBlotchCMDSymptomsPlant3Checked,
    this.filiformsCMDSymptomsPlant3Checked,
    this.diebackCMDSymptomsPlant3Checked,
    this.cmdAdditionalNotesPlant3Controller,
    this.selectedCBSDLeafSymptomSeverityPlant3,
    this.selectCBSDLeafSymptomLocationPlant3,
    this.selectedCBSDStemSymptomSeverityPlant3,
    this.selectedCBSDRootSymptomSeverityPlant3,
    this.cbsdAdditionalNotesPlant3Controller,
    this.sbnPlant3Controller,
    this.msiPlant3Controller,
    this.imagePath3, // le chemin de l'image

    //Plant4
    this.plant4Name,
    this.selectedPlant4Cultivar,
    this.whiteflyCountChoicePlant4,
    this.tnawl1Plant4Controller,
    this.tnawl2Plant4Controller,
    this.tnawl3Plant4Controller,
    this.tnawl4Plant4Controller,
    this.tnawl5Plant4Controller,
    this.selectedCmdSymptomSeverityPlant4,
    this.selectedCmdInfectionSourcePlant4,
    this.selectedCmdLeafSymptomLocationPlant4,
    this.cmdSystemicityNISControllerPlant4,
    this.cmdSystemicityTNSControllerPlant4,
    this.mosaicCMDSymptomsPlant4Checked,
    this.leafDiscortionCMDSymptomsPlant4Checked,
    this.veinClearingCMDSymptomsPlant4Checked,
    this.chloroticBlotchCMDSymptomsPlant4Checked,
    this.filiformsCMDSymptomsPlant4Checked,
    this.diebackCMDSymptomsPlant4Checked,
    this.cmdAdditionalNotesPlant4Controller,
    this.selectedCBSDLeafSymptomSeverityPlant4,
    this.selectCBSDLeafSymptomLocationPlant4,
    this.selectedCBSDStemSymptomSeverityPlant4,
    this.selectedCBSDRootSymptomSeverityPlant4,
    this.cbsdAdditionalNotesPlant4Controller,
    this.sbnPlant4Controller,
    this.msiPlant4Controller,
    this.imagePath4, // le chemin de l'image

    //Plant5
    this.plant5Name,
    this.selectedPlant5Cultivar,
    this.whiteflyCountChoicePlant5,
    this.tnawl1Plant5Controller,
    this.tnawl2Plant5Controller,
    this.tnawl3Plant5Controller,
    this.tnawl4Plant5Controller,
    this.tnawl5Plant5Controller,
    this.selectedCmdSymptomSeverityPlant5,
    this.selectedCmdInfectionSourcePlant5,
    this.selectedCmdLeafSymptomLocationPlant5,
    this.cmdSystemicityNISControllerPlant5,
    this.cmdSystemicityTNSControllerPlant5,
    this.mosaicCMDSymptomsPlant5Checked,
    this.leafDiscortionCMDSymptomsPlant5Checked,
    this.veinClearingCMDSymptomsPlant5Checked,
    this.chloroticBlotchCMDSymptomsPlant5Checked,
    this.filiformsCMDSymptomsPlant5Checked,
    this.diebackCMDSymptomsPlant5Checked,
    this.cmdAdditionalNotesPlant5Controller,
    this.selectedCBSDLeafSymptomSeverityPlant5,
    this.selectCBSDLeafSymptomLocationPlant5,
    this.selectedCBSDStemSymptomSeverityPlant5,
    this.selectedCBSDRootSymptomSeverityPlant5,
    this.cbsdAdditionalNotesPlant5Controller,
    this.sbnPlant5Controller,
    this.msiPlant5Controller,
    this.imagePath5, // le chemin de l'image

    //Plant6
    this.plant6Name,
    this.selectedPlant6Cultivar,
    this.whiteflyCountChoicePlant6,
    this.tnawl1Plant6Controller,
    this.tnawl2Plant6Controller,
    this.tnawl3Plant6Controller,
    this.tnawl4Plant6Controller,
    this.tnawl5Plant6Controller,
    this.selectedCmdSymptomSeverityPlant6,
    this.selectedCmdInfectionSourcePlant6,
    this.selectedCmdLeafSymptomLocationPlant6,
    this.cmdSystemicityNISControllerPlant6,
    this.cmdSystemicityTNSControllerPlant6,
    this.mosaicCMDSymptomsPlant6Checked,
    this.leafDiscortionCMDSymptomsPlant6Checked,
    this.veinClearingCMDSymptomsPlant6Checked,
    this.chloroticBlotchCMDSymptomsPlant6Checked,
    this.filiformsCMDSymptomsPlant6Checked,
    this.diebackCMDSymptomsPlant6Checked,
    this.cmdAdditionalNotesPlant6Controller,
    this.selectedCBSDLeafSymptomSeverityPlant6,
    this.selectCBSDLeafSymptomLocationPlant6,
    this.selectedCBSDStemSymptomSeverityPlant6,
    this.selectedCBSDRootSymptomSeverityPlant6,
    this.cbsdAdditionalNotesPlant6Controller,
    this.sbnPlant6Controller,
    this.msiPlant6Controller,
    this.imagePath6, // le chemin de l'image

    //Plant7
    this.plant7Name,
    this.selectedPlant7Cultivar,
    this.whiteflyCountChoicePlant7,
    this.tnawl1Plant7Controller,
    this.tnawl2Plant7Controller,
    this.tnawl3Plant7Controller,
    this.tnawl4Plant7Controller,
    this.tnawl5Plant7Controller,
    this.selectedCmdSymptomSeverityPlant7,
    this.selectedCmdInfectionSourcePlant7,
    this.selectedCmdLeafSymptomLocationPlant7,
    this.cmdSystemicityNISControllerPlant7,
    this.cmdSystemicityTNSControllerPlant7,
    this.mosaicCMDSymptomsPlant7Checked,
    this.leafDiscortionCMDSymptomsPlant7Checked,
    this.veinClearingCMDSymptomsPlant7Checked,
    this.chloroticBlotchCMDSymptomsPlant7Checked,
    this.filiformsCMDSymptomsPlant7Checked,
    this.diebackCMDSymptomsPlant7Checked,
    this.cmdAdditionalNotesPlant7Controller,
    this.selectedCBSDLeafSymptomSeverityPlant7,
    this.selectCBSDLeafSymptomLocationPlant7,
    this.selectedCBSDStemSymptomSeverityPlant7,
    this.selectedCBSDRootSymptomSeverityPlant7,
    this.cbsdAdditionalNotesPlant7Controller,
    this.sbnPlant7Controller,
    this.msiPlant7Controller,
    this.imagePath7, // le chemin de l'image

    //Plant8
    this.plant8Name,
    this.selectedPlant8Cultivar,
    this.whiteflyCountChoicePlant8,
    this.tnawl1Plant8Controller,
    this.tnawl2Plant8Controller,
    this.tnawl3Plant8Controller,
    this.tnawl4Plant8Controller,
    this.tnawl5Plant8Controller,
    this.selectedCmdSymptomSeverityPlant8,
    this.selectedCmdInfectionSourcePlant8,
    this.selectedCmdLeafSymptomLocationPlant8,
    this.cmdSystemicityNISControllerPlant8,
    this.cmdSystemicityTNSControllerPlant8,
    this.mosaicCMDSymptomsPlant8Checked,
    this.leafDiscortionCMDSymptomsPlant8Checked,
    this.veinClearingCMDSymptomsPlant8Checked,
    this.chloroticBlotchCMDSymptomsPlant8Checked,
    this.filiformsCMDSymptomsPlant8Checked,
    this.diebackCMDSymptomsPlant8Checked,
    this.cmdAdditionalNotesPlant8Controller,
    this.selectedCBSDLeafSymptomSeverityPlant8,
    this.selectCBSDLeafSymptomLocationPlant8,
    this.selectedCBSDStemSymptomSeverityPlant8,
    this.selectedCBSDRootSymptomSeverityPlant8,
    this.cbsdAdditionalNotesPlant8Controller,
    this.sbnPlant8Controller,
    this.msiPlant8Controller,
    this.imagePath8, // le chemin de l'image

    //Plant9
    this.plant9Name,
    this.selectedPlant9Cultivar,
    this.whiteflyCountChoicePlant9,
    this.tnawl1Plant9Controller,
    this.tnawl2Plant9Controller,
    this.tnawl3Plant9Controller,
    this.tnawl4Plant9Controller,
    this.tnawl5Plant9Controller,
    this.selectedCmdSymptomSeverityPlant9,
    this.selectedCmdInfectionSourcePlant9,
    this.selectedCmdLeafSymptomLocationPlant9,
    this.cmdSystemicityNISControllerPlant9,
    this.cmdSystemicityTNSControllerPlant9,
    this.mosaicCMDSymptomsPlant9Checked,
    this.leafDiscortionCMDSymptomsPlant9Checked,
    this.veinClearingCMDSymptomsPlant9Checked,
    this.chloroticBlotchCMDSymptomsPlant9Checked,
    this.filiformsCMDSymptomsPlant9Checked,
    this.diebackCMDSymptomsPlant9Checked,
    this.cmdAdditionalNotesPlant9Controller,
    this.selectedCBSDLeafSymptomSeverityPlant9,
    this.selectCBSDLeafSymptomLocationPlant9,
    this.selectedCBSDStemSymptomSeverityPlant9,
    this.selectedCBSDRootSymptomSeverityPlant9,
    this.cbsdAdditionalNotesPlant9Controller,
    this.sbnPlant9Controller,
    this.msiPlant9Controller,
    this.imagePath9, // le chemin de l'image

    //Plant10
    this.plant10Name,
    this.selectedPlant10Cultivar,
    this.whiteflyCountChoicePlant10,
    this.tnawl1Plant10Controller,
    this.tnawl2Plant10Controller,
    this.tnawl3Plant10Controller,
    this.tnawl4Plant10Controller,
    this.tnawl5Plant10Controller,
    this.selectedCmdSymptomSeverityPlant10,
    this.selectedCmdInfectionSourcePlant10,
    this.selectedCmdLeafSymptomLocationPlant10,
    this.cmdSystemicityNISControllerPlant10,
    this.cmdSystemicityTNSControllerPlant10,
    this.mosaicCMDSymptomsPlant10Checked,
    this.leafDiscortionCMDSymptomsPlant10Checked,
    this.veinClearingCMDSymptomsPlant10Checked,
    this.chloroticBlotchCMDSymptomsPlant10Checked,
    this.filiformsCMDSymptomsPlant10Checked,
    this.diebackCMDSymptomsPlant10Checked,
    this.cmdAdditionalNotesPlant10Controller,
    this.selectedCBSDLeafSymptomSeverityPlant10,
    this.selectCBSDLeafSymptomLocationPlant10,
    this.selectedCBSDStemSymptomSeverityPlant10,
    this.selectedCBSDRootSymptomSeverityPlant10,
    this.cbsdAdditionalNotesPlant10Controller,
    this.sbnPlant10Controller,
    this.msiPlant10Controller,
    this.imagePath10, // le chemin de l'image

    //Plant11
    this.plant11Name,
    this.selectedPlant11Cultivar,
    this.whiteflyCountChoicePlant11,
    this.tnawl1Plant11Controller,
    this.tnawl2Plant11Controller,
    this.tnawl3Plant11Controller,
    this.tnawl4Plant11Controller,
    this.tnawl5Plant11Controller,
    this.selectedCmdSymptomSeverityPlant11,
    this.selectedCmdInfectionSourcePlant11,
    this.selectedCmdLeafSymptomLocationPlant11,
    this.cmdSystemicityNISControllerPlant11,
    this.cmdSystemicityTNSControllerPlant11,
    this.mosaicCMDSymptomsPlant11Checked,
    this.leafDiscortionCMDSymptomsPlant11Checked,
    this.veinClearingCMDSymptomsPlant11Checked,
    this.chloroticBlotchCMDSymptomsPlant11Checked,
    this.filiformsCMDSymptomsPlant11Checked,
    this.diebackCMDSymptomsPlant11Checked,
    this.cmdAdditionalNotesPlant11Controller,
    this.selectedCBSDLeafSymptomSeverityPlant11,
    this.selectCBSDLeafSymptomLocationPlant11,
    this.selectedCBSDStemSymptomSeverityPlant11,
    this.selectedCBSDRootSymptomSeverityPlant11,
    this.cbsdAdditionalNotesPlant11Controller,
    this.sbnPlant11Controller,
    this.msiPlant11Controller,
    this.imagePath11, // le chemin de l'image

    //Plant12
    this.plant12Name,
    this.selectedPlant12Cultivar,
    this.whiteflyCountChoicePlant12,
    this.tnawl1Plant12Controller,
    this.tnawl2Plant12Controller,
    this.tnawl3Plant12Controller,
    this.tnawl4Plant12Controller,
    this.tnawl5Plant12Controller,
    this.selectedCmdSymptomSeverityPlant12,
    this.selectedCmdInfectionSourcePlant12,
    this.selectedCmdLeafSymptomLocationPlant12,
    this.cmdSystemicityNISControllerPlant12,
    this.cmdSystemicityTNSControllerPlant12,
    this.mosaicCMDSymptomsPlant12Checked,
    this.leafDiscortionCMDSymptomsPlant12Checked,
    this.veinClearingCMDSymptomsPlant12Checked,
    this.chloroticBlotchCMDSymptomsPlant12Checked,
    this.filiformsCMDSymptomsPlant12Checked,
    this.diebackCMDSymptomsPlant12Checked,
    this.cmdAdditionalNotesPlant12Controller,
    this.selectedCBSDLeafSymptomSeverityPlant12,
    this.selectCBSDLeafSymptomLocationPlant12,
    this.selectedCBSDStemSymptomSeverityPlant12,
    this.selectedCBSDRootSymptomSeverityPlant12,
    this.cbsdAdditionalNotesPlant12Controller,
    this.sbnPlant12Controller,
    this.msiPlant12Controller,
    this.imagePath12, // le chemin de l'image

    //Plant13
    this.plant13Name,
    this.selectedPlant13Cultivar,
    this.whiteflyCountChoicePlant13,
    this.tnawl1Plant13Controller,
    this.tnawl2Plant13Controller,
    this.tnawl3Plant13Controller,
    this.tnawl4Plant13Controller,
    this.tnawl5Plant13Controller,
    this.selectedCmdSymptomSeverityPlant13,
    this.selectedCmdInfectionSourcePlant13,
    this.selectedCmdLeafSymptomLocationPlant13,
    this.cmdSystemicityNISControllerPlant13,
    this.cmdSystemicityTNSControllerPlant13,
    this.mosaicCMDSymptomsPlant13Checked,
    this.leafDiscortionCMDSymptomsPlant13Checked,
    this.veinClearingCMDSymptomsPlant13Checked,
    this.chloroticBlotchCMDSymptomsPlant13Checked,
    this.filiformsCMDSymptomsPlant13Checked,
    this.diebackCMDSymptomsPlant13Checked,
    this.cmdAdditionalNotesPlant13Controller,
    this.selectedCBSDLeafSymptomSeverityPlant13,
    this.selectCBSDLeafSymptomLocationPlant13,
    this.selectedCBSDStemSymptomSeverityPlant13,
    this.selectedCBSDRootSymptomSeverityPlant13,
    this.cbsdAdditionalNotesPlant13Controller,
    this.sbnPlant13Controller,
    this.msiPlant13Controller,
    this.imagePath13, // le chemin de l'image

    //Plant14
    this.plant14Name,
    this.selectedPlant14Cultivar,
    this.whiteflyCountChoicePlant14,
    this.tnawl1Plant14Controller,
    this.tnawl2Plant14Controller,
    this.tnawl3Plant14Controller,
    this.tnawl4Plant14Controller,
    this.tnawl5Plant14Controller,
    this.selectedCmdSymptomSeverityPlant14,
    this.selectedCmdInfectionSourcePlant14,
    this.selectedCmdLeafSymptomLocationPlant14,
    this.cmdSystemicityNISControllerPlant14,
    this.cmdSystemicityTNSControllerPlant14,
    this.mosaicCMDSymptomsPlant14Checked,
    this.leafDiscortionCMDSymptomsPlant14Checked,
    this.veinClearingCMDSymptomsPlant14Checked,
    this.chloroticBlotchCMDSymptomsPlant14Checked,
    this.filiformsCMDSymptomsPlant14Checked,
    this.diebackCMDSymptomsPlant14Checked,
    this.cmdAdditionalNotesPlant14Controller,
    this.selectedCBSDLeafSymptomSeverityPlant14,
    this.selectCBSDLeafSymptomLocationPlant14,
    this.selectedCBSDStemSymptomSeverityPlant14,
    this.selectedCBSDRootSymptomSeverityPlant14,
    this.cbsdAdditionalNotesPlant14Controller,
    this.sbnPlant14Controller,
    this.msiPlant14Controller,
    this.imagePath14, // le chemin de l'image

    //Plant15
    this.plant15Name,
    this.selectedPlant15Cultivar,
    this.whiteflyCountChoicePlant15,
    this.tnawl1Plant15Controller,
    this.tnawl2Plant15Controller,
    this.tnawl3Plant15Controller,
    this.tnawl4Plant15Controller,
    this.tnawl5Plant15Controller,
    this.selectedCmdSymptomSeverityPlant15,
    this.selectedCmdInfectionSourcePlant15,
    this.selectedCmdLeafSymptomLocationPlant15,
    this.cmdSystemicityNISControllerPlant15,
    this.cmdSystemicityTNSControllerPlant15,
    this.mosaicCMDSymptomsPlant15Checked,
    this.leafDiscortionCMDSymptomsPlant15Checked,
    this.veinClearingCMDSymptomsPlant15Checked,
    this.chloroticBlotchCMDSymptomsPlant15Checked,
    this.filiformsCMDSymptomsPlant15Checked,
    this.diebackCMDSymptomsPlant15Checked,
    this.cmdAdditionalNotesPlant15Controller,
    this.selectedCBSDLeafSymptomSeverityPlant15,
    this.selectCBSDLeafSymptomLocationPlant15,
    this.selectedCBSDStemSymptomSeverityPlant15,
    this.selectedCBSDRootSymptomSeverityPlant15,
    this.cbsdAdditionalNotesPlant15Controller,
    this.sbnPlant15Controller,
    this.msiPlant15Controller,
    this.imagePath15, // le chemin de l'image

    //Plant16
    this.plant16Name,
    this.selectedPlant16Cultivar,
    this.whiteflyCountChoicePlant16,
    this.tnawl1Plant16Controller,
    this.tnawl2Plant16Controller,
    this.tnawl3Plant16Controller,
    this.tnawl4Plant16Controller,
    this.tnawl5Plant16Controller,
    this.selectedCmdSymptomSeverityPlant16,
    this.selectedCmdInfectionSourcePlant16,
    this.selectedCmdLeafSymptomLocationPlant16,
    this.cmdSystemicityNISControllerPlant16,
    this.cmdSystemicityTNSControllerPlant16,
    this.mosaicCMDSymptomsPlant16Checked,
    this.leafDiscortionCMDSymptomsPlant16Checked,
    this.veinClearingCMDSymptomsPlant16Checked,
    this.chloroticBlotchCMDSymptomsPlant16Checked,
    this.filiformsCMDSymptomsPlant16Checked,
    this.diebackCMDSymptomsPlant16Checked,
    this.cmdAdditionalNotesPlant16Controller,
    this.selectedCBSDLeafSymptomSeverityPlant16,
    this.selectCBSDLeafSymptomLocationPlant16,
    this.selectedCBSDStemSymptomSeverityPlant16,
    this.selectedCBSDRootSymptomSeverityPlant16,
    this.cbsdAdditionalNotesPlant16Controller,
    this.sbnPlant16Controller,
    this.msiPlant16Controller,
    this.imagePath16, // le chemin de l'image

    //Plant17
    this.plant17Name,
    this.selectedPlant17Cultivar,
    this.whiteflyCountChoicePlant17,
    this.tnawl1Plant17Controller,
    this.tnawl2Plant17Controller,
    this.tnawl3Plant17Controller,
    this.tnawl4Plant17Controller,
    this.tnawl5Plant17Controller,
    this.selectedCmdSymptomSeverityPlant17,
    this.selectedCmdInfectionSourcePlant17,
    this.selectedCmdLeafSymptomLocationPlant17,
    this.cmdSystemicityNISControllerPlant17,
    this.cmdSystemicityTNSControllerPlant17,
    this.mosaicCMDSymptomsPlant17Checked,
    this.leafDiscortionCMDSymptomsPlant17Checked,
    this.veinClearingCMDSymptomsPlant17Checked,
    this.chloroticBlotchCMDSymptomsPlant17Checked,
    this.filiformsCMDSymptomsPlant17Checked,
    this.diebackCMDSymptomsPlant17Checked,
    this.cmdAdditionalNotesPlant17Controller,
    this.selectedCBSDLeafSymptomSeverityPlant17,
    this.selectCBSDLeafSymptomLocationPlant17,
    this.selectedCBSDStemSymptomSeverityPlant17,
    this.selectedCBSDRootSymptomSeverityPlant17,
    this.cbsdAdditionalNotesPlant17Controller,
    this.sbnPlant17Controller,
    this.msiPlant17Controller,
    this.imagePath17, // le chemin de l'image

    //Plant18
    this.plant18Name,
    this.selectedPlant18Cultivar,
    this.whiteflyCountChoicePlant18,
    this.tnawl1Plant18Controller,
    this.tnawl2Plant18Controller,
    this.tnawl3Plant18Controller,
    this.tnawl4Plant18Controller,
    this.tnawl5Plant18Controller,
    this.selectedCmdSymptomSeverityPlant18,
    this.selectedCmdInfectionSourcePlant18,
    this.selectedCmdLeafSymptomLocationPlant18,
    this.cmdSystemicityNISControllerPlant18,
    this.cmdSystemicityTNSControllerPlant18,
    this.mosaicCMDSymptomsPlant18Checked,
    this.leafDiscortionCMDSymptomsPlant18Checked,
    this.veinClearingCMDSymptomsPlant18Checked,
    this.chloroticBlotchCMDSymptomsPlant18Checked,
    this.filiformsCMDSymptomsPlant18Checked,
    this.diebackCMDSymptomsPlant18Checked,
    this.cmdAdditionalNotesPlant18Controller,
    this.selectedCBSDLeafSymptomSeverityPlant18,
    this.selectCBSDLeafSymptomLocationPlant18,
    this.selectedCBSDStemSymptomSeverityPlant18,
    this.selectedCBSDRootSymptomSeverityPlant18,
    this.cbsdAdditionalNotesPlant18Controller,
    this.sbnPlant18Controller,
    this.msiPlant18Controller,
    this.imagePath18, // le chemin de l'image

    //Plant19
    this.plant19Name,
    this.selectedPlant19Cultivar,
    this.whiteflyCountChoicePlant19,
    this.tnawl1Plant19Controller,
    this.tnawl2Plant19Controller,
    this.tnawl3Plant19Controller,
    this.tnawl4Plant19Controller,
    this.tnawl5Plant19Controller,
    this.selectedCmdSymptomSeverityPlant19,
    this.selectedCmdInfectionSourcePlant19,
    this.selectedCmdLeafSymptomLocationPlant19,
    this.cmdSystemicityNISControllerPlant19,
    this.cmdSystemicityTNSControllerPlant19,
    this.mosaicCMDSymptomsPlant19Checked,
    this.leafDiscortionCMDSymptomsPlant19Checked,
    this.veinClearingCMDSymptomsPlant19Checked,
    this.chloroticBlotchCMDSymptomsPlant19Checked,
    this.filiformsCMDSymptomsPlant19Checked,
    this.diebackCMDSymptomsPlant19Checked,
    this.cmdAdditionalNotesPlant19Controller,
    this.selectedCBSDLeafSymptomSeverityPlant19,
    this.selectCBSDLeafSymptomLocationPlant19,
    this.selectedCBSDStemSymptomSeverityPlant19,
    this.selectedCBSDRootSymptomSeverityPlant19,
    this.cbsdAdditionalNotesPlant19Controller,
    this.sbnPlant19Controller,
    this.msiPlant19Controller,
    this.imagePath19, // le chemin de l'image

    //Plant20
    this.plant20Name,
    this.selectedPlant20Cultivar,
    this.whiteflyCountChoicePlant20,
    this.tnawl1Plant20Controller,
    this.tnawl2Plant20Controller,
    this.tnawl3Plant20Controller,
    this.tnawl4Plant20Controller,
    this.tnawl5Plant20Controller,
    this.selectedCmdSymptomSeverityPlant20,
    this.selectedCmdInfectionSourcePlant20,
    this.selectedCmdLeafSymptomLocationPlant20,
    this.cmdSystemicityNISControllerPlant20,
    this.cmdSystemicityTNSControllerPlant20,
    this.mosaicCMDSymptomsPlant20Checked,
    this.leafDiscortionCMDSymptomsPlant20Checked,
    this.veinClearingCMDSymptomsPlant20Checked,
    this.chloroticBlotchCMDSymptomsPlant20Checked,
    this.filiformsCMDSymptomsPlant20Checked,
    this.diebackCMDSymptomsPlant20Checked,
    this.cmdAdditionalNotesPlant20Controller,
    this.selectedCBSDLeafSymptomSeverityPlant20,
    this.selectCBSDLeafSymptomLocationPlant20,
    this.selectedCBSDStemSymptomSeverityPlant20,
    this.selectedCBSDRootSymptomSeverityPlant20,
    this.cbsdAdditionalNotesPlant20Controller,
    this.sbnPlant20Controller,
    this.msiPlant20Controller,
    this.imagePath20, // le chemin de l'image

    //Plant21
    this.plant21Name,
    this.selectedPlant21Cultivar,
    this.whiteflyCountChoicePlant21,
    this.tnawl1Plant21Controller,
    this.tnawl2Plant21Controller,
    this.tnawl3Plant21Controller,
    this.tnawl4Plant21Controller,
    this.tnawl5Plant21Controller,
    this.selectedCmdSymptomSeverityPlant21,
    this.selectedCmdInfectionSourcePlant21,
    this.selectedCmdLeafSymptomLocationPlant21,
    this.cmdSystemicityNISControllerPlant21,
    this.cmdSystemicityTNSControllerPlant21,
    this.mosaicCMDSymptomsPlant21Checked,
    this.leafDiscortionCMDSymptomsPlant21Checked,
    this.veinClearingCMDSymptomsPlant21Checked,
    this.chloroticBlotchCMDSymptomsPlant21Checked,
    this.filiformsCMDSymptomsPlant21Checked,
    this.diebackCMDSymptomsPlant21Checked,
    this.cmdAdditionalNotesPlant21Controller,
    this.selectedCBSDLeafSymptomSeverityPlant21,
    this.selectCBSDLeafSymptomLocationPlant21,
    this.selectedCBSDStemSymptomSeverityPlant21,
    this.selectedCBSDRootSymptomSeverityPlant21,
    this.cbsdAdditionalNotesPlant21Controller,
    this.sbnPlant21Controller,
    this.msiPlant21Controller,
    this.imagePath21, // le chemin de l'image

    //Plant22
    this.plant22Name,
    this.selectedPlant22Cultivar,
    this.whiteflyCountChoicePlant22,
    this.tnawl1Plant22Controller,
    this.tnawl2Plant22Controller,
    this.tnawl3Plant22Controller,
    this.tnawl4Plant22Controller,
    this.tnawl5Plant22Controller,
    this.selectedCmdSymptomSeverityPlant22,
    this.selectedCmdInfectionSourcePlant22,
    this.selectedCmdLeafSymptomLocationPlant22,
    this.cmdSystemicityNISControllerPlant22,
    this.cmdSystemicityTNSControllerPlant22,
    this.mosaicCMDSymptomsPlant22Checked,
    this.leafDiscortionCMDSymptomsPlant22Checked,
    this.veinClearingCMDSymptomsPlant22Checked,
    this.chloroticBlotchCMDSymptomsPlant22Checked,
    this.filiformsCMDSymptomsPlant22Checked,
    this.diebackCMDSymptomsPlant22Checked,
    this.cmdAdditionalNotesPlant22Controller,
    this.selectedCBSDLeafSymptomSeverityPlant22,
    this.selectCBSDLeafSymptomLocationPlant22,
    this.selectedCBSDStemSymptomSeverityPlant22,
    this.selectedCBSDRootSymptomSeverityPlant22,
    this.cbsdAdditionalNotesPlant22Controller,
    this.sbnPlant22Controller,
    this.msiPlant22Controller,
    this.imagePath22, // le chemin de l'image

    //Plant23
    this.plant23Name,
    this.selectedPlant23Cultivar,
    this.whiteflyCountChoicePlant23,
    this.tnawl1Plant23Controller,
    this.tnawl2Plant23Controller,
    this.tnawl3Plant23Controller,
    this.tnawl4Plant23Controller,
    this.tnawl5Plant23Controller,
    this.selectedCmdSymptomSeverityPlant23,
    this.selectedCmdInfectionSourcePlant23,
    this.selectedCmdLeafSymptomLocationPlant23,
    this.cmdSystemicityNISControllerPlant23,
    this.cmdSystemicityTNSControllerPlant23,
    this.mosaicCMDSymptomsPlant23Checked,
    this.leafDiscortionCMDSymptomsPlant23Checked,
    this.veinClearingCMDSymptomsPlant23Checked,
    this.chloroticBlotchCMDSymptomsPlant23Checked,
    this.filiformsCMDSymptomsPlant23Checked,
    this.diebackCMDSymptomsPlant23Checked,
    this.cmdAdditionalNotesPlant23Controller,
    this.selectedCBSDLeafSymptomSeverityPlant23,
    this.selectCBSDLeafSymptomLocationPlant23,
    this.selectedCBSDStemSymptomSeverityPlant23,
    this.selectedCBSDRootSymptomSeverityPlant23,
    this.cbsdAdditionalNotesPlant23Controller,
    this.sbnPlant23Controller,
    this.msiPlant23Controller,
    this.imagePath23, // le chemin de l'image

    //Plant24
    this.plant24Name,
    this.selectedPlant24Cultivar,
    this.whiteflyCountChoicePlant24,
    this.tnawl1Plant24Controller,
    this.tnawl2Plant24Controller,
    this.tnawl3Plant24Controller,
    this.tnawl4Plant24Controller,
    this.tnawl5Plant24Controller,
    this.selectedCmdSymptomSeverityPlant24,
    this.selectedCmdInfectionSourcePlant24,
    this.selectedCmdLeafSymptomLocationPlant24,
    this.cmdSystemicityNISControllerPlant24,
    this.cmdSystemicityTNSControllerPlant24,
    this.mosaicCMDSymptomsPlant24Checked,
    this.leafDiscortionCMDSymptomsPlant24Checked,
    this.veinClearingCMDSymptomsPlant24Checked,
    this.chloroticBlotchCMDSymptomsPlant24Checked,
    this.filiformsCMDSymptomsPlant24Checked,
    this.diebackCMDSymptomsPlant24Checked,
    this.cmdAdditionalNotesPlant24Controller,
    this.selectedCBSDLeafSymptomSeverityPlant24,
    this.selectCBSDLeafSymptomLocationPlant24,
    this.selectedCBSDStemSymptomSeverityPlant24,
    this.selectedCBSDRootSymptomSeverityPlant24,
    this.cbsdAdditionalNotesPlant24Controller,
    this.sbnPlant24Controller,
    this.msiPlant24Controller,
    this.imagePath24, // le chemin de l'image

    //Plant25
    this.plant25Name,
    this.selectedPlant25Cultivar,
    this.whiteflyCountChoicePlant25,
    this.tnawl1Plant25Controller,
    this.tnawl2Plant25Controller,
    this.tnawl3Plant25Controller,
    this.tnawl4Plant25Controller,
    this.tnawl5Plant25Controller,
    this.selectedCmdSymptomSeverityPlant25,
    this.selectedCmdInfectionSourcePlant25,
    this.selectedCmdLeafSymptomLocationPlant25,
    this.cmdSystemicityNISControllerPlant25,
    this.cmdSystemicityTNSControllerPlant25,
    this.mosaicCMDSymptomsPlant25Checked,
    this.leafDiscortionCMDSymptomsPlant25Checked,
    this.veinClearingCMDSymptomsPlant25Checked,
    this.chloroticBlotchCMDSymptomsPlant25Checked,
    this.filiformsCMDSymptomsPlant25Checked,
    this.diebackCMDSymptomsPlant25Checked,
    this.cmdAdditionalNotesPlant25Controller,
    this.selectedCBSDLeafSymptomSeverityPlant25,
    this.selectCBSDLeafSymptomLocationPlant25,
    this.selectedCBSDStemSymptomSeverityPlant25,
    this.selectedCBSDRootSymptomSeverityPlant25,
    this.cbsdAdditionalNotesPlant25Controller,
    this.sbnPlant25Controller,
    this.msiPlant25Controller,
    this.imagePath25, // le chemin de l'image

    //Plant26
    this.plant26Name,
    this.selectedPlant26Cultivar,
    this.whiteflyCountChoicePlant26,
    this.tnawl1Plant26Controller,
    this.tnawl2Plant26Controller,
    this.tnawl3Plant26Controller,
    this.tnawl4Plant26Controller,
    this.tnawl5Plant26Controller,
    this.selectedCmdSymptomSeverityPlant26,
    this.selectedCmdInfectionSourcePlant26,
    this.selectedCmdLeafSymptomLocationPlant26,
    this.cmdSystemicityNISControllerPlant26,
    this.cmdSystemicityTNSControllerPlant26,
    this.mosaicCMDSymptomsPlant26Checked,
    this.leafDiscortionCMDSymptomsPlant26Checked,
    this.veinClearingCMDSymptomsPlant26Checked,
    this.chloroticBlotchCMDSymptomsPlant26Checked,
    this.filiformsCMDSymptomsPlant26Checked,
    this.diebackCMDSymptomsPlant26Checked,
    this.cmdAdditionalNotesPlant26Controller,
    this.selectedCBSDLeafSymptomSeverityPlant26,
    this.selectCBSDLeafSymptomLocationPlant26,
    this.selectedCBSDStemSymptomSeverityPlant26,
    this.selectedCBSDRootSymptomSeverityPlant26,
    this.cbsdAdditionalNotesPlant26Controller,
    this.sbnPlant26Controller,
    this.msiPlant26Controller,
    this.imagePath26, // le chemin de l'image

    //Plant27
    this.plant27Name,
    this.selectedPlant27Cultivar,
    this.whiteflyCountChoicePlant27,
    this.tnawl1Plant27Controller,
    this.tnawl2Plant27Controller,
    this.tnawl3Plant27Controller,
    this.tnawl4Plant27Controller,
    this.tnawl5Plant27Controller,
    this.selectedCmdSymptomSeverityPlant27,
    this.selectedCmdInfectionSourcePlant27,
    this.selectedCmdLeafSymptomLocationPlant27,
    this.cmdSystemicityNISControllerPlant27,
    this.cmdSystemicityTNSControllerPlant27,
    this.mosaicCMDSymptomsPlant27Checked,
    this.leafDiscortionCMDSymptomsPlant27Checked,
    this.veinClearingCMDSymptomsPlant27Checked,
    this.chloroticBlotchCMDSymptomsPlant27Checked,
    this.filiformsCMDSymptomsPlant27Checked,
    this.diebackCMDSymptomsPlant27Checked,
    this.cmdAdditionalNotesPlant27Controller,
    this.selectedCBSDLeafSymptomSeverityPlant27,
    this.selectCBSDLeafSymptomLocationPlant27,
    this.selectedCBSDStemSymptomSeverityPlant27,
    this.selectedCBSDRootSymptomSeverityPlant27,
    this.cbsdAdditionalNotesPlant27Controller,
    this.sbnPlant27Controller,
    this.msiPlant27Controller,
    this.imagePath27, // le chemin de l'image

    //Plant28
    this.plant28Name,
    this.selectedPlant28Cultivar,
    this.whiteflyCountChoicePlant28,
    this.tnawl1Plant28Controller,
    this.tnawl2Plant28Controller,
    this.tnawl3Plant28Controller,
    this.tnawl4Plant28Controller,
    this.tnawl5Plant28Controller,
    this.selectedCmdSymptomSeverityPlant28,
    this.selectedCmdInfectionSourcePlant28,
    this.selectedCmdLeafSymptomLocationPlant28,
    this.cmdSystemicityNISControllerPlant28,
    this.cmdSystemicityTNSControllerPlant28,
    this.mosaicCMDSymptomsPlant28Checked,
    this.leafDiscortionCMDSymptomsPlant28Checked,
    this.veinClearingCMDSymptomsPlant28Checked,
    this.chloroticBlotchCMDSymptomsPlant28Checked,
    this.filiformsCMDSymptomsPlant28Checked,
    this.diebackCMDSymptomsPlant28Checked,
    this.cmdAdditionalNotesPlant28Controller,
    this.selectedCBSDLeafSymptomSeverityPlant28,
    this.selectCBSDLeafSymptomLocationPlant28,
    this.selectedCBSDStemSymptomSeverityPlant28,
    this.selectedCBSDRootSymptomSeverityPlant28,
    this.cbsdAdditionalNotesPlant28Controller,
    this.sbnPlant28Controller,
    this.msiPlant28Controller,
    this.imagePath28, // le chemin de l'image

    //Plant29
    this.plant29Name,
    this.selectedPlant29Cultivar,
    this.whiteflyCountChoicePlant29,
    this.tnawl1Plant29Controller,
    this.tnawl2Plant29Controller,
    this.tnawl3Plant29Controller,
    this.tnawl4Plant29Controller,
    this.tnawl5Plant29Controller,
    this.selectedCmdSymptomSeverityPlant29,
    this.selectedCmdInfectionSourcePlant29,
    this.selectedCmdLeafSymptomLocationPlant29,
    this.cmdSystemicityNISControllerPlant29,
    this.cmdSystemicityTNSControllerPlant29,
    this.mosaicCMDSymptomsPlant29Checked,
    this.leafDiscortionCMDSymptomsPlant29Checked,
    this.veinClearingCMDSymptomsPlant29Checked,
    this.chloroticBlotchCMDSymptomsPlant29Checked,
    this.filiformsCMDSymptomsPlant29Checked,
    this.diebackCMDSymptomsPlant29Checked,
    this.cmdAdditionalNotesPlant29Controller,
    this.selectedCBSDLeafSymptomSeverityPlant29,
    this.selectCBSDLeafSymptomLocationPlant29,
    this.selectedCBSDStemSymptomSeverityPlant29,
    this.selectedCBSDRootSymptomSeverityPlant29,
    this.cbsdAdditionalNotesPlant29Controller,
    this.sbnPlant29Controller,
    this.msiPlant29Controller,
    this.imagePath29, // le chemin de l'image

    //Plant30
    this.plant30Name,
    this.selectedPlant30Cultivar,
    this.whiteflyCountChoicePlant30,
    this.tnawl1Plant30Controller,
    this.tnawl2Plant30Controller,
    this.tnawl3Plant30Controller,
    this.tnawl4Plant30Controller,
    this.tnawl5Plant30Controller,
    this.selectedCmdSymptomSeverityPlant30,
    this.selectedCmdInfectionSourcePlant30,
    this.selectedCmdLeafSymptomLocationPlant30,
    this.cmdSystemicityNISControllerPlant30,
    this.cmdSystemicityTNSControllerPlant30,
    this.mosaicCMDSymptomsPlant30Checked,
    this.leafDiscortionCMDSymptomsPlant30Checked,
    this.veinClearingCMDSymptomsPlant30Checked,
    this.chloroticBlotchCMDSymptomsPlant30Checked,
    this.filiformsCMDSymptomsPlant30Checked,
    this.diebackCMDSymptomsPlant30Checked,
    this.cmdAdditionalNotesPlant30Controller,
    this.selectedCBSDLeafSymptomSeverityPlant30,
    this.selectCBSDLeafSymptomLocationPlant30,
    this.selectedCBSDStemSymptomSeverityPlant30,
    this.selectedCBSDRootSymptomSeverityPlant30,
    this.cbsdAdditionalNotesPlant30Controller,
    this.sbnPlant30Controller,
    this.msiPlant30Controller,
    this.imagePath30, // le chemin de l'image

    required this.crop_id,
    required this.disease_id,
  });

  // Convertir un SurveyModel en Map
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
      'fnController': fnController,
      'formattedDatePage1': formattedDatePage1,
      'formattedTime': formattedTime,
      'scController': scController,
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
      'falGPSController': falGPSController,
      'dtslfsController': dtslfsController,
      'ncfpslfsController': ncfpslfsController,
      'cropAgeController': cropAgeController,
      'dCulController': dCulController,
      'sdCulController': sdCulController,
      'thdCulController': thdCulController,
      'novController': novController,
      'afsController': afsController,
      'selectedFieldAreaUnit': selectedFieldAreaUnit,
      'selectedFieldPlantingType': selectedFieldPlantingType,
      'ninterfieldController': ninterfieldController,
      'imageFarmPath': imageFarmPath, // le chemin de l'image de la ferme
      //Plant1
      'plant1Name': plant1Name,
      'selectedPlant1Cultivar': selectedPlant1Cultivar,
      'whiteflyCountChoicePlant1': whiteflyCountChoicePlant1,
      'tnawl1Plant1Controller': tnawl1Plant1Controller,
      'tnawl2Plant1Controller': tnawl2Plant1Controller,
      'tnawl3Plant1Controller': tnawl3Plant1Controller,
      'tnawl4Plant1Controller': tnawl4Plant1Controller,
      'tnawl5Plant1Controller': tnawl5Plant1Controller,
      'selectedCmdSymptomSeverityPlant1': selectedCmdSymptomSeverityPlant1,
      'selectedCmdInfectionSourcePlant1': selectedCmdInfectionSourcePlant1,
      'selectedCmdLeafSymptomLocationPlant1':
          selectedCmdLeafSymptomLocationPlant1,
      'cmdSystemicityNISControllerPlant1': cmdSystemicityNISControllerPlant1,
      'cmdSystemicityTNSControllerPlant1': cmdSystemicityTNSControllerPlant1,
      'mosaicCMDSymptomsPlant1Checked': mosaicCMDSymptomsPlant1Checked ?? false,
      'leafDiscortionCMDSymptomsPlant1Checked':
          leafDiscortionCMDSymptomsPlant1Checked ?? false,
      'veinClearingCMDSymptomsPlant1Checked':
          veinClearingCMDSymptomsPlant1Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant1Checked':
          chloroticBlotchCMDSymptomsPlant1Checked ?? false,
      'filiformsCMDSymptomsPlant1Checked':
          filiformsCMDSymptomsPlant1Checked ?? false,
      'diebackCMDSymptomsPlant1Checked':
          diebackCMDSymptomsPlant1Checked ?? false,
      'cmdAdditionalNotesPlant1Controller':
          cmdAdditionalNotesPlant1Controller ?? '',
      'selectedCBSDLeafSymptomSeverityPlant1':
          selectedCBSDLeafSymptomSeverityPlant1,
      'selectCBSDLeafSymptomLocationPlant1':
          selectCBSDLeafSymptomLocationPlant1,
      'selectedCBSDStemSymptomSeverityPlant1':
          selectedCBSDStemSymptomSeverityPlant1,
      'selectedCBSDRootSymptomSeverityPlant1':
          selectedCBSDRootSymptomSeverityPlant1,
      'cbsdAdditionalNotesPlant1Controller':
          cbsdAdditionalNotesPlant1Controller,
      'sbnPlant1Controller': sbnPlant1Controller,
      'msiPlant1Controller': msiPlant1Controller,
      'imagePath1': imagePath1, // le chemin de l'image

      //Plant2
      'plant2Name': plant2Name,
      'selectedPlant2Cultivar': selectedPlant2Cultivar,
      'whiteflyCountChoicePlant2': whiteflyCountChoicePlant2,
      'tnawl1Plant2Controller': tnawl1Plant2Controller,
      'tnawl2Plant2Controller': tnawl2Plant2Controller,
      'tnawl3Plant2Controller': tnawl3Plant2Controller,
      'tnawl4Plant2Controller': tnawl4Plant2Controller,
      'tnawl5Plant2Controller': tnawl5Plant2Controller,
      'selectedCmdSymptomSeverityPlant2': selectedCmdSymptomSeverityPlant2,
      'selectedCmdInfectionSourcePlant2': selectedCmdInfectionSourcePlant2,
      'selectedCmdLeafSymptomLocationPlant2':
          selectedCmdLeafSymptomLocationPlant2,
      'cmdSystemicityNISControllerPlant2': cmdSystemicityNISControllerPlant2,
      'cmdSystemicityTNSControllerPlant2': cmdSystemicityTNSControllerPlant2,
      'mosaicCMDSymptomsPlant2Checked': mosaicCMDSymptomsPlant2Checked ?? false,
      'leafDiscortionCMDSymptomsPlant2Checked':
          leafDiscortionCMDSymptomsPlant2Checked ?? false,
      'veinClearingCMDSymptomsPlant2Checked':
          veinClearingCMDSymptomsPlant2Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant2Checked':
          chloroticBlotchCMDSymptomsPlant2Checked ?? false,
      'filiformsCMDSymptomsPlant2Checked':
          filiformsCMDSymptomsPlant2Checked ?? false,
      'diebackCMDSymptomsPlant2Checked':
          diebackCMDSymptomsPlant2Checked ?? false,
      'cmdAdditionalNotesPlant2Controller': cmdAdditionalNotesPlant2Controller,
      'selectedCBSDLeafSymptomSeverityPlant2':
          selectedCBSDLeafSymptomSeverityPlant2,
      'selectCBSDLeafSymptomLocationPlant2':
          selectCBSDLeafSymptomLocationPlant2,
      'selectedCBSDStemSymptomSeverityPlant2':
          selectedCBSDStemSymptomSeverityPlant2,
      'selectedCBSDRootSymptomSeverityPlant2':
          selectedCBSDRootSymptomSeverityPlant2,
      'cbsdAdditionalNotesPlant2Controller':
          cbsdAdditionalNotesPlant2Controller,
      'sbnPlant2Controller': sbnPlant2Controller,
      'msiPlant2Controller': msiPlant2Controller,
      'imagePath2': imagePath2, // le chemin de l'image

      //Plant3
      'plant3Name': plant3Name,
      'selectedPlant3Cultivar': selectedPlant3Cultivar,
      'whiteflyCountChoicePlant3': whiteflyCountChoicePlant3,
      'tnawl1Plant3Controller': tnawl1Plant3Controller,
      'tnawl2Plant3Controller': tnawl2Plant3Controller,
      'tnawl3Plant3Controller': tnawl3Plant3Controller,
      'tnawl4Plant3Controller': tnawl4Plant3Controller,
      'tnawl5Plant3Controller': tnawl5Plant3Controller,
      'selectedCmdSymptomSeverityPlant3': selectedCmdSymptomSeverityPlant3,
      'selectedCmdInfectionSourcePlant3': selectedCmdInfectionSourcePlant3,
      'selectedCmdLeafSymptomLocationPlant3':
          selectedCmdLeafSymptomLocationPlant3,
      'cmdSystemicityNISControllerPlant3': cmdSystemicityNISControllerPlant3,
      'cmdSystemicityTNSControllerPlant3': cmdSystemicityTNSControllerPlant3,
      'mosaicCMDSymptomsPlant3Checked': mosaicCMDSymptomsPlant3Checked ?? false,
      'leafDiscortionCMDSymptomsPlant3Checked':
          leafDiscortionCMDSymptomsPlant3Checked ?? false,
      'veinClearingCMDSymptomsPlant3Checked':
          veinClearingCMDSymptomsPlant3Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant3Checked':
          chloroticBlotchCMDSymptomsPlant3Checked ?? false,
      'filiformsCMDSymptomsPlant3Checked':
          filiformsCMDSymptomsPlant3Checked ?? false,
      'diebackCMDSymptomsPlant3Checked':
          diebackCMDSymptomsPlant3Checked ?? false,
      'cmdAdditionalNotesPlant3Controller': cmdAdditionalNotesPlant3Controller,
      'selectedCBSDLeafSymptomSeverityPlant3':
          selectedCBSDLeafSymptomSeverityPlant3,
      'selectCBSDLeafSymptomLocationPlant3':
          selectCBSDLeafSymptomLocationPlant3,
      'selectedCBSDStemSymptomSeverityPlant3':
          selectedCBSDStemSymptomSeverityPlant3,
      'selectedCBSDRootSymptomSeverityPlant3':
          selectedCBSDRootSymptomSeverityPlant3,
      'cbsdAdditionalNotesPlant3Controller':
          cbsdAdditionalNotesPlant3Controller,
      'sbnPlant3Controller': sbnPlant3Controller,
      'msiPlant3Controller': msiPlant3Controller,
      'imagePath3': imagePath3, // le chemin de l'image

      //Plant4
      'plant4Name': plant4Name,
      'selectedPlant4Cultivar': selectedPlant4Cultivar,
      'whiteflyCountChoicePlant4': whiteflyCountChoicePlant4,
      'tnawl1Plant4Controller': tnawl1Plant4Controller,
      'tnawl2Plant4Controller': tnawl2Plant4Controller,
      'tnawl3Plant4Controller': tnawl3Plant4Controller,
      'tnawl4Plant4Controller': tnawl4Plant4Controller,
      'tnawl5Plant4Controller': tnawl5Plant4Controller,
      'selectedCmdSymptomSeverityPlant4': selectedCmdSymptomSeverityPlant4,
      'selectedCmdInfectionSourcePlant4': selectedCmdInfectionSourcePlant4,
      'selectedCmdLeafSymptomLocationPlant4':
          selectedCmdLeafSymptomLocationPlant4,
      'cmdSystemicityNISControllerPlant4': cmdSystemicityNISControllerPlant4,
      'cmdSystemicityTNSControllerPlant4': cmdSystemicityTNSControllerPlant4,
      'mosaicCMDSymptomsPlant4Checked': mosaicCMDSymptomsPlant4Checked ?? false,
      'leafDiscortionCMDSymptomsPlant4Checked':
          leafDiscortionCMDSymptomsPlant4Checked ?? false,
      'veinClearingCMDSymptomsPlant4Checked':
          veinClearingCMDSymptomsPlant4Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant4Checked':
          chloroticBlotchCMDSymptomsPlant4Checked ?? false,
      'filiformsCMDSymptomsPlant4Checked':
          filiformsCMDSymptomsPlant4Checked ?? false,
      'diebackCMDSymptomsPlant4Checked':
          diebackCMDSymptomsPlant4Checked ?? false,
      'cmdAdditionalNotesPlant4Controller': cmdAdditionalNotesPlant4Controller,
      'selectedCBSDLeafSymptomSeverityPlant4':
          selectedCBSDLeafSymptomSeverityPlant4,
      'selectCBSDLeafSymptomLocationPlant4':
          selectCBSDLeafSymptomLocationPlant4,
      'selectedCBSDStemSymptomSeverityPlant4':
          selectedCBSDStemSymptomSeverityPlant4,
      'selectedCBSDRootSymptomSeverityPlant4':
          selectedCBSDRootSymptomSeverityPlant4,
      'cbsdAdditionalNotesPlant4Controller':
          cbsdAdditionalNotesPlant4Controller,
      'sbnPlant4Controller': sbnPlant4Controller,
      'msiPlant4Controller': msiPlant4Controller,
      'imagePath4': imagePath4, // le chemin de l'image

      //Plant5
      'plant5Name': plant5Name,
      'selectedPlant5Cultivar': selectedPlant5Cultivar,
      'whiteflyCountChoicePlant5': whiteflyCountChoicePlant5,
      'tnawl1Plant5Controller': tnawl1Plant5Controller,
      'tnawl2Plant5Controller': tnawl2Plant5Controller,
      'tnawl3Plant5Controller': tnawl3Plant5Controller,
      'tnawl4Plant5Controller': tnawl4Plant5Controller,
      'tnawl5Plant5Controller': tnawl5Plant5Controller,
      'selectedCmdSymptomSeverityPlant5': selectedCmdSymptomSeverityPlant5,
      'selectedCmdInfectionSourcePlant5': selectedCmdInfectionSourcePlant5,
      'selectedCmdLeafSymptomLocationPlant5':
          selectedCmdLeafSymptomLocationPlant5,
      'cmdSystemicityNISControllerPlant5': cmdSystemicityNISControllerPlant5,
      'cmdSystemicityTNSControllerPlant5': cmdSystemicityTNSControllerPlant5,
      'mosaicCMDSymptomsPlant5Checked': mosaicCMDSymptomsPlant5Checked ?? false,
      'leafDiscortionCMDSymptomsPlant5Checked':
          leafDiscortionCMDSymptomsPlant5Checked ?? false,
      'veinClearingCMDSymptomsPlant5Checked':
          veinClearingCMDSymptomsPlant5Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant5Checked':
          chloroticBlotchCMDSymptomsPlant5Checked ?? false,
      'filiformsCMDSymptomsPlant5Checked':
          filiformsCMDSymptomsPlant5Checked ?? false,
      'diebackCMDSymptomsPlant5Checked':
          diebackCMDSymptomsPlant5Checked ?? false,
      'cmdAdditionalNotesPlant5Controller': cmdAdditionalNotesPlant5Controller,
      'selectedCBSDLeafSymptomSeverityPlant5':
          selectedCBSDLeafSymptomSeverityPlant5,
      'selectCBSDLeafSymptomLocationPlant5':
          selectCBSDLeafSymptomLocationPlant5,
      'selectedCBSDStemSymptomSeverityPlant5':
          selectedCBSDStemSymptomSeverityPlant5,
      'selectedCBSDRootSymptomSeverityPlant5':
          selectedCBSDRootSymptomSeverityPlant5,
      'cbsdAdditionalNotesPlant5Controller':
          cbsdAdditionalNotesPlant5Controller,
      'sbnPlant5Controller': sbnPlant5Controller,
      'msiPlant5Controller': msiPlant5Controller,
      'imagePath5': imagePath5, // le chemin de l'image

      //Plant6
      'plant6Name': plant6Name,
      'selectedPlant6Cultivar': selectedPlant6Cultivar,
      'whiteflyCountChoicePlant6': whiteflyCountChoicePlant6,
      'tnawl1Plant6Controller': tnawl1Plant6Controller,
      'tnawl2Plant6Controller': tnawl2Plant6Controller,
      'tnawl3Plant6Controller': tnawl3Plant6Controller,
      'tnawl4Plant6Controller': tnawl4Plant6Controller,
      'tnawl5Plant6Controller': tnawl5Plant6Controller,
      'selectedCmdSymptomSeverityPlant6': selectedCmdSymptomSeverityPlant6,
      'selectedCmdInfectionSourcePlant6': selectedCmdInfectionSourcePlant6,
      'selectedCmdLeafSymptomLocationPlant6':
          selectedCmdLeafSymptomLocationPlant6,
      'cmdSystemicityNISControllerPlant6': cmdSystemicityNISControllerPlant6,
      'cmdSystemicityTNSControllerPlant6': cmdSystemicityTNSControllerPlant6,
      'mosaicCMDSymptomsPlant6Checked': mosaicCMDSymptomsPlant6Checked ?? false,
      'leafDiscortionCMDSymptomsPlant6Checked':
          leafDiscortionCMDSymptomsPlant6Checked ?? false,
      'veinClearingCMDSymptomsPlant6Checked':
          veinClearingCMDSymptomsPlant6Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant6Checked':
          chloroticBlotchCMDSymptomsPlant6Checked ?? false,
      'filiformsCMDSymptomsPlant6Checked':
          filiformsCMDSymptomsPlant6Checked ?? false,
      'diebackCMDSymptomsPlant6Checked':
          diebackCMDSymptomsPlant6Checked ?? false,
      'cmdAdditionalNotesPlant6Controller': cmdAdditionalNotesPlant6Controller,
      'selectedCBSDLeafSymptomSeverityPlant6':
          selectedCBSDLeafSymptomSeverityPlant6,
      'selectCBSDLeafSymptomLocationPlant6':
          selectCBSDLeafSymptomLocationPlant6,
      'selectedCBSDStemSymptomSeverityPlant6':
          selectedCBSDStemSymptomSeverityPlant6,
      'selectedCBSDRootSymptomSeverityPlant6':
          selectedCBSDRootSymptomSeverityPlant6,
      'cbsdAdditionalNotesPlant6Controller':
          cbsdAdditionalNotesPlant6Controller,
      'sbnPlant6Controller': sbnPlant6Controller,
      'msiPlant6Controller': msiPlant6Controller,
      'imagePath6': imagePath6, // le chemin de l'image

      //Plant7
      'plant7Name': plant7Name,
      'selectedPlant7Cultivar': selectedPlant7Cultivar,
      'whiteflyCountChoicePlant7': whiteflyCountChoicePlant7,
      'tnawl1Plant7Controller': tnawl1Plant7Controller,
      'tnawl2Plant7Controller': tnawl2Plant7Controller,
      'tnawl3Plant7Controller': tnawl3Plant7Controller,
      'tnawl4Plant7Controller': tnawl4Plant7Controller,
      'tnawl5Plant7Controller': tnawl5Plant7Controller,
      'selectedCmdSymptomSeverityPlant7': selectedCmdSymptomSeverityPlant7,
      'selectedCmdInfectionSourcePlant7': selectedCmdInfectionSourcePlant7,
      'selectedCmdLeafSymptomLocationPlant7':
          selectedCmdLeafSymptomLocationPlant7,
      'cmdSystemicityNISControllerPlant7': cmdSystemicityNISControllerPlant7,
      'cmdSystemicityTNSControllerPlant7': cmdSystemicityTNSControllerPlant7,
      'mosaicCMDSymptomsPlant7Checked': mosaicCMDSymptomsPlant7Checked ?? false,
      'leafDiscortionCMDSymptomsPlant7Checked':
          leafDiscortionCMDSymptomsPlant7Checked ?? false,
      'veinClearingCMDSymptomsPlant7Checked':
          veinClearingCMDSymptomsPlant7Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant7Checked':
          chloroticBlotchCMDSymptomsPlant7Checked ?? false,
      'filiformsCMDSymptomsPlant7Checked':
          filiformsCMDSymptomsPlant7Checked ?? false,
      'diebackCMDSymptomsPlant7Checked':
          diebackCMDSymptomsPlant7Checked ?? false,
      'cmdAdditionalNotesPlant7Controller': cmdAdditionalNotesPlant7Controller,
      'selectedCBSDLeafSymptomSeverityPlant7':
          selectedCBSDLeafSymptomSeverityPlant7,
      'selectCBSDLeafSymptomLocationPlant7':
          selectCBSDLeafSymptomLocationPlant7,
      'selectedCBSDStemSymptomSeverityPlant7':
          selectedCBSDStemSymptomSeverityPlant7,
      'selectedCBSDRootSymptomSeverityPlant7':
          selectedCBSDRootSymptomSeverityPlant7,
      'cbsdAdditionalNotesPlant7Controller':
          cbsdAdditionalNotesPlant7Controller,
      'sbnPlant7Controller': sbnPlant7Controller,
      'msiPlant7Controller': msiPlant7Controller,
      'imagePath7': imagePath7, // le chemin de l'image

      //Plant8
      'plant8Name': plant8Name,
      'selectedPlant8Cultivar': selectedPlant8Cultivar,
      'whiteflyCountChoicePlant8': whiteflyCountChoicePlant8,
      'tnawl1Plant8Controller': tnawl1Plant8Controller,
      'tnawl2Plant8Controller': tnawl2Plant8Controller,
      'tnawl3Plant8Controller': tnawl3Plant8Controller,
      'tnawl4Plant8Controller': tnawl4Plant8Controller,
      'tnawl5Plant8Controller': tnawl5Plant8Controller,
      'selectedCmdSymptomSeverityPlant8': selectedCmdSymptomSeverityPlant8,
      'selectedCmdInfectionSourcePlant8': selectedCmdInfectionSourcePlant8,
      'selectedCmdLeafSymptomLocationPlant8':
          selectedCmdLeafSymptomLocationPlant8,
      'cmdSystemicityNISControllerPlant8': cmdSystemicityNISControllerPlant8,
      'cmdSystemicityTNSControllerPlant8': cmdSystemicityTNSControllerPlant8,
      'mosaicCMDSymptomsPlant8Checked': mosaicCMDSymptomsPlant8Checked ?? false,
      'leafDiscortionCMDSymptomsPlant8Checked':
          leafDiscortionCMDSymptomsPlant8Checked ?? false,
      'veinClearingCMDSymptomsPlant8Checked':
          veinClearingCMDSymptomsPlant8Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant8Checked':
          chloroticBlotchCMDSymptomsPlant8Checked ?? false,
      'filiformsCMDSymptomsPlant8Checked':
          filiformsCMDSymptomsPlant8Checked ?? false,
      'diebackCMDSymptomsPlant8Checked':
          diebackCMDSymptomsPlant8Checked ?? false,
      'cmdAdditionalNotesPlant8Controller': cmdAdditionalNotesPlant8Controller,
      'selectedCBSDLeafSymptomSeverityPlant8':
          selectedCBSDLeafSymptomSeverityPlant8,
      'selectCBSDLeafSymptomLocationPlant8':
          selectCBSDLeafSymptomLocationPlant8,
      'selectedCBSDStemSymptomSeverityPlant8':
          selectedCBSDStemSymptomSeverityPlant8,
      'selectedCBSDRootSymptomSeverityPlant8':
          selectedCBSDRootSymptomSeverityPlant8,
      'cbsdAdditionalNotesPlant8Controller':
          cbsdAdditionalNotesPlant8Controller,
      'sbnPlant8Controller': sbnPlant8Controller,
      'msiPlant8Controller': msiPlant8Controller,
      'imagePath8': imagePath8, // le chemin de l'image

      //Plant9
      'plant9Name': plant9Name,
      'selectedPlant9Cultivar': selectedPlant9Cultivar,
      'whiteflyCountChoicePlant9': whiteflyCountChoicePlant9,
      'tnawl1Plant9Controller': tnawl1Plant9Controller,
      'tnawl2Plant9Controller': tnawl2Plant9Controller,
      'tnawl3Plant9Controller': tnawl3Plant9Controller,
      'tnawl4Plant9Controller': tnawl4Plant9Controller,
      'tnawl5Plant9Controller': tnawl5Plant9Controller,
      'selectedCmdSymptomSeverityPlant9': selectedCmdSymptomSeverityPlant9,
      'selectedCmdInfectionSourcePlant9': selectedCmdInfectionSourcePlant9,
      'selectedCmdLeafSymptomLocationPlant9':
          selectedCmdLeafSymptomLocationPlant9,
      'cmdSystemicityNISControllerPlant9': cmdSystemicityNISControllerPlant9,
      'cmdSystemicityTNSControllerPlant9': cmdSystemicityTNSControllerPlant9,
      'mosaicCMDSymptomsPlant9Checked': mosaicCMDSymptomsPlant9Checked ?? false,
      'leafDiscortionCMDSymptomsPlant9Checked':
          leafDiscortionCMDSymptomsPlant9Checked ?? false,
      'veinClearingCMDSymptomsPlant9Checked':
          veinClearingCMDSymptomsPlant9Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant9Checked':
          chloroticBlotchCMDSymptomsPlant9Checked ?? false,
      'filiformsCMDSymptomsPlant9Checked':
          filiformsCMDSymptomsPlant9Checked ?? false,
      'diebackCMDSymptomsPlant9Checked':
          diebackCMDSymptomsPlant9Checked ?? false,
      'cmdAdditionalNotesPlant9Controller': cmdAdditionalNotesPlant9Controller,
      'selectedCBSDLeafSymptomSeverityPlant9':
          selectedCBSDLeafSymptomSeverityPlant9,
      'selectCBSDLeafSymptomLocationPlant9':
          selectCBSDLeafSymptomLocationPlant9,
      'selectedCBSDStemSymptomSeverityPlant9':
          selectedCBSDStemSymptomSeverityPlant9,
      'selectedCBSDRootSymptomSeverityPlant9':
          selectedCBSDRootSymptomSeverityPlant9,
      'cbsdAdditionalNotesPlant9Controller':
          cbsdAdditionalNotesPlant9Controller,
      'sbnPlant9Controller': sbnPlant9Controller,
      'msiPlant9Controller': msiPlant9Controller,
      'imagePath9': imagePath9, // le chemin de l'image

      //Plant10
      'plant10Name': plant10Name,
      'selectedPlant10Cultivar': selectedPlant10Cultivar,
      'whiteflyCountChoicePlant10': whiteflyCountChoicePlant10,
      'tnawl1Plant10Controller': tnawl1Plant10Controller,
      'tnawl2Plant10Controller': tnawl2Plant10Controller,
      'tnawl3Plant10Controller': tnawl3Plant10Controller,
      'tnawl4Plant10Controller': tnawl4Plant10Controller,
      'tnawl5Plant10Controller': tnawl5Plant10Controller,
      'selectedCmdSymptomSeverityPlant10': selectedCmdSymptomSeverityPlant10,
      'selectedCmdInfectionSourcePlant10': selectedCmdInfectionSourcePlant10,
      'selectedCmdLeafSymptomLocationPlant10':
          selectedCmdLeafSymptomLocationPlant10,
      'cmdSystemicityNISControllerPlant10': cmdSystemicityNISControllerPlant10,
      'cmdSystemicityTNSControllerPlant10': cmdSystemicityTNSControllerPlant10,
      'mosaicCMDSymptomsPlant10Checked':
          mosaicCMDSymptomsPlant10Checked ?? false,
      'leafDiscortionCMDSymptomsPlant10Checked':
          leafDiscortionCMDSymptomsPlant10Checked ?? false,
      'veinClearingCMDSymptomsPlant10Checked':
          veinClearingCMDSymptomsPlant10Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant10Checked':
          chloroticBlotchCMDSymptomsPlant10Checked ?? false,
      'filiformsCMDSymptomsPlant10Checked':
          filiformsCMDSymptomsPlant10Checked ?? false,
      'diebackCMDSymptomsPlant10Checked':
          diebackCMDSymptomsPlant10Checked ?? false,
      'cmdAdditionalNotesPlant10Controller':
          cmdAdditionalNotesPlant10Controller,
      'selectedCBSDLeafSymptomSeverityPlant10':
          selectedCBSDLeafSymptomSeverityPlant10,
      'selectCBSDLeafSymptomLocationPlant10':
          selectCBSDLeafSymptomLocationPlant10,
      'selectedCBSDStemSymptomSeverityPlant10':
          selectedCBSDStemSymptomSeverityPlant10,
      'selectedCBSDRootSymptomSeverityPlant10':
          selectedCBSDRootSymptomSeverityPlant10,
      'cbsdAdditionalNotesPlant10Controller':
          cbsdAdditionalNotesPlant10Controller,
      'sbnPlant10Controller': sbnPlant10Controller,
      'msiPlant10Controller': msiPlant10Controller,
      'imagePath10': imagePath10, // le chemin de l'image

      //Plant11
      'plant11Name': plant11Name,
      'selectedPlant11Cultivar': selectedPlant11Cultivar,
      'whiteflyCountChoicePlant11': whiteflyCountChoicePlant11,
      'tnawl1Plant11Controller': tnawl1Plant11Controller,
      'tnawl2Plant11Controller': tnawl2Plant11Controller,
      'tnawl3Plant11Controller': tnawl3Plant11Controller,
      'tnawl4Plant11Controller': tnawl4Plant11Controller,
      'tnawl5Plant11Controller': tnawl5Plant11Controller,
      'selectedCmdSymptomSeverityPlant11': selectedCmdSymptomSeverityPlant11,
      'selectedCmdInfectionSourcePlant11': selectedCmdInfectionSourcePlant11,
      'selectedCmdLeafSymptomLocationPlant11':
          selectedCmdLeafSymptomLocationPlant11,
      'cmdSystemicityNISControllerPlant11': cmdSystemicityNISControllerPlant11,
      'cmdSystemicityTNSControllerPlant11': cmdSystemicityTNSControllerPlant11,
      'mosaicCMDSymptomsPlant11Checked':
          mosaicCMDSymptomsPlant11Checked ?? false,
      'leafDiscortionCMDSymptomsPlant11Checked':
          leafDiscortionCMDSymptomsPlant11Checked ?? false,
      'veinClearingCMDSymptomsPlant11Checked':
          veinClearingCMDSymptomsPlant11Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant11Checked':
          chloroticBlotchCMDSymptomsPlant11Checked ?? false,
      'filiformsCMDSymptomsPlant11Checked':
          filiformsCMDSymptomsPlant11Checked ?? false,
      'diebackCMDSymptomsPlant11Checked':
          diebackCMDSymptomsPlant11Checked ?? false,
      'cmdAdditionalNotesPlant11Controller':
          cmdAdditionalNotesPlant11Controller,
      'selectedCBSDLeafSymptomSeverityPlant11':
          selectedCBSDLeafSymptomSeverityPlant11,
      'selectCBSDLeafSymptomLocationPlant11':
          selectCBSDLeafSymptomLocationPlant11,
      'selectedCBSDStemSymptomSeverityPlant11':
          selectedCBSDStemSymptomSeverityPlant11,
      'selectedCBSDRootSymptomSeverityPlant11':
          selectedCBSDRootSymptomSeverityPlant11,
      'cbsdAdditionalNotesPlant11Controller':
          cbsdAdditionalNotesPlant11Controller,
      'sbnPlant11Controller': sbnPlant11Controller,
      'msiPlant11Controller': msiPlant11Controller,
      'imagePath11': imagePath11, // le chemin de l'image

      //Plant12
      'plant12Name': plant12Name,
      'selectedPlant12Cultivar': selectedPlant12Cultivar,
      'whiteflyCountChoicePlant12': whiteflyCountChoicePlant12,
      'tnawl1Plant12Controller': tnawl1Plant12Controller,
      'tnawl2Plant12Controller': tnawl2Plant12Controller,
      'tnawl3Plant12Controller': tnawl3Plant12Controller,
      'tnawl4Plant12Controller': tnawl4Plant12Controller,
      'tnawl5Plant12Controller': tnawl5Plant12Controller,
      'selectedCmdSymptomSeverityPlant12': selectedCmdSymptomSeverityPlant12,
      'selectedCmdInfectionSourcePlant12': selectedCmdInfectionSourcePlant12,
      'selectedCmdLeafSymptomLocationPlant12':
          selectedCmdLeafSymptomLocationPlant12,
      'cmdSystemicityNISControllerPlant12': cmdSystemicityNISControllerPlant12,
      'cmdSystemicityTNSControllerPlant12': cmdSystemicityTNSControllerPlant12,
      'mosaicCMDSymptomsPlant12Checked':
          mosaicCMDSymptomsPlant12Checked ?? false,
      'leafDiscortionCMDSymptomsPlant12Checked':
          leafDiscortionCMDSymptomsPlant12Checked ?? false,
      'veinClearingCMDSymptomsPlant12Checked':
          veinClearingCMDSymptomsPlant12Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant12Checked':
          chloroticBlotchCMDSymptomsPlant12Checked ?? false,
      'filiformsCMDSymptomsPlant12Checked':
          filiformsCMDSymptomsPlant12Checked ?? false,
      'diebackCMDSymptomsPlant12Checked':
          diebackCMDSymptomsPlant12Checked ?? false,
      'cmdAdditionalNotesPlant12Controller':
          cmdAdditionalNotesPlant12Controller,
      'selectedCBSDLeafSymptomSeverityPlant12':
          selectedCBSDLeafSymptomSeverityPlant12,
      'selectCBSDLeafSymptomLocationPlant12':
          selectCBSDLeafSymptomLocationPlant12,
      'selectedCBSDStemSymptomSeverityPlant12':
          selectedCBSDStemSymptomSeverityPlant12,
      'selectedCBSDRootSymptomSeverityPlant12':
          selectedCBSDRootSymptomSeverityPlant12,
      'cbsdAdditionalNotesPlant12Controller':
          cbsdAdditionalNotesPlant12Controller,
      'sbnPlant12Controller': sbnPlant12Controller,
      'msiPlant12Controller': msiPlant12Controller,
      'imagePath12': imagePath12, // le chemin de l'image

      //Plant13
      'plant13Name': plant13Name,
      'selectedPlant13Cultivar': selectedPlant13Cultivar,
      'whiteflyCountChoicePlant13': whiteflyCountChoicePlant13,
      'tnawl1Plant13Controller': tnawl1Plant13Controller,
      'tnawl2Plant13Controller': tnawl2Plant13Controller,
      'tnawl3Plant13Controller': tnawl3Plant13Controller,
      'tnawl4Plant13Controller': tnawl4Plant13Controller,
      'tnawl5Plant13Controller': tnawl5Plant13Controller,
      'selectedCmdSymptomSeverityPlant13': selectedCmdSymptomSeverityPlant13,
      'selectedCmdInfectionSourcePlant13': selectedCmdInfectionSourcePlant13,
      'selectedCmdLeafSymptomLocationPlant13':
          selectedCmdLeafSymptomLocationPlant13,
      'cmdSystemicityNISControllerPlant13': cmdSystemicityNISControllerPlant13,
      'cmdSystemicityTNSControllerPlant13': cmdSystemicityTNSControllerPlant13,
      'mosaicCMDSymptomsPlant13Checked':
          mosaicCMDSymptomsPlant13Checked ?? false,
      'leafDiscortionCMDSymptomsPlant13Checked':
          leafDiscortionCMDSymptomsPlant13Checked ?? false,
      'veinClearingCMDSymptomsPlant13Checked':
          veinClearingCMDSymptomsPlant13Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant13Checked':
          chloroticBlotchCMDSymptomsPlant13Checked ?? false,
      'filiformsCMDSymptomsPlant13Checked':
          filiformsCMDSymptomsPlant13Checked ?? false,
      'diebackCMDSymptomsPlant13Checked':
          diebackCMDSymptomsPlant13Checked ?? false,
      'cmdAdditionalNotesPlant13Controller':
          cmdAdditionalNotesPlant13Controller,
      'selectedCBSDLeafSymptomSeverityPlant13':
          selectedCBSDLeafSymptomSeverityPlant13,
      'selectCBSDLeafSymptomLocationPlant13':
          selectCBSDLeafSymptomLocationPlant13,
      'selectedCBSDStemSymptomSeverityPlant13':
          selectedCBSDStemSymptomSeverityPlant13,
      'selectedCBSDRootSymptomSeverityPlant13':
          selectedCBSDRootSymptomSeverityPlant13,
      'cbsdAdditionalNotesPlant13Controller':
          cbsdAdditionalNotesPlant13Controller,
      'sbnPlant13Controller': sbnPlant13Controller,
      'msiPlant13Controller': msiPlant13Controller,
      'imagePath13': imagePath13, // le chemin de l'image

      //Plant14
      'plant14Name': plant14Name,
      'selectedPlant14Cultivar': selectedPlant14Cultivar,
      'whiteflyCountChoicePlant14': whiteflyCountChoicePlant14,
      'tnawl1Plant14Controller': tnawl1Plant14Controller,
      'tnawl2Plant14Controller': tnawl2Plant14Controller,
      'tnawl3Plant14Controller': tnawl3Plant14Controller,
      'tnawl4Plant14Controller': tnawl4Plant14Controller,
      'tnawl5Plant14Controller': tnawl5Plant14Controller,
      'selectedCmdSymptomSeverityPlant14': selectedCmdSymptomSeverityPlant14,
      'selectedCmdInfectionSourcePlant14': selectedCmdInfectionSourcePlant14,
      'selectedCmdLeafSymptomLocationPlant14':
          selectedCmdLeafSymptomLocationPlant14,
      'cmdSystemicityNISControllerPlant14': cmdSystemicityNISControllerPlant14,
      'cmdSystemicityTNSControllerPlant14': cmdSystemicityTNSControllerPlant14,
      'mosaicCMDSymptomsPlant14Checked':
          mosaicCMDSymptomsPlant14Checked ?? false,
      'leafDiscortionCMDSymptomsPlant14Checked':
          leafDiscortionCMDSymptomsPlant14Checked ?? false,
      'veinClearingCMDSymptomsPlant14Checked':
          veinClearingCMDSymptomsPlant14Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant14Checked':
          chloroticBlotchCMDSymptomsPlant14Checked ?? false,
      'filiformsCMDSymptomsPlant14Checked':
          filiformsCMDSymptomsPlant14Checked ?? false,
      'diebackCMDSymptomsPlant14Checked':
          diebackCMDSymptomsPlant14Checked ?? false,
      'cmdAdditionalNotesPlant14Controller':
          cmdAdditionalNotesPlant14Controller,
      'selectedCBSDLeafSymptomSeverityPlant14':
          selectedCBSDLeafSymptomSeverityPlant14,
      'selectCBSDLeafSymptomLocationPlant14':
          selectCBSDLeafSymptomLocationPlant14,
      'selectedCBSDStemSymptomSeverityPlant14':
          selectedCBSDStemSymptomSeverityPlant14,
      'selectedCBSDRootSymptomSeverityPlant14':
          selectedCBSDRootSymptomSeverityPlant14,
      'cbsdAdditionalNotesPlant14Controller':
          cbsdAdditionalNotesPlant14Controller,
      'sbnPlant14Controller': sbnPlant14Controller,
      'msiPlant14Controller': msiPlant14Controller,
      'imagePath14': imagePath14, // le chemin de l'image

      //Plant15
      'plant15Name': plant15Name,
      'selectedPlant15Cultivar': selectedPlant15Cultivar,
      'whiteflyCountChoicePlant15': whiteflyCountChoicePlant15,
      'tnawl1Plant15Controller': tnawl1Plant15Controller,
      'tnawl2Plant15Controller': tnawl2Plant15Controller,
      'tnawl3Plant15Controller': tnawl3Plant15Controller,
      'tnawl4Plant15Controller': tnawl4Plant15Controller,
      'tnawl5Plant15Controller': tnawl5Plant15Controller,
      'selectedCmdSymptomSeverityPlant15': selectedCmdSymptomSeverityPlant15,
      'selectedCmdInfectionSourcePlant15': selectedCmdInfectionSourcePlant15,
      'selectedCmdLeafSymptomLocationPlant15':
          selectedCmdLeafSymptomLocationPlant15,
      'cmdSystemicityNISControllerPlant15': cmdSystemicityNISControllerPlant15,
      'cmdSystemicityTNSControllerPlant15': cmdSystemicityTNSControllerPlant15,
      'mosaicCMDSymptomsPlant15Checked':
          mosaicCMDSymptomsPlant15Checked ?? false,
      'leafDiscortionCMDSymptomsPlant15Checked':
          leafDiscortionCMDSymptomsPlant15Checked ?? false,
      'veinClearingCMDSymptomsPlant15Checked':
          veinClearingCMDSymptomsPlant15Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant15Checked':
          chloroticBlotchCMDSymptomsPlant15Checked ?? false,
      'filiformsCMDSymptomsPlant15Checked':
          filiformsCMDSymptomsPlant15Checked ?? false,
      'diebackCMDSymptomsPlant15Checked':
          diebackCMDSymptomsPlant15Checked ?? false,
      'cmdAdditionalNotesPlant15Controller':
          cmdAdditionalNotesPlant15Controller,
      'selectedCBSDLeafSymptomSeverityPlant15':
          selectedCBSDLeafSymptomSeverityPlant15,
      'selectCBSDLeafSymptomLocationPlant15':
          selectCBSDLeafSymptomLocationPlant15,
      'selectedCBSDStemSymptomSeverityPlant15':
          selectedCBSDStemSymptomSeverityPlant15,
      'selectedCBSDRootSymptomSeverityPlant15':
          selectedCBSDRootSymptomSeverityPlant15,
      'cbsdAdditionalNotesPlant15Controller':
          cbsdAdditionalNotesPlant15Controller,
      'sbnPlant15Controller': sbnPlant15Controller,
      'msiPlant15Controller': msiPlant15Controller,
      'imagePath15': imagePath15, // le chemin de l'image

      //Plant16
      'plant16Name': plant16Name,
      'selectedPlant16Cultivar': selectedPlant16Cultivar,
      'whiteflyCountChoicePlant16': whiteflyCountChoicePlant16,
      'tnawl1Plant16Controller': tnawl1Plant16Controller,
      'tnawl2Plant16Controller': tnawl2Plant16Controller,
      'tnawl3Plant16Controller': tnawl3Plant16Controller,
      'tnawl4Plant16Controller': tnawl4Plant16Controller,
      'tnawl5Plant16Controller': tnawl5Plant16Controller,
      'selectedCmdSymptomSeverityPlant16': selectedCmdSymptomSeverityPlant16,
      'selectedCmdInfectionSourcePlant16': selectedCmdInfectionSourcePlant16,
      'selectedCmdLeafSymptomLocationPlant16':
          selectedCmdLeafSymptomLocationPlant16,
      'cmdSystemicityNISControllerPlant16': cmdSystemicityNISControllerPlant16,
      'cmdSystemicityTNSControllerPlant16': cmdSystemicityTNSControllerPlant16,
      'mosaicCMDSymptomsPlant16Checked':
          mosaicCMDSymptomsPlant16Checked ?? false,
      'leafDiscortionCMDSymptomsPlant16Checked':
          leafDiscortionCMDSymptomsPlant16Checked ?? false,
      'veinClearingCMDSymptomsPlant16Checked':
          veinClearingCMDSymptomsPlant16Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant16Checked':
          chloroticBlotchCMDSymptomsPlant16Checked ?? false,
      'filiformsCMDSymptomsPlant16Checked':
          filiformsCMDSymptomsPlant16Checked ?? false,
      'diebackCMDSymptomsPlant16Checked':
          diebackCMDSymptomsPlant16Checked ?? false,
      'cmdAdditionalNotesPlant16Controller':
          cmdAdditionalNotesPlant16Controller,
      'selectedCBSDLeafSymptomSeverityPlant16':
          selectedCBSDLeafSymptomSeverityPlant16,
      'selectCBSDLeafSymptomLocationPlant16':
          selectCBSDLeafSymptomLocationPlant16,
      'selectedCBSDStemSymptomSeverityPlant16':
          selectedCBSDStemSymptomSeverityPlant16,
      'selectedCBSDRootSymptomSeverityPlant16':
          selectedCBSDRootSymptomSeverityPlant16,
      'cbsdAdditionalNotesPlant16Controller':
          cbsdAdditionalNotesPlant16Controller,
      'sbnPlant16Controller': sbnPlant16Controller,
      'msiPlant16Controller': msiPlant16Controller,
      'imagePath16': imagePath16, // le chemin de l'image

      //Plant17
      'plant17Name': plant17Name,
      'selectedPlant17Cultivar': selectedPlant17Cultivar,
      'whiteflyCountChoicePlant17': whiteflyCountChoicePlant17,
      'tnawl1Plant17Controller': tnawl1Plant17Controller,
      'tnawl2Plant17Controller': tnawl2Plant17Controller,
      'tnawl3Plant17Controller': tnawl3Plant17Controller,
      'tnawl4Plant17Controller': tnawl4Plant17Controller,
      'tnawl5Plant17Controller': tnawl5Plant17Controller,
      'selectedCmdSymptomSeverityPlant17': selectedCmdSymptomSeverityPlant17,
      'selectedCmdInfectionSourcePlant17': selectedCmdInfectionSourcePlant17,
      'selectedCmdLeafSymptomLocationPlant17':
          selectedCmdLeafSymptomLocationPlant17,
      'cmdSystemicityNISControllerPlant17': cmdSystemicityNISControllerPlant17,
      'cmdSystemicityTNSControllerPlant17': cmdSystemicityTNSControllerPlant17,
      'mosaicCMDSymptomsPlant17Checked':
          mosaicCMDSymptomsPlant17Checked ?? false,
      'leafDiscortionCMDSymptomsPlant17Checked':
          leafDiscortionCMDSymptomsPlant17Checked ?? false,
      'veinClearingCMDSymptomsPlant17Checked':
          veinClearingCMDSymptomsPlant17Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant17Checked':
          chloroticBlotchCMDSymptomsPlant17Checked ?? false,
      'filiformsCMDSymptomsPlant17Checked':
          filiformsCMDSymptomsPlant17Checked ?? false,
      'diebackCMDSymptomsPlant17Checked':
          diebackCMDSymptomsPlant17Checked ?? false,
      'cmdAdditionalNotesPlant17Controller':
          cmdAdditionalNotesPlant17Controller,
      'selectedCBSDLeafSymptomSeverityPlant17':
          selectedCBSDLeafSymptomSeverityPlant17,
      'selectCBSDLeafSymptomLocationPlant17':
          selectCBSDLeafSymptomLocationPlant17,
      'selectedCBSDStemSymptomSeverityPlant17':
          selectedCBSDStemSymptomSeverityPlant17,
      'selectedCBSDRootSymptomSeverityPlant17':
          selectedCBSDRootSymptomSeverityPlant17,
      'cbsdAdditionalNotesPlant17Controller':
          cbsdAdditionalNotesPlant17Controller,
      'sbnPlant17Controller': sbnPlant17Controller,
      'msiPlant17Controller': msiPlant17Controller,
      'imagePath17': imagePath17, // le chemin de l'image

      //Plant18
      'plant18Name': plant18Name,
      'selectedPlant18Cultivar': selectedPlant18Cultivar,
      'whiteflyCountChoicePlant18': whiteflyCountChoicePlant18,
      'tnawl1Plant18Controller': tnawl1Plant18Controller,
      'tnawl2Plant18Controller': tnawl2Plant18Controller,
      'tnawl3Plant18Controller': tnawl3Plant18Controller,
      'tnawl4Plant18Controller': tnawl4Plant18Controller,
      'tnawl5Plant18Controller': tnawl5Plant18Controller,
      'selectedCmdSymptomSeverityPlant18': selectedCmdSymptomSeverityPlant18,
      'selectedCmdInfectionSourcePlant18': selectedCmdInfectionSourcePlant18,
      'selectedCmdLeafSymptomLocationPlant18':
          selectedCmdLeafSymptomLocationPlant18,
      'cmdSystemicityNISControllerPlant18': cmdSystemicityNISControllerPlant18,
      'cmdSystemicityTNSControllerPlant18': cmdSystemicityTNSControllerPlant18,
      'mosaicCMDSymptomsPlant18Checked':
          mosaicCMDSymptomsPlant18Checked ?? false,
      'leafDiscortionCMDSymptomsPlant18Checked':
          leafDiscortionCMDSymptomsPlant18Checked ?? false,
      'veinClearingCMDSymptomsPlant18Checked':
          veinClearingCMDSymptomsPlant18Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant18Checked':
          chloroticBlotchCMDSymptomsPlant18Checked ?? false,
      'filiformsCMDSymptomsPlant18Checked':
          filiformsCMDSymptomsPlant18Checked ?? false,
      'diebackCMDSymptomsPlant18Checked':
          diebackCMDSymptomsPlant18Checked ?? false,
      'cmdAdditionalNotesPlant18Controller':
          cmdAdditionalNotesPlant18Controller,
      'selectedCBSDLeafSymptomSeverityPlant18':
          selectedCBSDLeafSymptomSeverityPlant18 ?? false,
      'selectCBSDLeafSymptomLocationPlant18':
          selectCBSDLeafSymptomLocationPlant18 ?? '',
      'selectedCBSDStemSymptomSeverityPlant18':
          selectedCBSDStemSymptomSeverityPlant18 ?? false,
      'selectedCBSDRootSymptomSeverityPlant18':
          selectedCBSDRootSymptomSeverityPlant18 ?? false,
      'cbsdAdditionalNotesPlant18Controller':
          cbsdAdditionalNotesPlant18Controller ?? '',
      'sbnPlant18Controller': sbnPlant18Controller ?? '',
      'msiPlant18Controller': msiPlant18Controller ?? '',
      'imagePath18': imagePath18, // le chemin de l'image

      //Plant19
      'plant19Name': plant19Name,
      'selectedPlant19Cultivar': selectedPlant19Cultivar,
      'whiteflyCountChoicePlant19': whiteflyCountChoicePlant19,
      'tnawl1Plant19Controller': tnawl1Plant19Controller,
      'tnawl2Plant19Controller': tnawl2Plant19Controller,
      'tnawl3Plant19Controller': tnawl3Plant19Controller,
      'tnawl4Plant19Controller': tnawl4Plant19Controller,
      'tnawl5Plant19Controller': tnawl5Plant19Controller,
      'selectedCmdSymptomSeverityPlant19': selectedCmdSymptomSeverityPlant19,
      'selectedCmdInfectionSourcePlant19': selectedCmdInfectionSourcePlant19,
      'selectedCmdLeafSymptomLocationPlant19':
          selectedCmdLeafSymptomLocationPlant19,
      'cmdSystemicityNISControllerPlant19': cmdSystemicityNISControllerPlant19,
      'cmdSystemicityTNSControllerPlant19': cmdSystemicityTNSControllerPlant19,
      'mosaicCMDSymptomsPlant19Checked':
          mosaicCMDSymptomsPlant19Checked ?? false,
      'leafDiscortionCMDSymptomsPlant19Checked':
          leafDiscortionCMDSymptomsPlant19Checked ?? false,
      'veinClearingCMDSymptomsPlant19Checked':
          veinClearingCMDSymptomsPlant19Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant19Checked':
          chloroticBlotchCMDSymptomsPlant19Checked ?? false,
      'filiformsCMDSymptomsPlant19Checked':
          filiformsCMDSymptomsPlant19Checked ?? false,
      'diebackCMDSymptomsPlant19Checked':
          diebackCMDSymptomsPlant19Checked ?? false,
      'cmdAdditionalNotesPlant19Controller':
          cmdAdditionalNotesPlant19Controller,
      'selectedCBSDLeafSymptomSeverityPlant19':
          selectedCBSDLeafSymptomSeverityPlant19 ?? false,
      'selectCBSDLeafSymptomLocationPlant19':
          selectCBSDLeafSymptomLocationPlant19 ?? '',
      'selectedCBSDStemSymptomSeverityPlant19':
          selectedCBSDStemSymptomSeverityPlant19 ?? false,
      'selectedCBSDRootSymptomSeverityPlant19':
          selectedCBSDRootSymptomSeverityPlant19 ?? false,
      'cbsdAdditionalNotesPlant19Controller':
          cbsdAdditionalNotesPlant19Controller ?? '',
      'sbnPlant19Controller': sbnPlant19Controller ?? '',
      'msiPlant19Controller': msiPlant19Controller ?? '',
      'imagePath19': imagePath19, // le chemin de l'image

      //Plant20
      'plant20Name': plant20Name,
      'selectedPlant20Cultivar': selectedPlant20Cultivar,
      'whiteflyCountChoicePlant20': whiteflyCountChoicePlant20,
      'tnawl1Plant20Controller': tnawl1Plant20Controller,
      'tnawl2Plant20Controller': tnawl2Plant20Controller,
      'tnawl3Plant20Controller': tnawl3Plant20Controller,
      'tnawl4Plant20Controller': tnawl4Plant20Controller,
      'tnawl5Plant20Controller': tnawl5Plant20Controller,
      'selectedCmdSymptomSeverityPlant20': selectedCmdSymptomSeverityPlant20,
      'selectedCmdInfectionSourcePlant20': selectedCmdInfectionSourcePlant20,
      'selectedCmdLeafSymptomLocationPlant20':
          selectedCmdLeafSymptomLocationPlant20,
      'cmdSystemicityNISControllerPlant20': cmdSystemicityNISControllerPlant20,
      'cmdSystemicityTNSControllerPlant20': cmdSystemicityTNSControllerPlant20,
      'mosaicCMDSymptomsPlant20Checked':
          mosaicCMDSymptomsPlant20Checked ?? false,
      'leafDiscortionCMDSymptomsPlant20Checked':
          leafDiscortionCMDSymptomsPlant20Checked ?? false,
      'veinClearingCMDSymptomsPlant20Checked':
          veinClearingCMDSymptomsPlant20Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant20Checked':
          chloroticBlotchCMDSymptomsPlant20Checked ?? false,
      'filiformsCMDSymptomsPlant20Checked':
          filiformsCMDSymptomsPlant20Checked ?? false,
      'diebackCMDSymptomsPlant20Checked':
          diebackCMDSymptomsPlant20Checked ?? false,
      'cmdAdditionalNotesPlant20Controller':
          cmdAdditionalNotesPlant20Controller,
      'selectedCBSDLeafSymptomSeverityPlant20':
          selectedCBSDLeafSymptomSeverityPlant20,
      'selectCBSDLeafSymptomLocationPlant20':
          selectCBSDLeafSymptomLocationPlant20,
      'selectedCBSDStemSymptomSeverityPlant20':
          selectedCBSDStemSymptomSeverityPlant20,
      'selectedCBSDRootSymptomSeverityPlant20':
          selectedCBSDRootSymptomSeverityPlant20,
      'cbsdAdditionalNotesPlant20Controller':
          cbsdAdditionalNotesPlant20Controller,
      'sbnPlant20Controller': sbnPlant20Controller,
      'msiPlant20Controller': msiPlant20Controller,
      'imagePath20': imagePath20, // le chemin de l'image

      //Plant21
      'plant21Name': plant21Name,
      'selectedPlant21Cultivar': selectedPlant21Cultivar,
      'whiteflyCountChoicePlant21': whiteflyCountChoicePlant21,
      'tnawl1Plant21Controller': tnawl1Plant21Controller,
      'tnawl2Plant21Controller': tnawl2Plant21Controller,
      'tnawl3Plant21Controller': tnawl3Plant21Controller,
      'tnawl4Plant21Controller': tnawl4Plant21Controller,
      'tnawl5Plant21Controller': tnawl5Plant21Controller,
      'selectedCmdSymptomSeverityPlant21': selectedCmdSymptomSeverityPlant21,
      'selectedCmdInfectionSourcePlant21': selectedCmdInfectionSourcePlant21,
      'selectedCmdLeafSymptomLocationPlant21':
          selectedCmdLeafSymptomLocationPlant21,
      'cmdSystemicityNISControllerPlant21': cmdSystemicityNISControllerPlant21,
      'cmdSystemicityTNSControllerPlant21': cmdSystemicityTNSControllerPlant21,
      'mosaicCMDSymptomsPlant21Checked':
          mosaicCMDSymptomsPlant21Checked ?? false,
      'leafDiscortionCMDSymptomsPlant21Checked':
          leafDiscortionCMDSymptomsPlant21Checked ?? false,
      'veinClearingCMDSymptomsPlant21Checked':
          veinClearingCMDSymptomsPlant21Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant21Checked':
          chloroticBlotchCMDSymptomsPlant21Checked ?? false,
      'filiformsCMDSymptomsPlant21Checked':
          filiformsCMDSymptomsPlant21Checked ?? false,
      'diebackCMDSymptomsPlant21Checked':
          diebackCMDSymptomsPlant21Checked ?? false,
      'cmdAdditionalNotesPlant21Controller':
          cmdAdditionalNotesPlant21Controller,
      'selectedCBSDLeafSymptomSeverityPlant21':
          selectedCBSDLeafSymptomSeverityPlant21,
      'selectCBSDLeafSymptomLocationPlant21':
          selectCBSDLeafSymptomLocationPlant21,
      'selectedCBSDStemSymptomSeverityPlant21':
          selectedCBSDStemSymptomSeverityPlant21,
      'selectedCBSDRootSymptomSeverityPlant21':
          selectedCBSDRootSymptomSeverityPlant21,
      'cbsdAdditionalNotesPlant21Controller':
          cbsdAdditionalNotesPlant21Controller,
      'sbnPlant21Controller': sbnPlant21Controller,
      'msiPlant21Controller': msiPlant21Controller,
      'imagePath21': imagePath21, // le chemin de l'image

      //Plant22
      'plant22Name': plant22Name,
      'selectedPlant22Cultivar': selectedPlant22Cultivar,
      'whiteflyCountChoicePlant22': whiteflyCountChoicePlant22,
      'tnawl1Plant22Controller': tnawl1Plant22Controller,
      'tnawl2Plant22Controller': tnawl2Plant22Controller,
      'tnawl3Plant22Controller': tnawl3Plant22Controller,
      'tnawl4Plant22Controller': tnawl4Plant22Controller,
      'tnawl5Plant22Controller': tnawl5Plant22Controller,
      'selectedCmdSymptomSeverityPlant22': selectedCmdSymptomSeverityPlant22,
      'selectedCmdInfectionSourcePlant22': selectedCmdInfectionSourcePlant22,
      'selectedCmdLeafSymptomLocationPlant22':
          selectedCmdLeafSymptomLocationPlant22,
      'cmdSystemicityNISControllerPlant22': cmdSystemicityNISControllerPlant22,
      'cmdSystemicityTNSControllerPlant22': cmdSystemicityTNSControllerPlant22,
      'mosaicCMDSymptomsPlant22Checked':
          mosaicCMDSymptomsPlant22Checked ?? false,
      'leafDiscortionCMDSymptomsPlant22Checked':
          leafDiscortionCMDSymptomsPlant22Checked ?? false,
      'veinClearingCMDSymptomsPlant22Checked':
          veinClearingCMDSymptomsPlant22Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant22Checked':
          chloroticBlotchCMDSymptomsPlant22Checked ?? false,
      'filiformsCMDSymptomsPlant22Checked':
          filiformsCMDSymptomsPlant22Checked ?? false,
      'diebackCMDSymptomsPlant22Checked':
          diebackCMDSymptomsPlant22Checked ?? false,
      'cmdAdditionalNotesPlant22Controller':
          cmdAdditionalNotesPlant22Controller,
      'selectedCBSDLeafSymptomSeverityPlant22':
          selectedCBSDLeafSymptomSeverityPlant22,
      'selectCBSDLeafSymptomLocationPlant22':
          selectCBSDLeafSymptomLocationPlant22,
      'selectedCBSDStemSymptomSeverityPlant22':
          selectedCBSDStemSymptomSeverityPlant22,
      'selectedCBSDRootSymptomSeverityPlant22':
          selectedCBSDRootSymptomSeverityPlant22,
      'cbsdAdditionalNotesPlant22Controller':
          cbsdAdditionalNotesPlant22Controller,
      'sbnPlant22Controller': sbnPlant22Controller,
      'msiPlant22Controller': msiPlant22Controller,
      'imagePath22': imagePath22, // le chemin de l'image

      //Plant23
      'plant23Name': plant23Name,
      'selectedPlant23Cultivar': selectedPlant23Cultivar,
      'whiteflyCountChoicePlant23': whiteflyCountChoicePlant23,
      'tnawl1Plant23Controller': tnawl1Plant23Controller,
      'tnawl2Plant23Controller': tnawl2Plant23Controller,
      'tnawl3Plant23Controller': tnawl3Plant23Controller,
      'tnawl4Plant23Controller': tnawl4Plant23Controller,
      'tnawl5Plant23Controller': tnawl5Plant23Controller,
      'selectedCmdSymptomSeverityPlant23': selectedCmdSymptomSeverityPlant23,
      'selectedCmdInfectionSourcePlant23': selectedCmdInfectionSourcePlant23,
      'selectedCmdLeafSymptomLocationPlant23':
          selectedCmdLeafSymptomLocationPlant23,
      'cmdSystemicityNISControllerPlant23': cmdSystemicityNISControllerPlant23,
      'cmdSystemicityTNSControllerPlant23': cmdSystemicityTNSControllerPlant23,
      'mosaicCMDSymptomsPlant23Checked':
          mosaicCMDSymptomsPlant23Checked ?? false,
      'leafDiscortionCMDSymptomsPlant23Checked':
          leafDiscortionCMDSymptomsPlant23Checked ?? false,
      'veinClearingCMDSymptomsPlant23Checked':
          veinClearingCMDSymptomsPlant23Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant23Checked':
          chloroticBlotchCMDSymptomsPlant23Checked ?? false,
      'filiformsCMDSymptomsPlant23Checked':
          filiformsCMDSymptomsPlant23Checked ?? false,
      'diebackCMDSymptomsPlant23Checked':
          diebackCMDSymptomsPlant23Checked ?? false,
      'cmdAdditionalNotesPlant23Controller':
          cmdAdditionalNotesPlant23Controller,
      'selectedCBSDLeafSymptomSeverityPlant23':
          selectedCBSDLeafSymptomSeverityPlant23,
      'selectCBSDLeafSymptomLocationPlant23':
          selectCBSDLeafSymptomLocationPlant23,
      'selectedCBSDStemSymptomSeverityPlant23':
          selectedCBSDStemSymptomSeverityPlant23,
      'selectedCBSDRootSymptomSeverityPlant23':
          selectedCBSDRootSymptomSeverityPlant23,
      'cbsdAdditionalNotesPlant23Controller':
          cbsdAdditionalNotesPlant23Controller ?? '',
      'sbnPlant23Controller': sbnPlant23Controller ?? '',
      'msiPlant23Controller': msiPlant23Controller ?? '',
      'imagePath23': imagePath23, // le chemin de l'image

      //Plant24
      'plant24Name': plant24Name,
      'selectedPlant24Cultivar': selectedPlant24Cultivar,
      'whiteflyCountChoicePlant24': whiteflyCountChoicePlant24,
      'tnawl1Plant24Controller': tnawl1Plant24Controller,
      'tnawl2Plant24Controller': tnawl2Plant24Controller,
      'tnawl3Plant24Controller': tnawl3Plant24Controller,
      'tnawl4Plant24Controller': tnawl4Plant24Controller,
      'tnawl5Plant24Controller': tnawl5Plant24Controller,
      'selectedCmdSymptomSeverityPlant24': selectedCmdSymptomSeverityPlant24,
      'selectedCmdInfectionSourcePlant24': selectedCmdInfectionSourcePlant24,
      'selectedCmdLeafSymptomLocationPlant24':
          selectedCmdLeafSymptomLocationPlant24,
      'cmdSystemicityNISControllerPlant24': cmdSystemicityNISControllerPlant24,
      'cmdSystemicityTNSControllerPlant24': cmdSystemicityTNSControllerPlant24,
      'mosaicCMDSymptomsPlant24Checked':
          mosaicCMDSymptomsPlant24Checked ?? false,
      'leafDiscortionCMDSymptomsPlant24Checked':
          leafDiscortionCMDSymptomsPlant24Checked ?? false,
      'veinClearingCMDSymptomsPlant24Checked':
          veinClearingCMDSymptomsPlant24Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant24Checked':
          chloroticBlotchCMDSymptomsPlant24Checked ?? false,
      'filiformsCMDSymptomsPlant24Checked':
          filiformsCMDSymptomsPlant24Checked ?? false,
      'diebackCMDSymptomsPlant24Checked':
          diebackCMDSymptomsPlant24Checked ?? false,
      'cmdAdditionalNotesPlant24Controller':
          cmdAdditionalNotesPlant24Controller,
      'selectedCBSDLeafSymptomSeverityPlant24':
          selectedCBSDLeafSymptomSeverityPlant24,
      'selectCBSDLeafSymptomLocationPlant24':
          selectCBSDLeafSymptomLocationPlant24,
      'selectedCBSDStemSymptomSeverityPlant24':
          selectedCBSDStemSymptomSeverityPlant24,
      'selectedCBSDRootSymptomSeverityPlant24':
          selectedCBSDRootSymptomSeverityPlant24,
      'cbsdAdditionalNotesPlant24Controller':
          cbsdAdditionalNotesPlant24Controller,
      'sbnPlant24Controller': sbnPlant24Controller,
      'msiPlant24Controller': msiPlant24Controller,
      'imagePath24': imagePath24, // le chemin de l'image

      //Plant25
      'plant25Name': plant25Name,
      'selectedPlant25Cultivar': selectedPlant25Cultivar,
      'whiteflyCountChoicePlant25': whiteflyCountChoicePlant25,
      'tnawl1Plant25Controller': tnawl1Plant25Controller,
      'tnawl2Plant25Controller': tnawl2Plant25Controller,
      'tnawl3Plant25Controller': tnawl3Plant25Controller,
      'tnawl4Plant25Controller': tnawl4Plant25Controller,
      'tnawl5Plant25Controller': tnawl5Plant25Controller,
      'selectedCmdSymptomSeverityPlant25': selectedCmdSymptomSeverityPlant25,
      'selectedCmdInfectionSourcePlant25': selectedCmdInfectionSourcePlant25,
      'selectedCmdLeafSymptomLocationPlant25':
          selectedCmdLeafSymptomLocationPlant25,
      'cmdSystemicityNISControllerPlant25': cmdSystemicityNISControllerPlant25,
      'cmdSystemicityTNSControllerPlant25': cmdSystemicityTNSControllerPlant25,
      'mosaicCMDSymptomsPlant25Checked':
          mosaicCMDSymptomsPlant25Checked ?? false,
      'leafDiscortionCMDSymptomsPlant25Checked':
          leafDiscortionCMDSymptomsPlant25Checked ?? false,
      'veinClearingCMDSymptomsPlant25Checked':
          veinClearingCMDSymptomsPlant25Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant25Checked':
          chloroticBlotchCMDSymptomsPlant25Checked ?? false,
      'filiformsCMDSymptomsPlant25Checked':
          filiformsCMDSymptomsPlant25Checked ?? false,
      'diebackCMDSymptomsPlant25Checked':
          diebackCMDSymptomsPlant25Checked ?? false,
      'cmdAdditionalNotesPlant25Controller':
          cmdAdditionalNotesPlant25Controller,
      'selectedCBSDLeafSymptomSeverityPlant25':
          selectedCBSDLeafSymptomSeverityPlant25,
      'selectCBSDLeafSymptomLocationPlant25':
          selectCBSDLeafSymptomLocationPlant25,
      'selectedCBSDStemSymptomSeverityPlant25':
          selectedCBSDStemSymptomSeverityPlant25,
      'selectedCBSDRootSymptomSeverityPlant25':
          selectedCBSDRootSymptomSeverityPlant25,
      'cbsdAdditionalNotesPlant25Controller':
          cbsdAdditionalNotesPlant25Controller,
      'sbnPlant25Controller': sbnPlant25Controller,
      'msiPlant25Controller': msiPlant25Controller,
      'imagePath25': imagePath25, // le chemin de l'image

      //Plant26
      'plant26Name': plant26Name,
      'selectedPlant26Cultivar': selectedPlant26Cultivar,
      'whiteflyCountChoicePlant26': whiteflyCountChoicePlant26,
      'tnawl1Plant26Controller': tnawl1Plant26Controller,
      'tnawl2Plant26Controller': tnawl2Plant26Controller,
      'tnawl3Plant26Controller': tnawl3Plant26Controller,
      'tnawl4Plant26Controller': tnawl4Plant26Controller,
      'tnawl5Plant26Controller': tnawl5Plant26Controller,
      'selectedCmdSymptomSeverityPlant26': selectedCmdSymptomSeverityPlant26,
      'selectedCmdInfectionSourcePlant26': selectedCmdInfectionSourcePlant26,
      'selectedCmdLeafSymptomLocationPlant26':
          selectedCmdLeafSymptomLocationPlant26,
      'cmdSystemicityNISControllerPlant26': cmdSystemicityNISControllerPlant26,
      'cmdSystemicityTNSControllerPlant26': cmdSystemicityTNSControllerPlant26,
      'mosaicCMDSymptomsPlant26Checked':
          mosaicCMDSymptomsPlant26Checked ?? false,
      'leafDiscortionCMDSymptomsPlant26Checked':
          leafDiscortionCMDSymptomsPlant26Checked ?? false,
      'veinClearingCMDSymptomsPlant26Checked':
          veinClearingCMDSymptomsPlant26Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant26Checked':
          chloroticBlotchCMDSymptomsPlant26Checked ?? false,
      'filiformsCMDSymptomsPlant26Checked':
          filiformsCMDSymptomsPlant26Checked ?? false,
      'diebackCMDSymptomsPlant26Checked':
          diebackCMDSymptomsPlant26Checked ?? false,
      'cmdAdditionalNotesPlant26Controller':
          cmdAdditionalNotesPlant26Controller,
      'selectedCBSDLeafSymptomSeverityPlant26':
          selectedCBSDLeafSymptomSeverityPlant26,
      'selectCBSDLeafSymptomLocationPlant26':
          selectCBSDLeafSymptomLocationPlant26,
      'selectedCBSDStemSymptomSeverityPlant26':
          selectedCBSDStemSymptomSeverityPlant26,
      'selectedCBSDRootSymptomSeverityPlant26':
          selectedCBSDRootSymptomSeverityPlant26,
      'cbsdAdditionalNotesPlant26Controller':
          cbsdAdditionalNotesPlant26Controller,
      'sbnPlant26Controller': sbnPlant26Controller,
      'msiPlant26Controller': msiPlant26Controller,
      'imagePath26': imagePath26, // le chemin de l'image

      //Plant27
      'plant27Name': plant27Name,
      'selectedPlant27Cultivar': selectedPlant27Cultivar,
      'whiteflyCountChoicePlant27': whiteflyCountChoicePlant27,
      'tnawl1Plant27Controller': tnawl1Plant27Controller,
      'tnawl2Plant27Controller': tnawl2Plant27Controller,
      'tnawl3Plant27Controller': tnawl3Plant27Controller,
      'tnawl4Plant27Controller': tnawl4Plant27Controller,
      'tnawl5Plant27Controller': tnawl5Plant27Controller,
      'selectedCmdSymptomSeverityPlant27': selectedCmdSymptomSeverityPlant27,
      'selectedCmdInfectionSourcePlant27': selectedCmdInfectionSourcePlant27,
      'selectedCmdLeafSymptomLocationPlant27':
          selectedCmdLeafSymptomLocationPlant27,
      'cmdSystemicityNISControllerPlant27': cmdSystemicityNISControllerPlant27,
      'cmdSystemicityTNSControllerPlant27': cmdSystemicityTNSControllerPlant27,
      'mosaicCMDSymptomsPlant27Checked':
          mosaicCMDSymptomsPlant27Checked ?? false,
      'leafDiscortionCMDSymptomsPlant27Checked':
          leafDiscortionCMDSymptomsPlant27Checked ?? false,
      'veinClearingCMDSymptomsPlant27Checked':
          veinClearingCMDSymptomsPlant27Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant27Checked':
          chloroticBlotchCMDSymptomsPlant27Checked ?? false,
      'filiformsCMDSymptomsPlant27Checked':
          filiformsCMDSymptomsPlant27Checked ?? false,
      'diebackCMDSymptomsPlant27Checked':
          diebackCMDSymptomsPlant27Checked ?? false,
      'cmdAdditionalNotesPlant27Controller':
          cmdAdditionalNotesPlant27Controller,
      'selectedCBSDLeafSymptomSeverityPlant27':
          selectedCBSDLeafSymptomSeverityPlant27,
      'selectCBSDLeafSymptomLocationPlant27':
          selectCBSDLeafSymptomLocationPlant27,
      'selectedCBSDStemSymptomSeverityPlant27':
          selectedCBSDStemSymptomSeverityPlant27,
      'selectedCBSDRootSymptomSeverityPlant27':
          selectedCBSDRootSymptomSeverityPlant27,
      'cbsdAdditionalNotesPlant27Controller':
          cbsdAdditionalNotesPlant27Controller,
      'sbnPlant27Controller': sbnPlant27Controller,
      'msiPlant27Controller': msiPlant27Controller,
      'imagePath27': imagePath27, // le chemin de l'image

      //Plant28
      'plant28Name': plant28Name,
      'selectedPlant28Cultivar': selectedPlant28Cultivar,
      'whiteflyCountChoicePlant28': whiteflyCountChoicePlant28,
      'tnawl1Plant28Controller': tnawl1Plant28Controller,
      'tnawl2Plant28Controller': tnawl2Plant28Controller,
      'tnawl3Plant28Controller': tnawl3Plant28Controller,
      'tnawl4Plant28Controller': tnawl4Plant28Controller,
      'tnawl5Plant28Controller': tnawl5Plant28Controller,
      'selectedCmdSymptomSeverityPlant28': selectedCmdSymptomSeverityPlant28,
      'selectedCmdInfectionSourcePlant28': selectedCmdInfectionSourcePlant28,
      'selectedCmdLeafSymptomLocationPlant28':
          selectedCmdLeafSymptomLocationPlant28,
      'cmdSystemicityNISControllerPlant28': cmdSystemicityNISControllerPlant28,
      'cmdSystemicityTNSControllerPlant28': cmdSystemicityTNSControllerPlant28,
      'mosaicCMDSymptomsPlant28Checked':
          mosaicCMDSymptomsPlant28Checked ?? false,
      'leafDiscortionCMDSymptomsPlant28Checked':
          leafDiscortionCMDSymptomsPlant28Checked ?? false,
      'veinClearingCMDSymptomsPlant28Checked':
          veinClearingCMDSymptomsPlant28Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant28Checked':
          chloroticBlotchCMDSymptomsPlant28Checked ?? false,
      'filiformsCMDSymptomsPlant28Checked':
          filiformsCMDSymptomsPlant28Checked ?? false,
      'diebackCMDSymptomsPlant28Checked':
          diebackCMDSymptomsPlant28Checked ?? false,
      'cmdAdditionalNotesPlant28Controller':
          cmdAdditionalNotesPlant28Controller,
      'selectedCBSDLeafSymptomSeverityPlant28':
          selectedCBSDLeafSymptomSeverityPlant28,
      'selectCBSDLeafSymptomLocationPlant28':
          selectCBSDLeafSymptomLocationPlant28,
      'selectedCBSDStemSymptomSeverityPlant28':
          selectedCBSDStemSymptomSeverityPlant28,
      'selectedCBSDRootSymptomSeverityPlant28':
          selectedCBSDRootSymptomSeverityPlant28,
      'cbsdAdditionalNotesPlant28Controller':
          cbsdAdditionalNotesPlant28Controller,
      'sbnPlant28Controller': sbnPlant28Controller,
      'msiPlant28Controller': msiPlant28Controller,
      'imagePath28': imagePath28, // le chemin de l'image

      //Plant29
      'plant29Name': plant29Name,
      'selectedPlant29Cultivar': selectedPlant29Cultivar,
      'whiteflyCountChoicePlant29': whiteflyCountChoicePlant29,
      'tnawl1Plant29Controller': tnawl1Plant29Controller,
      'tnawl2Plant29Controller': tnawl2Plant29Controller,
      'tnawl3Plant29Controller': tnawl3Plant29Controller,
      'tnawl4Plant29Controller': tnawl4Plant29Controller,
      'tnawl5Plant29Controller': tnawl5Plant29Controller,
      'selectedCmdSymptomSeverityPlant29': selectedCmdSymptomSeverityPlant29,
      'selectedCmdInfectionSourcePlant29': selectedCmdInfectionSourcePlant29,
      'selectedCmdLeafSymptomLocationPlant29':
          selectedCmdLeafSymptomLocationPlant29,
      'cmdSystemicityNISControllerPlant29': cmdSystemicityNISControllerPlant29,
      'cmdSystemicityTNSControllerPlant29': cmdSystemicityTNSControllerPlant29,
      'mosaicCMDSymptomsPlant29Checked':
          mosaicCMDSymptomsPlant29Checked ?? false,
      'leafDiscortionCMDSymptomsPlant29Checked':
          leafDiscortionCMDSymptomsPlant29Checked ?? false,
      'veinClearingCMDSymptomsPlant29Checked':
          veinClearingCMDSymptomsPlant29Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant29Checked':
          chloroticBlotchCMDSymptomsPlant29Checked ?? false,
      'filiformsCMDSymptomsPlant29Checked':
          filiformsCMDSymptomsPlant29Checked ?? false,
      'diebackCMDSymptomsPlant29Checked':
          diebackCMDSymptomsPlant29Checked ?? false,
      'cmdAdditionalNotesPlant29Controller':
          cmdAdditionalNotesPlant29Controller,
      'selectedCBSDLeafSymptomSeverityPlant29':
          selectedCBSDLeafSymptomSeverityPlant29,
      'selectCBSDLeafSymptomLocationPlant29':
          selectCBSDLeafSymptomLocationPlant29,
      'selectedCBSDStemSymptomSeverityPlant29':
          selectedCBSDStemSymptomSeverityPlant29,
      'selectedCBSDRootSymptomSeverityPlant29':
          selectedCBSDRootSymptomSeverityPlant29,
      'cbsdAdditionalNotesPlant29Controller':
          cbsdAdditionalNotesPlant29Controller,
      'sbnPlant29Controller': sbnPlant29Controller,
      'msiPlant29Controller': msiPlant29Controller,
      'imagePath29': imagePath29, // le chemin de l'image

      //Plant30
      'plant30Name': plant30Name,
      'selectedPlant30Cultivar': selectedPlant30Cultivar,
      'whiteflyCountChoicePlant30': whiteflyCountChoicePlant30,
      'tnawl1Plant30Controller': tnawl1Plant30Controller,
      'tnawl2Plant30Controller': tnawl2Plant30Controller,
      'tnawl3Plant30Controller': tnawl3Plant30Controller,
      'tnawl4Plant30Controller': tnawl4Plant30Controller,
      'tnawl5Plant30Controller': tnawl5Plant30Controller,
      'selectedCmdSymptomSeverityPlant30': selectedCmdSymptomSeverityPlant30,
      'selectedCmdInfectionSourcePlant30': selectedCmdInfectionSourcePlant30,
      'selectedCmdLeafSymptomLocationPlant30':
          selectedCmdLeafSymptomLocationPlant30,
      'cmdSystemicityNISControllerPlant30': cmdSystemicityNISControllerPlant30,
      'cmdSystemicityTNSControllerPlant30': cmdSystemicityTNSControllerPlant30,
      'mosaicCMDSymptomsPlant30Checked':
          mosaicCMDSymptomsPlant30Checked ?? false,
      'leafDiscortionCMDSymptomsPlant30Checked':
          leafDiscortionCMDSymptomsPlant30Checked ?? false,
      'veinClearingCMDSymptomsPlant30Checked':
          veinClearingCMDSymptomsPlant30Checked ?? false,
      'chloroticBlotchCMDSymptomsPlant30Checked':
          chloroticBlotchCMDSymptomsPlant30Checked ?? false,
      'filiformsCMDSymptomsPlant30Checked':
          filiformsCMDSymptomsPlant30Checked ?? false,
      'diebackCMDSymptomsPlant30Checked':
          diebackCMDSymptomsPlant30Checked ?? false,
      'cmdAdditionalNotesPlant30Controller':
          cmdAdditionalNotesPlant30Controller,
      'selectedCBSDLeafSymptomSeverityPlant30':
          selectedCBSDLeafSymptomSeverityPlant30,
      'selectCBSDLeafSymptomLocationPlant30':
          selectCBSDLeafSymptomLocationPlant30,
      'selectedCBSDStemSymptomSeverityPlant30':
          selectedCBSDStemSymptomSeverityPlant30,
      'selectedCBSDRootSymptomSeverityPlant30':
          selectedCBSDRootSymptomSeverityPlant30,
      'cbsdAdditionalNotesPlant30Controller':
          cbsdAdditionalNotesPlant30Controller,
      'sbnPlant30Controller': sbnPlant30Controller,
      'msiPlant30Controller': msiPlant30Controller,
      'imagePath30': imagePath30, // le chemin de l'image

      // Clé Etrangère
      'crop_id': crop_id,
      'disease_id': disease_id
    };
  }

  // Convertir un Map en SurveyModel
  factory SurveyModel.fromMap(Map<String, dynamic> map) {
    return SurveyModel(
        id: map['id'],
        user_id: map['user_id'],
        isSynced: map['isSynced'] == 1, // 1 => true,
        tmController: map['tmController'],
        lfssController: map['lfssController'],
        lfsfController: map['lfsfController'],
        fnController: map['fnController'],
        formattedDatePage1: map['formattedDatePage1'],
        formattedTime: map['formattedTime'],
        scController: map['scController'],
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
        falGPSController: map['falGPSController'],
        dtslfsController: map['dtslfsController'],
        ncfpslfsController: map['ncfpslfsController'],
        cropAgeController: map['cropAgeController'],
        dCulController: map['dCulController'],
        sdCulController: map['sdCulController'],
        thdCulController: map['thdCulController'],
        novController: map['novController'],
        afsController: map['afsController'],
        selectedFieldAreaUnit: map['selectedFieldAreaUnit'],
        selectedFieldPlantingType: map['selectedFieldPlantingType'],
        ninterfieldController: map['ninterfieldController'],
        imageFarmPath: map['imageFarmPath'], // le chemin de l'image
        // Plant1
        plant1Name: map['plant1Name'],
        selectedPlant1Cultivar: map['selectedPlant1Cultivar'],
        whiteflyCountChoicePlant1: map['whiteflyCountChoicePlant1'],
        tnawl1Plant1Controller: map['tnawl1Plant1Controller'],
        tnawl2Plant1Controller: map['tnawl2Plant1Controller'],
        tnawl3Plant1Controller: map['tnawl3Plant1Controller'],
        tnawl4Plant1Controller: map['tnawl4Plant1Controller'],
        tnawl5Plant1Controller: map['tnawl5Plant1Controller'],
        selectedCmdSymptomSeverityPlant1:
            map['selectedCmdSymptomSeverityPlant1'],
        selectedCmdInfectionSourcePlant1:
            map['selectedCmdInfectionSourcePlant1'],
        selectedCmdLeafSymptomLocationPlant1:
            map['selectedCmdLeafSymptomLocationPlant1'],
        cmdSystemicityNISControllerPlant1:
            map['cmdSystemicityNISControllerPlant1'],
        cmdSystemicityTNSControllerPlant1:
            map['cmdSystemicityTNSControllerPlant1'],
        mosaicCMDSymptomsPlant1Checked: map['mosaicCMDSymptomsPlant1Checked'],
        leafDiscortionCMDSymptomsPlant1Checked:
            map['leafDiscortionCMDSymptomsPlant1Checked'],
        veinClearingCMDSymptomsPlant1Checked:
            map['veinClearingCMDSymptomsPlant1Checked'],
        chloroticBlotchCMDSymptomsPlant1Checked:
            map['chloroticBlotchCMDSymptomsPlant1Checked'],
        filiformsCMDSymptomsPlant1Checked:
            map['filiformsCMDSymptomsPlant1Checked'],
        diebackCMDSymptomsPlant1Checked: map['diebackCMDSymptomsPlant1Checked'],
        cmdAdditionalNotesPlant1Controller:
            map['cmdAdditionalNotesPlant1Controller'],
        selectedCBSDLeafSymptomSeverityPlant1:
            map['selectedCBSDLeafSymptomSeverityPlant1'],
        selectCBSDLeafSymptomLocationPlant1:
            map['selectCBSDLeafSymptomLocationPlant1'],
        selectedCBSDStemSymptomSeverityPlant1:
            map['selectedCBSDStemSymptomSeverityPlant1'],
        selectedCBSDRootSymptomSeverityPlant1:
            map['selectedCBSDRootSymptomSeverityPlant1'],
        cbsdAdditionalNotesPlant1Controller:
            map['cbsdAdditionalNotesPlant1Controller'],
        sbnPlant1Controller: map['sbnPlant1Controller'],
        msiPlant1Controller: map['msiPlant1Controller'],
        imagePath1: map['imagePath1'], // le chemin de l'image

        // Plant2
        plant2Name: map['plant2Name'],
        selectedPlant2Cultivar: map['selectedPlant2Cultivar'],
        whiteflyCountChoicePlant2: map['whiteflyCountChoicePlant2'],
        tnawl1Plant2Controller: map['tnawl1Plant2Controller'],
        tnawl2Plant2Controller: map['tnawl2Plant2Controller'],
        tnawl3Plant2Controller: map['tnawl3Plant2Controller'],
        tnawl4Plant2Controller: map['tnawl4Plant2Controller'],
        tnawl5Plant2Controller: map['tnawl5Plant2Controller'],
        selectedCmdSymptomSeverityPlant2:
            map['selectedCmdSymptomSeverityPlant2'],
        selectedCmdInfectionSourcePlant2:
            map['selectedCmdInfectionSourcePlant2'],
        selectedCmdLeafSymptomLocationPlant2:
            map['selectedCmdLeafSymptomLocationPlant2'],
        cmdSystemicityNISControllerPlant2:
            map['cmdSystemicityNISControllerPlant2'],
        cmdSystemicityTNSControllerPlant2:
            map['cmdSystemicityTNSControllerPlant2'],
        mosaicCMDSymptomsPlant2Checked: map['mosaicCMDSymptomsPlant2Checked'],
        leafDiscortionCMDSymptomsPlant2Checked:
            map['leafDiscortionCMDSymptomsPlant2Checked'],
        veinClearingCMDSymptomsPlant2Checked:
            map['veinClearingCMDSymptomsPlant2Checked'],
        chloroticBlotchCMDSymptomsPlant2Checked:
            map['chloroticBlotchCMDSymptomsPlant2Checked'],
        filiformsCMDSymptomsPlant2Checked:
            map['filiformsCMDSymptomsPlant2Checked'],
        diebackCMDSymptomsPlant2Checked: map['diebackCMDSymptomsPlant2Checked'],
        cmdAdditionalNotesPlant2Controller:
            map['cmdAdditionalNotesPlant2Controller'],
        selectedCBSDLeafSymptomSeverityPlant2:
            map['selectedCBSDLeafSymptomSeverityPlant2'],
        selectCBSDLeafSymptomLocationPlant2:
            map['selectCBSDLeafSymptomLocationPlant2'],
        selectedCBSDStemSymptomSeverityPlant2:
            map['selectedCBSDStemSymptomSeverityPlant2'],
        selectedCBSDRootSymptomSeverityPlant2:
            map['selectedCBSDRootSymptomSeverityPlant2'],
        cbsdAdditionalNotesPlant2Controller:
            map['cbsdAdditionalNotesPlant2Controller'],
        sbnPlant2Controller: map['sbnPlant2Controller'],
        msiPlant2Controller: map['msiPlant2Controller'],
        imagePath2: map['imagePath2'], // le chemin de l'image

        // Plant3
        plant3Name: map['plant3Name'],
        selectedPlant3Cultivar: map['selectedPlant3Cultivar'],
        whiteflyCountChoicePlant3: map['whiteflyCountChoicePlant3'],
        tnawl1Plant3Controller: map['tnawl1Plant3Controller'],
        tnawl2Plant3Controller: map['tnawl2Plant3Controller'],
        tnawl3Plant3Controller: map['tnawl3Plant3Controller'],
        tnawl4Plant3Controller: map['tnawl4Plant3Controller'],
        tnawl5Plant3Controller: map['tnawl5Plant3Controller'],
        selectedCmdSymptomSeverityPlant3:
            map['selectedCmdSymptomSeverityPlant3'],
        selectedCmdInfectionSourcePlant3:
            map['selectedCmdInfectionSourcePlant3'],
        selectedCmdLeafSymptomLocationPlant3:
            map['selectedCmdLeafSymptomLocationPlant3'],
        cmdSystemicityNISControllerPlant3:
            map['cmdSystemicityNISControllerPlant3'],
        cmdSystemicityTNSControllerPlant3:
            map['cmdSystemicityTNSControllerPlant3'],
        mosaicCMDSymptomsPlant3Checked: map['mosaicCMDSymptomsPlant3Checked'],
        leafDiscortionCMDSymptomsPlant3Checked:
            map['leafDiscortionCMDSymptomsPlant3Checked'],
        veinClearingCMDSymptomsPlant3Checked:
            map['veinClearingCMDSymptomsPlant3Checked'],
        chloroticBlotchCMDSymptomsPlant3Checked:
            map['chloroticBlotchCMDSymptomsPlant3Checked'],
        filiformsCMDSymptomsPlant3Checked:
            map['filiformsCMDSymptomsPlant3Checked'],
        diebackCMDSymptomsPlant3Checked: map['diebackCMDSymptomsPlant3Checked'],
        cmdAdditionalNotesPlant3Controller:
            map['cmdAdditionalNotesPlant3Controller'],
        selectedCBSDLeafSymptomSeverityPlant3:
            map['selectedCBSDLeafSymptomSeverityPlant3'],
        selectCBSDLeafSymptomLocationPlant3:
            map['selectCBSDLeafSymptomLocationPlant3'],
        selectedCBSDStemSymptomSeverityPlant3:
            map['selectedCBSDStemSymptomSeverityPlant3'],
        selectedCBSDRootSymptomSeverityPlant3:
            map['selectedCBSDRootSymptomSeverityPlant3'],
        cbsdAdditionalNotesPlant3Controller:
            map['cbsdAdditionalNotesPlant3Controller'],
        sbnPlant3Controller: map['sbnPlant3Controller'],
        msiPlant3Controller: map['msiPlant3Controller'],
        imagePath3: map['imagePath3'], // le chemin de l'image

        // Plant4
        plant4Name: map['plant4Name'],
        selectedPlant4Cultivar: map['selectedPlant4Cultivar'],
        whiteflyCountChoicePlant4: map['whiteflyCountChoicePlant4'],
        tnawl1Plant4Controller: map['tnawl1Plant4Controller'],
        tnawl2Plant4Controller: map['tnawl2Plant4Controller'],
        tnawl3Plant4Controller: map['tnawl3Plant4Controller'],
        tnawl4Plant4Controller: map['tnawl4Plant4Controller'],
        tnawl5Plant4Controller: map['tnawl5Plant4Controller'],
        selectedCmdSymptomSeverityPlant4:
            map['selectedCmdSymptomSeverityPlant4'],
        selectedCmdInfectionSourcePlant4:
            map['selectedCmdInfectionSourcePlant4'],
        selectedCmdLeafSymptomLocationPlant4:
            map['selectedCmdLeafSymptomLocationPlant4'],
        cmdSystemicityNISControllerPlant4:
            map['cmdSystemicityNISControllerPlant4'],
        cmdSystemicityTNSControllerPlant4:
            map['cmdSystemicityTNSControllerPlant4'],
        mosaicCMDSymptomsPlant4Checked: map['mosaicCMDSymptomsPlant4Checked'],
        leafDiscortionCMDSymptomsPlant4Checked:
            map['leafDiscortionCMDSymptomsPlant4Checked'],
        veinClearingCMDSymptomsPlant4Checked:
            map['veinClearingCMDSymptomsPlant4Checked'],
        chloroticBlotchCMDSymptomsPlant4Checked:
            map['chloroticBlotchCMDSymptomsPlant4Checked'],
        filiformsCMDSymptomsPlant4Checked:
            map['filiformsCMDSymptomsPlant4Checked'],
        diebackCMDSymptomsPlant4Checked: map['diebackCMDSymptomsPlant4Checked'],
        cmdAdditionalNotesPlant4Controller:
            map['cmdAdditionalNotesPlant4Controller'],
        selectedCBSDLeafSymptomSeverityPlant4:
            map['selectedCBSDLeafSymptomSeverityPlant4'],
        selectCBSDLeafSymptomLocationPlant4:
            map['selectCBSDLeafSymptomLocationPlant4'],
        selectedCBSDStemSymptomSeverityPlant4:
            map['selectedCBSDStemSymptomSeverityPlant4'],
        selectedCBSDRootSymptomSeverityPlant4:
            map['selectedCBSDRootSymptomSeverityPlant4'],
        cbsdAdditionalNotesPlant4Controller:
            map['cbsdAdditionalNotesPlant4Controller'],
        sbnPlant4Controller: map['sbnPlant4Controller'],
        msiPlant4Controller: map['msiPlant4Controller'],
        imagePath4: map['imagePath4'], // le chemin de l'image

        // Plant5
        plant5Name: map['plant5Name'],
        selectedPlant5Cultivar: map['selectedPlant5Cultivar'],
        whiteflyCountChoicePlant5: map['whiteflyCountChoicePlant5'],
        tnawl1Plant5Controller: map['tnawl1Plant5Controller'],
        tnawl2Plant5Controller: map['tnawl2Plant5Controller'],
        tnawl3Plant5Controller: map['tnawl3Plant5Controller'],
        tnawl4Plant5Controller: map['tnawl4Plant5Controller'],
        tnawl5Plant5Controller: map['tnawl5Plant5Controller'],
        selectedCmdSymptomSeverityPlant5:
            map['selectedCmdSymptomSeverityPlant5'],
        selectedCmdInfectionSourcePlant5:
            map['selectedCmdInfectionSourcePlant5'],
        selectedCmdLeafSymptomLocationPlant5:
            map['selectedCmdLeafSymptomLocationPlant5'],
        cmdSystemicityNISControllerPlant5:
            map['cmdSystemicityNISControllerPlant5'],
        cmdSystemicityTNSControllerPlant5:
            map['cmdSystemicityTNSControllerPlant5'],
        mosaicCMDSymptomsPlant5Checked: map['mosaicCMDSymptomsPlant5Checked'],
        leafDiscortionCMDSymptomsPlant5Checked:
            map['leafDiscortionCMDSymptomsPlant5Checked'],
        veinClearingCMDSymptomsPlant5Checked:
            map['veinClearingCMDSymptomsPlant5Checked'],
        chloroticBlotchCMDSymptomsPlant5Checked:
            map['chloroticBlotchCMDSymptomsPlant5Checked'],
        filiformsCMDSymptomsPlant5Checked:
            map['filiformsCMDSymptomsPlant5Checked'],
        diebackCMDSymptomsPlant5Checked: map['diebackCMDSymptomsPlant5Checked'],
        cmdAdditionalNotesPlant5Controller:
            map['cmdAdditionalNotesPlant5Controller'],
        selectedCBSDLeafSymptomSeverityPlant5:
            map['selectedCBSDLeafSymptomSeverityPlant5'],
        selectCBSDLeafSymptomLocationPlant5:
            map['selectCBSDLeafSymptomLocationPlant5'],
        selectedCBSDStemSymptomSeverityPlant5:
            map['selectedCBSDStemSymptomSeverityPlant5'],
        selectedCBSDRootSymptomSeverityPlant5:
            map['selectedCBSDRootSymptomSeverityPlant5'],
        cbsdAdditionalNotesPlant5Controller:
            map['cbsdAdditionalNotesPlant5Controller'],
        sbnPlant5Controller: map['sbnPlant5Controller'],
        msiPlant5Controller: map['msiPlant5Controller'],
        imagePath5: map['imagePath5'], // le chemin de l'image

        // Plant6
        plant6Name: map['plant6Name'],
        selectedPlant6Cultivar: map['selectedPlant6Cultivar'],
        whiteflyCountChoicePlant6: map['whiteflyCountChoicePlant6'],
        tnawl1Plant6Controller: map['tnawl1Plant6Controller'],
        tnawl2Plant6Controller: map['tnawl2Plant6Controller'],
        tnawl3Plant6Controller: map['tnawl3Plant6Controller'],
        tnawl4Plant6Controller: map['tnawl4Plant6Controller'],
        tnawl5Plant6Controller: map['tnawl5Plant6Controller'],
        selectedCmdSymptomSeverityPlant6:
            map['selectedCmdSymptomSeverityPlant6'],
        selectedCmdInfectionSourcePlant6:
            map['selectedCmdInfectionSourcePlant6'],
        selectedCmdLeafSymptomLocationPlant6:
            map['selectedCmdLeafSymptomLocationPlant6'],
        cmdSystemicityNISControllerPlant6:
            map['cmdSystemicityNISControllerPlant6'],
        cmdSystemicityTNSControllerPlant6:
            map['cmdSystemicityTNSControllerPlant6'],
        mosaicCMDSymptomsPlant6Checked: map['mosaicCMDSymptomsPlant6Checked'],
        leafDiscortionCMDSymptomsPlant6Checked:
            map['leafDiscortionCMDSymptomsPlant6Checked'],
        veinClearingCMDSymptomsPlant6Checked:
            map['veinClearingCMDSymptomsPlant6Checked'],
        chloroticBlotchCMDSymptomsPlant6Checked:
            map['chloroticBlotchCMDSymptomsPlant6Checked'],
        filiformsCMDSymptomsPlant6Checked:
            map['filiformsCMDSymptomsPlant6Checked'],
        diebackCMDSymptomsPlant6Checked: map['diebackCMDSymptomsPlant6Checked'],
        cmdAdditionalNotesPlant6Controller:
            map['cmdAdditionalNotesPlant6Controller'],
        selectedCBSDLeafSymptomSeverityPlant6:
            map['selectedCBSDLeafSymptomSeverityPlant6'],
        selectCBSDLeafSymptomLocationPlant6:
            map['selectCBSDLeafSymptomLocationPlant6'],
        selectedCBSDStemSymptomSeverityPlant6:
            map['selectedCBSDStemSymptomSeverityPlant6'],
        selectedCBSDRootSymptomSeverityPlant6:
            map['selectedCBSDRootSymptomSeverityPlant6'],
        cbsdAdditionalNotesPlant6Controller:
            map['cbsdAdditionalNotesPlant6Controller'],
        sbnPlant6Controller: map['sbnPlant6Controller'],
        msiPlant6Controller: map['msiPlant6Controller'],
        imagePath6: map['imagePath6'], // le chemin de l'image

        // Plant7
        plant7Name: map['plant7Name'],
        selectedPlant7Cultivar: map['selectedPlant7Cultivar'],
        whiteflyCountChoicePlant7: map['whiteflyCountChoicePlant7'],
        tnawl1Plant7Controller: map['tnawl1Plant7Controller'],
        tnawl2Plant7Controller: map['tnawl2Plant7Controller'],
        tnawl3Plant7Controller: map['tnawl3Plant7Controller'],
        tnawl4Plant7Controller: map['tnawl4Plant7Controller'],
        tnawl5Plant7Controller: map['tnawl5Plant7Controller'],
        selectedCmdSymptomSeverityPlant7:
            map['selectedCmdSymptomSeverityPlant7'],
        selectedCmdInfectionSourcePlant7:
            map['selectedCmdInfectionSourcePlant7'],
        selectedCmdLeafSymptomLocationPlant7:
            map['selectedCmdLeafSymptomLocationPlant7'],
        cmdSystemicityNISControllerPlant7:
            map['cmdSystemicityNISControllerPlant7'],
        cmdSystemicityTNSControllerPlant7:
            map['cmdSystemicityTNSControllerPlant7'],
        mosaicCMDSymptomsPlant7Checked: map['mosaicCMDSymptomsPlant7Checked'],
        leafDiscortionCMDSymptomsPlant7Checked:
            map['leafDiscortionCMDSymptomsPlant7Checked'],
        veinClearingCMDSymptomsPlant7Checked:
            map['veinClearingCMDSymptomsPlant7Checked'],
        chloroticBlotchCMDSymptomsPlant7Checked:
            map['chloroticBlotchCMDSymptomsPlant7Checked'],
        filiformsCMDSymptomsPlant7Checked:
            map['filiformsCMDSymptomsPlant7Checked'],
        diebackCMDSymptomsPlant7Checked: map['diebackCMDSymptomsPlant7Checked'],
        cmdAdditionalNotesPlant7Controller:
            map['cmdAdditionalNotesPlant7Controller'],
        selectedCBSDLeafSymptomSeverityPlant7:
            map['selectedCBSDLeafSymptomSeverityPlant7'],
        selectCBSDLeafSymptomLocationPlant7:
            map['selectCBSDLeafSymptomLocationPlant7'],
        selectedCBSDStemSymptomSeverityPlant7:
            map['selectedCBSDStemSymptomSeverityPlant7'],
        selectedCBSDRootSymptomSeverityPlant7:
            map['selectedCBSDRootSymptomSeverityPlant7'],
        cbsdAdditionalNotesPlant7Controller:
            map['cbsdAdditionalNotesPlant7Controller'],
        sbnPlant7Controller: map['sbnPlant7Controller'],
        msiPlant7Controller: map['msiPlant7Controller'],
        imagePath7: map['imagePath7'], // le chemin de l'image

        // Plant8
        plant8Name: map['plant8Name'],
        selectedPlant8Cultivar: map['selectedPlant8Cultivar'],
        whiteflyCountChoicePlant8: map['whiteflyCountChoicePlant8'],
        tnawl1Plant8Controller: map['tnawl1Plant8Controller'],
        tnawl2Plant8Controller: map['tnawl2Plant8Controller'],
        tnawl3Plant8Controller: map['tnawl3Plant8Controller'],
        tnawl4Plant8Controller: map['tnawl4Plant8Controller'],
        tnawl5Plant8Controller: map['tnawl5Plant8Controller'],
        selectedCmdSymptomSeverityPlant8:
            map['selectedCmdSymptomSeverityPlant8'],
        selectedCmdInfectionSourcePlant8:
            map['selectedCmdInfectionSourcePlant8'],
        selectedCmdLeafSymptomLocationPlant8:
            map['selectedCmdLeafSymptomLocationPlant8'],
        cmdSystemicityNISControllerPlant8:
            map['cmdSystemicityNISControllerPlant8'],
        cmdSystemicityTNSControllerPlant8:
            map['cmdSystemicityTNSControllerPlant8'],
        mosaicCMDSymptomsPlant8Checked: map['mosaicCMDSymptomsPlant8Checked'],
        leafDiscortionCMDSymptomsPlant8Checked:
            map['leafDiscortionCMDSymptomsPlant8Checked'],
        veinClearingCMDSymptomsPlant8Checked:
            map['veinClearingCMDSymptomsPlant8Checked'],
        chloroticBlotchCMDSymptomsPlant8Checked:
            map['chloroticBlotchCMDSymptomsPlant8Checked'],
        filiformsCMDSymptomsPlant8Checked:
            map['filiformsCMDSymptomsPlant8Checked'],
        diebackCMDSymptomsPlant8Checked: map['diebackCMDSymptomsPlant8Checked'],
        cmdAdditionalNotesPlant8Controller:
            map['cmdAdditionalNotesPlant8Controller'],
        selectedCBSDLeafSymptomSeverityPlant8:
            map['selectedCBSDLeafSymptomSeverityPlant8'],
        selectCBSDLeafSymptomLocationPlant8:
            map['selectCBSDLeafSymptomLocationPlant8'],
        selectedCBSDStemSymptomSeverityPlant8:
            map['selectedCBSDStemSymptomSeverityPlant8'],
        selectedCBSDRootSymptomSeverityPlant8:
            map['selectedCBSDRootSymptomSeverityPlant8'],
        cbsdAdditionalNotesPlant8Controller:
            map['cbsdAdditionalNotesPlant8Controller'],
        sbnPlant8Controller: map['sbnPlant8Controller'],
        msiPlant8Controller: map['msiPlant8Controller'],
        imagePath8: map['imagePath8'], // le chemin de l'image

        // Plant9
        plant9Name: map['plant9Name'],
        selectedPlant9Cultivar: map['selectedPlant9Cultivar'],
        whiteflyCountChoicePlant9: map['whiteflyCountChoicePlant9'],
        tnawl1Plant9Controller: map['tnawl1Plant9Controller'],
        tnawl2Plant9Controller: map['tnawl2Plant9Controller'],
        tnawl3Plant9Controller: map['tnawl3Plant9Controller'],
        tnawl4Plant9Controller: map['tnawl4Plant9Controller'],
        tnawl5Plant9Controller: map['tnawl5Plant9Controller'],
        selectedCmdSymptomSeverityPlant9:
            map['selectedCmdSymptomSeverityPlant9'],
        selectedCmdInfectionSourcePlant9:
            map['selectedCmdInfectionSourcePlant9'],
        selectedCmdLeafSymptomLocationPlant9: map['selectedCmdLeafSymptomLocationPlant9'],
        cmdSystemicityNISControllerPlant9: map['cmdSystemicityNISControllerPlant9'],
        cmdSystemicityTNSControllerPlant9: map['cmdSystemicityTNSControllerPlant9'],
        mosaicCMDSymptomsPlant9Checked: map['mosaicCMDSymptomsPlant9Checked'],
        leafDiscortionCMDSymptomsPlant9Checked: map['leafDiscortionCMDSymptomsPlant9Checked'],
        veinClearingCMDSymptomsPlant9Checked: map['veinClearingCMDSymptomsPlant9Checked'],
        chloroticBlotchCMDSymptomsPlant9Checked: map['chloroticBlotchCMDSymptomsPlant9Checked'],
        filiformsCMDSymptomsPlant9Checked: map['filiformsCMDSymptomsPlant9Checked'],
        diebackCMDSymptomsPlant9Checked: map['diebackCMDSymptomsPlant9Checked'],
        cmdAdditionalNotesPlant9Controller: map['cmdAdditionalNotesPlant9Controller'],
        selectedCBSDLeafSymptomSeverityPlant9: map['selectedCBSDLeafSymptomSeverityPlant9'],
        selectCBSDLeafSymptomLocationPlant9: map['selectCBSDLeafSymptomLocationPlant9'],
        selectedCBSDStemSymptomSeverityPlant9: map['selectedCBSDStemSymptomSeverityPlant9'],
        selectedCBSDRootSymptomSeverityPlant9: map['selectedCBSDRootSymptomSeverityPlant9'],
        cbsdAdditionalNotesPlant9Controller: map['cbsdAdditionalNotesPlant9Controller'],
        sbnPlant9Controller: map['sbnPlant9Controller'],
        msiPlant9Controller: map['msiPlant9Controller'],
        imagePath9: map['imagePath9'], // le chemin de l'image

        // Plant10
        plant10Name: map['plant10Name'],
        selectedPlant10Cultivar: map['selectedPlant10Cultivar'],
        whiteflyCountChoicePlant10: map['whiteflyCountChoicePlant10'],
        tnawl1Plant10Controller: map['tnawl1Plant10Controller'],
        tnawl2Plant10Controller: map['tnawl2Plant10Controller'],
        tnawl3Plant10Controller: map['tnawl3Plant10Controller'],
        tnawl4Plant10Controller: map['tnawl4Plant10Controller'],
        tnawl5Plant10Controller: map['tnawl5Plant10Controller'],
        selectedCmdSymptomSeverityPlant10: map['selectedCmdSymptomSeverityPlant10'],
        selectedCmdInfectionSourcePlant10: map['selectedCmdInfectionSourcePlant10'],
        selectedCmdLeafSymptomLocationPlant10: map['selectedCmdLeafSymptomLocationPlant10'],
        cmdSystemicityNISControllerPlant10: map['cmdSystemicityNISControllerPlant10'],
        cmdSystemicityTNSControllerPlant10: map['cmdSystemicityTNSControllerPlant10'],
        mosaicCMDSymptomsPlant10Checked: map['mosaicCMDSymptomsPlant10Checked'],
        leafDiscortionCMDSymptomsPlant10Checked: map['leafDiscortionCMDSymptomsPlant10Checked'],
        veinClearingCMDSymptomsPlant10Checked: map['veinClearingCMDSymptomsPlant10Checked'],
        chloroticBlotchCMDSymptomsPlant10Checked: map['chloroticBlotchCMDSymptomsPlant10Checked'],
        filiformsCMDSymptomsPlant10Checked: map['filiformsCMDSymptomsPlant10Checked'],
        diebackCMDSymptomsPlant10Checked: map['diebackCMDSymptomsPlant10Checked'],
        cmdAdditionalNotesPlant10Controller: map['cmdAdditionalNotesPlant10Controller'],
        selectedCBSDLeafSymptomSeverityPlant10: map['selectedCBSDLeafSymptomSeverityPlant10'],
        selectCBSDLeafSymptomLocationPlant10: map['selectCBSDLeafSymptomLocationPlant10'],
        selectedCBSDStemSymptomSeverityPlant10: map['selectedCBSDStemSymptomSeverityPlant10'],
        selectedCBSDRootSymptomSeverityPlant10: map['selectedCBSDRootSymptomSeverityPlant10'],
        cbsdAdditionalNotesPlant10Controller: map['cbsdAdditionalNotesPlant10Controller'],
        sbnPlant10Controller: map['sbnPlant10Controller'],
        msiPlant10Controller: map['msiPlant10Controller'],
        imagePath10: map['imagePath10'], // le chemin de l'image

        // Plant11
        plant11Name: map['plant11Name'],
        selectedPlant11Cultivar: map['selectedPlant11Cultivar'],
        whiteflyCountChoicePlant11: map['whiteflyCountChoicePlant11'],
        tnawl1Plant11Controller: map['tnawl1Plant11Controller'],
        tnawl2Plant11Controller: map['tnawl2Plant11Controller'],
        tnawl3Plant11Controller: map['tnawl3Plant11Controller'],
        tnawl4Plant11Controller: map['tnawl4Plant11Controller'],
        tnawl5Plant11Controller: map['tnawl5Plant11Controller'],
        selectedCmdSymptomSeverityPlant11: map['selectedCmdSymptomSeverityPlant11'],
        selectedCmdInfectionSourcePlant11: map['selectedCmdInfectionSourcePlant11'],
        selectedCmdLeafSymptomLocationPlant11: map['selectedCmdLeafSymptomLocationPlant11'],
        cmdSystemicityNISControllerPlant11: map['cmdSystemicityNISControllerPlant11'],
        cmdSystemicityTNSControllerPlant11: map['cmdSystemicityTNSControllerPlant11'],
        mosaicCMDSymptomsPlant11Checked: map['mosaicCMDSymptomsPlant11Checked'],
        leafDiscortionCMDSymptomsPlant11Checked: map['leafDiscortionCMDSymptomsPlant11Checked'],
        veinClearingCMDSymptomsPlant11Checked: map['veinClearingCMDSymptomsPlant11Checked'],
        chloroticBlotchCMDSymptomsPlant11Checked: map['chloroticBlotchCMDSymptomsPlant11Checked'],
        filiformsCMDSymptomsPlant11Checked: map['filiformsCMDSymptomsPlant11Checked'],
        diebackCMDSymptomsPlant11Checked: map['diebackCMDSymptomsPlant11Checked'],
        cmdAdditionalNotesPlant11Controller: map['cmdAdditionalNotesPlant11Controller'],
        selectedCBSDLeafSymptomSeverityPlant11: map['selectedCBSDLeafSymptomSeverityPlant11'],
        selectCBSDLeafSymptomLocationPlant11: map['selectCBSDLeafSymptomLocationPlant11'],
        selectedCBSDStemSymptomSeverityPlant11: map['selectedCBSDStemSymptomSeverityPlant11'],
        selectedCBSDRootSymptomSeverityPlant11: map['selectedCBSDRootSymptomSeverityPlant11'],
        cbsdAdditionalNotesPlant11Controller: map['cbsdAdditionalNotesPlant11Controller'],
        sbnPlant11Controller: map['sbnPlant11Controller'],
        msiPlant11Controller: map['msiPlant11Controller'],
        imagePath11: map['imagePath11'], // le chemin de l'image

        // Plant12
        plant12Name: map['plant12Name'],
        selectedPlant12Cultivar: map['selectedPlant12Cultivar'],
        whiteflyCountChoicePlant12: map['whiteflyCountChoicePlant12'],
        tnawl1Plant12Controller: map['tnawl1Plant12Controller'],
        tnawl2Plant12Controller: map['tnawl2Plant12Controller'],
        tnawl3Plant12Controller: map['tnawl3Plant12Controller'],
        tnawl4Plant12Controller: map['tnawl4Plant12Controller'],
        tnawl5Plant12Controller: map['tnawl5Plant12Controller'],
        selectedCmdSymptomSeverityPlant12: map['selectedCmdSymptomSeverityPlant12'],
        selectedCmdInfectionSourcePlant12: map['selectedCmdInfectionSourcePlant12'],
        selectedCmdLeafSymptomLocationPlant12: map['selectedCmdLeafSymptomLocationPlant12'],
        cmdSystemicityNISControllerPlant12: map['cmdSystemicityNISControllerPlant12'],
        cmdSystemicityTNSControllerPlant12: map['cmdSystemicityTNSControllerPlant12'],
        mosaicCMDSymptomsPlant12Checked: map['mosaicCMDSymptomsPlant12Checked'],
        leafDiscortionCMDSymptomsPlant12Checked: map['leafDiscortionCMDSymptomsPlant12Checked'],
        veinClearingCMDSymptomsPlant12Checked: map['veinClearingCMDSymptomsPlant12Checked'],
        chloroticBlotchCMDSymptomsPlant12Checked: map['chloroticBlotchCMDSymptomsPlant12Checked'],
        filiformsCMDSymptomsPlant12Checked: map['filiformsCMDSymptomsPlant12Checked'],
        diebackCMDSymptomsPlant12Checked: map['diebackCMDSymptomsPlant12Checked'],
        cmdAdditionalNotesPlant12Controller: map['cmdAdditionalNotesPlant12Controller'],
        selectedCBSDLeafSymptomSeverityPlant12: map['selectedCBSDLeafSymptomSeverityPlant12'],
        selectCBSDLeafSymptomLocationPlant12: map['selectCBSDLeafSymptomLocationPlant12'],
        selectedCBSDStemSymptomSeverityPlant12: map['selectedCBSDStemSymptomSeverityPlant12'],
        selectedCBSDRootSymptomSeverityPlant12: map['selectedCBSDRootSymptomSeverityPlant12'],
        cbsdAdditionalNotesPlant12Controller: map['cbsdAdditionalNotesPlant12Controller'],
        sbnPlant12Controller: map['sbnPlant12Controller'],
        msiPlant12Controller: map['msiPlant12Controller'],
        imagePath12: map['imagePath12'], // le chemin de l'image

        // Plant13
        plant13Name: map['plant13Name'],
        selectedPlant13Cultivar: map['selectedPlant13Cultivar'],
        whiteflyCountChoicePlant13: map['whiteflyCountChoicePlant13'],
        tnawl1Plant13Controller: map['tnawl1Plant13Controller'],
        tnawl2Plant13Controller: map['tnawl2Plant13Controller'],
        tnawl3Plant13Controller: map['tnawl3Plant13Controller'],
        tnawl4Plant13Controller: map['tnawl4Plant13Controller'],
        tnawl5Plant13Controller: map['tnawl5Plant13Controller'],
        selectedCmdSymptomSeverityPlant13: map['selectedCmdSymptomSeverityPlant13'],
        selectedCmdInfectionSourcePlant13: map['selectedCmdInfectionSourcePlant13'],
        selectedCmdLeafSymptomLocationPlant13: map['selectedCmdLeafSymptomLocationPlant13'],
        cmdSystemicityNISControllerPlant13: map['cmdSystemicityNISControllerPlant13'],
        cmdSystemicityTNSControllerPlant13: map['cmdSystemicityTNSControllerPlant13'],
        mosaicCMDSymptomsPlant13Checked: map['mosaicCMDSymptomsPlant13Checked'],
        leafDiscortionCMDSymptomsPlant13Checked: map['leafDiscortionCMDSymptomsPlant13Checked'],
        veinClearingCMDSymptomsPlant13Checked: map['veinClearingCMDSymptomsPlant13Checked'],
        chloroticBlotchCMDSymptomsPlant13Checked: map['chloroticBlotchCMDSymptomsPlant13Checked'],
        filiformsCMDSymptomsPlant13Checked: map['filiformsCMDSymptomsPlant13Checked'],
        diebackCMDSymptomsPlant13Checked: map['diebackCMDSymptomsPlant13Checked'],
        cmdAdditionalNotesPlant13Controller: map['cmdAdditionalNotesPlant13Controller'],
        selectedCBSDLeafSymptomSeverityPlant13: map['selectedCBSDLeafSymptomSeverityPlant13'],
        selectCBSDLeafSymptomLocationPlant13: map['selectCBSDLeafSymptomLocationPlant13'],
        selectedCBSDStemSymptomSeverityPlant13: map['selectedCBSDStemSymptomSeverityPlant13'],
        selectedCBSDRootSymptomSeverityPlant13: map['selectedCBSDRootSymptomSeverityPlant13'],
        cbsdAdditionalNotesPlant13Controller: map['cbsdAdditionalNotesPlant13Controller'],
        sbnPlant13Controller: map['sbnPlant13Controller'],
        msiPlant13Controller: map['msiPlant13Controller'],
        imagePath13: map['imagePath13'], // le chemin de l'image

        // Plant14
        plant14Name: map['plant14Name'],
        selectedPlant14Cultivar: map['selectedPlant14Cultivar'],
        whiteflyCountChoicePlant14: map['whiteflyCountChoicePlant14'],
        tnawl1Plant14Controller: map['tnawl1Plant14Controller'],
        tnawl2Plant14Controller: map['tnawl2Plant14Controller'],
        tnawl3Plant14Controller: map['tnawl3Plant14Controller'],
        tnawl4Plant14Controller: map['tnawl4Plant14Controller'],
        tnawl5Plant14Controller: map['tnawl5Plant14Controller'],
        selectedCmdSymptomSeverityPlant14: map['selectedCmdSymptomSeverityPlant14'],
        selectedCmdInfectionSourcePlant14: map['selectedCmdInfectionSourcePlant14'],
        selectedCmdLeafSymptomLocationPlant14: map['selectedCmdLeafSymptomLocationPlant14'],
        cmdSystemicityNISControllerPlant14: map['cmdSystemicityNISControllerPlant14'],
        cmdSystemicityTNSControllerPlant14: map['cmdSystemicityTNSControllerPlant14'],
        mosaicCMDSymptomsPlant14Checked: map['mosaicCMDSymptomsPlant14Checked'],
        leafDiscortionCMDSymptomsPlant14Checked: map['leafDiscortionCMDSymptomsPlant14Checked'],
        veinClearingCMDSymptomsPlant14Checked: map['veinClearingCMDSymptomsPlant14Checked'],
        chloroticBlotchCMDSymptomsPlant14Checked: map['chloroticBlotchCMDSymptomsPlant14Checked'],
        filiformsCMDSymptomsPlant14Checked: map['filiformsCMDSymptomsPlant14Checked'],
        diebackCMDSymptomsPlant14Checked: map['diebackCMDSymptomsPlant14Checked'],
        cmdAdditionalNotesPlant14Controller: map['cmdAdditionalNotesPlant14Controller'],
        selectedCBSDLeafSymptomSeverityPlant14: map['selectedCBSDLeafSymptomSeverityPlant14'],
        selectCBSDLeafSymptomLocationPlant14: map['selectCBSDLeafSymptomLocationPlant14'],
        selectedCBSDStemSymptomSeverityPlant14: map['selectedCBSDStemSymptomSeverityPlant14'],
        selectedCBSDRootSymptomSeverityPlant14: map['selectedCBSDRootSymptomSeverityPlant14'],
        cbsdAdditionalNotesPlant14Controller: map['cbsdAdditionalNotesPlant14Controller'],
        sbnPlant14Controller: map['sbnPlant14Controller'],
        msiPlant14Controller: map['msiPlant14Controller'],
        imagePath14: map['imagePath14'], // le chemin de l'image

        // Plant15
        plant15Name: map['plant15Name'],
        selectedPlant15Cultivar: map['selectedPlant15Cultivar'],
        whiteflyCountChoicePlant15: map['whiteflyCountChoicePlant15'],
        tnawl1Plant15Controller: map['tnawl1Plant15Controller'],
        tnawl2Plant15Controller: map['tnawl2Plant15Controller'],
        tnawl3Plant15Controller: map['tnawl3Plant15Controller'],
        tnawl4Plant15Controller: map['tnawl4Plant15Controller'],
        tnawl5Plant15Controller: map['tnawl5Plant15Controller'],
        selectedCmdSymptomSeverityPlant15: map['selectedCmdSymptomSeverityPlant15'],
        selectedCmdInfectionSourcePlant15: map['selectedCmdInfectionSourcePlant15'],
        selectedCmdLeafSymptomLocationPlant15: map['selectedCmdLeafSymptomLocationPlant15'],
        cmdSystemicityNISControllerPlant15: map['cmdSystemicityNISControllerPlant15'],
        cmdSystemicityTNSControllerPlant15: map['cmdSystemicityTNSControllerPlant15'],
        mosaicCMDSymptomsPlant15Checked: map['mosaicCMDSymptomsPlant15Checked'],
        leafDiscortionCMDSymptomsPlant15Checked: map['leafDiscortionCMDSymptomsPlant15Checked'],
        veinClearingCMDSymptomsPlant15Checked: map['veinClearingCMDSymptomsPlant15Checked'],
        chloroticBlotchCMDSymptomsPlant15Checked: map['chloroticBlotchCMDSymptomsPlant15Checked'],
        filiformsCMDSymptomsPlant15Checked: map['filiformsCMDSymptomsPlant15Checked'],
        diebackCMDSymptomsPlant15Checked: map['diebackCMDSymptomsPlant15Checked'],
        cmdAdditionalNotesPlant15Controller: map['cmdAdditionalNotesPlant15Controller'],
        selectedCBSDLeafSymptomSeverityPlant15: map['selectedCBSDLeafSymptomSeverityPlant15'],
        selectCBSDLeafSymptomLocationPlant15: map['selectCBSDLeafSymptomLocationPlant15'],
        selectedCBSDStemSymptomSeverityPlant15: map['selectedCBSDStemSymptomSeverityPlant15'],
        selectedCBSDRootSymptomSeverityPlant15: map['selectedCBSDRootSymptomSeverityPlant15'],
        cbsdAdditionalNotesPlant15Controller: map['cbsdAdditionalNotesPlant15Controller'],
        sbnPlant15Controller: map['sbnPlant15Controller'],
        msiPlant15Controller: map['msiPlant15Controller'],
        imagePath15: map['imagePath15'], // le chemin de l'image

        // Plant16
        plant16Name: map['plant16Name'],
        selectedPlant16Cultivar: map['selectedPlant16Cultivar'],
        whiteflyCountChoicePlant16: map['whiteflyCountChoicePlant16'],
        tnawl1Plant16Controller: map['tnawl1Plant16Controller'],
        tnawl2Plant16Controller: map['tnawl2Plant16Controller'],
        tnawl3Plant16Controller: map['tnawl3Plant16Controller'],
        tnawl4Plant16Controller: map['tnawl4Plant16Controller'],
        tnawl5Plant16Controller: map['tnawl5Plant16Controller'],
        selectedCmdSymptomSeverityPlant16: map['selectedCmdSymptomSeverityPlant16'],
        selectedCmdInfectionSourcePlant16: map['selectedCmdInfectionSourcePlant16'],
        selectedCmdLeafSymptomLocationPlant16: map['selectedCmdLeafSymptomLocationPlant16'],
        cmdSystemicityNISControllerPlant16: map['cmdSystemicityNISControllerPlant16'],
        cmdSystemicityTNSControllerPlant16: map['cmdSystemicityTNSControllerPlant16'],
        mosaicCMDSymptomsPlant16Checked: map['mosaicCMDSymptomsPlant16Checked'],
        leafDiscortionCMDSymptomsPlant16Checked: map['leafDiscortionCMDSymptomsPlant16Checked'],
        veinClearingCMDSymptomsPlant16Checked: map['veinClearingCMDSymptomsPlant16Checked'],
        chloroticBlotchCMDSymptomsPlant16Checked: map['chloroticBlotchCMDSymptomsPlant16Checked'],
        filiformsCMDSymptomsPlant16Checked: map['filiformsCMDSymptomsPlant16Checked'],
        diebackCMDSymptomsPlant16Checked: map['diebackCMDSymptomsPlant16Checked'],
        cmdAdditionalNotesPlant16Controller: map['cmdAdditionalNotesPlant16Controller'],
        selectedCBSDLeafSymptomSeverityPlant16: map['selectedCBSDLeafSymptomSeverityPlant16'],
        selectCBSDLeafSymptomLocationPlant16: map['selectCBSDLeafSymptomLocationPlant16'],
        selectedCBSDStemSymptomSeverityPlant16: map['selectedCBSDStemSymptomSeverityPlant16'],
        selectedCBSDRootSymptomSeverityPlant16: map['selectedCBSDRootSymptomSeverityPlant16'],
        cbsdAdditionalNotesPlant16Controller: map['cbsdAdditionalNotesPlant16Controller'],
        sbnPlant16Controller: map['sbnPlant16Controller'],
        msiPlant16Controller: map['msiPlant16Controller'],
        imagePath16: map['imagePath16'], // le chemin de l'image

        // Plant17
        plant17Name: map['plant17Name'],
        selectedPlant17Cultivar: map['selectedPlant17Cultivar'],
        whiteflyCountChoicePlant17: map['whiteflyCountChoicePlant17'],
        tnawl1Plant17Controller: map['tnawl1Plant17Controller'],
        tnawl2Plant17Controller: map['tnawl2Plant17Controller'],
        tnawl3Plant17Controller: map['tnawl3Plant17Controller'],
        tnawl4Plant17Controller: map['tnawl4Plant17Controller'],
        tnawl5Plant17Controller: map['tnawl5Plant17Controller'],
        selectedCmdSymptomSeverityPlant17: map['selectedCmdSymptomSeverityPlant17'],
        selectedCmdInfectionSourcePlant17: map['selectedCmdInfectionSourcePlant17'],
        selectedCmdLeafSymptomLocationPlant17: map['selectedCmdLeafSymptomLocationPlant17'],
        cmdSystemicityNISControllerPlant17: map['cmdSystemicityNISControllerPlant17'],
        cmdSystemicityTNSControllerPlant17: map['cmdSystemicityTNSControllerPlant17'],
        mosaicCMDSymptomsPlant17Checked: map['mosaicCMDSymptomsPlant17Checked'],
        leafDiscortionCMDSymptomsPlant17Checked: map['leafDiscortionCMDSymptomsPlant17Checked'],
        veinClearingCMDSymptomsPlant17Checked: map['veinClearingCMDSymptomsPlant17Checked'],
        chloroticBlotchCMDSymptomsPlant17Checked: map['chloroticBlotchCMDSymptomsPlant17Checked'],
        filiformsCMDSymptomsPlant17Checked: map['filiformsCMDSymptomsPlant17Checked'],
        diebackCMDSymptomsPlant17Checked: map['diebackCMDSymptomsPlant17Checked'],
        cmdAdditionalNotesPlant17Controller: map['cmdAdditionalNotesPlant17Controller'],
        selectedCBSDLeafSymptomSeverityPlant17: map['selectedCBSDLeafSymptomSeverityPlant17'],
        selectCBSDLeafSymptomLocationPlant17: map['selectCBSDLeafSymptomLocationPlant17'],
        selectedCBSDStemSymptomSeverityPlant17: map['selectedCBSDStemSymptomSeverityPlant17'],
        selectedCBSDRootSymptomSeverityPlant17: map['selectedCBSDRootSymptomSeverityPlant17'],
        cbsdAdditionalNotesPlant17Controller: map['cbsdAdditionalNotesPlant17Controller'],
        sbnPlant17Controller: map['sbnPlant17Controller'],
        msiPlant17Controller: map['msiPlant17Controller'],
        imagePath17: map['imagePath17'], // le chemin de l'image

        // Plant18
        plant18Name: map['plant18Name'],
        selectedPlant18Cultivar: map['selectedPlant18Cultivar'],
        whiteflyCountChoicePlant18: map['whiteflyCountChoicePlant18'],
        tnawl1Plant18Controller: map['tnawl1Plant18Controller'],
        tnawl2Plant18Controller: map['tnawl2Plant18Controller'],
        tnawl3Plant18Controller: map['tnawl3Plant18Controller'],
        tnawl4Plant18Controller: map['tnawl4Plant18Controller'],
        tnawl5Plant18Controller: map['tnawl5Plant18Controller'],
        selectedCmdSymptomSeverityPlant18: map['selectedCmdSymptomSeverityPlant18'],
        selectedCmdInfectionSourcePlant18: map['selectedCmdInfectionSourcePlant18'],
        selectedCmdLeafSymptomLocationPlant18: map['selectedCmdLeafSymptomLocationPlant18'],
        cmdSystemicityNISControllerPlant18: map['cmdSystemicityNISControllerPlant18'],
        cmdSystemicityTNSControllerPlant18: map['cmdSystemicityTNSControllerPlant18'],
        mosaicCMDSymptomsPlant18Checked: map['mosaicCMDSymptomsPlant18Checked'],
        leafDiscortionCMDSymptomsPlant18Checked: map['leafDiscortionCMDSymptomsPlant18Checked'],
        veinClearingCMDSymptomsPlant18Checked: map['veinClearingCMDSymptomsPlant18Checked'],
        chloroticBlotchCMDSymptomsPlant18Checked: map['chloroticBlotchCMDSymptomsPlant18Checked'],
        filiformsCMDSymptomsPlant18Checked: map['filiformsCMDSymptomsPlant18Checked'],
        diebackCMDSymptomsPlant18Checked: map['diebackCMDSymptomsPlant18Checked'],
        cmdAdditionalNotesPlant18Controller: map['cmdAdditionalNotesPlant18Controller'],
        selectedCBSDLeafSymptomSeverityPlant18: map['selectedCBSDLeafSymptomSeverityPlant18'],
        selectCBSDLeafSymptomLocationPlant18: map['selectCBSDLeafSymptomLocationPlant18'],
        selectedCBSDStemSymptomSeverityPlant18: map['selectedCBSDStemSymptomSeverityPlant18'],
        selectedCBSDRootSymptomSeverityPlant18: map['selectedCBSDRootSymptomSeverityPlant18'],
        cbsdAdditionalNotesPlant18Controller: map['cbsdAdditionalNotesPlant18Controller'],
        sbnPlant18Controller: map['sbnPlant18Controller'],
        msiPlant18Controller: map['msiPlant18Controller'],
        imagePath18: map['imagePath18'], // le chemin de l'image

        // Plant19
        plant19Name: map['plant19Name'],
        selectedPlant19Cultivar: map['selectedPlant19Cultivar'],
        whiteflyCountChoicePlant19: map['whiteflyCountChoicePlant19'],
        tnawl1Plant19Controller: map['tnawl1Plant19Controller'],
        tnawl2Plant19Controller: map['tnawl2Plant19Controller'],
        tnawl3Plant19Controller: map['tnawl3Plant19Controller'],
        tnawl4Plant19Controller: map['tnawl4Plant19Controller'],
        tnawl5Plant19Controller: map['tnawl5Plant19Controller'],
        selectedCmdSymptomSeverityPlant19: map['selectedCmdSymptomSeverityPlant19'],
        selectedCmdInfectionSourcePlant19: map['selectedCmdInfectionSourcePlant19'],
        selectedCmdLeafSymptomLocationPlant19: map['selectedCmdLeafSymptomLocationPlant19'],
        cmdSystemicityNISControllerPlant19: map['cmdSystemicityNISControllerPlant19'],
        cmdSystemicityTNSControllerPlant19: map['cmdSystemicityTNSControllerPlant19'],
        mosaicCMDSymptomsPlant19Checked: map['mosaicCMDSymptomsPlant19Checked'],
        leafDiscortionCMDSymptomsPlant19Checked: map['leafDiscortionCMDSymptomsPlant19Checked'],
        veinClearingCMDSymptomsPlant19Checked: map['veinClearingCMDSymptomsPlant19Checked'],
        chloroticBlotchCMDSymptomsPlant19Checked: map['chloroticBlotchCMDSymptomsPlant19Checked'],
        filiformsCMDSymptomsPlant19Checked: map['filiformsCMDSymptomsPlant19Checked'],
        diebackCMDSymptomsPlant19Checked: map['diebackCMDSymptomsPlant19Checked'],
        cmdAdditionalNotesPlant19Controller: map['cmdAdditionalNotesPlant19Controller'],
        selectedCBSDLeafSymptomSeverityPlant19: map['selectedCBSDLeafSymptomSeverityPlant19'],
        selectCBSDLeafSymptomLocationPlant19: map['selectCBSDLeafSymptomLocationPlant19'],
        selectedCBSDStemSymptomSeverityPlant19: map['selectedCBSDStemSymptomSeverityPlant19'],
        selectedCBSDRootSymptomSeverityPlant19: map['selectedCBSDRootSymptomSeverityPlant19'],
        cbsdAdditionalNotesPlant19Controller: map['cbsdAdditionalNotesPlant19Controller'],
        sbnPlant19Controller: map['sbnPlant19Controller'],
        msiPlant19Controller: map['msiPlant19Controller'],
        imagePath19: map['imagePath19'], // le chemin de l'image

        // Plant20
        plant20Name: map['plant20Name'],
        selectedPlant20Cultivar: map['selectedPlant20Cultivar'],
        whiteflyCountChoicePlant20: map['whiteflyCountChoicePlant20'],
        tnawl1Plant20Controller: map['tnawl1Plant20Controller'],
        tnawl2Plant20Controller: map['tnawl2Plant20Controller'],
        tnawl3Plant20Controller: map['tnawl3Plant20Controller'],
        tnawl4Plant20Controller: map['tnawl4Plant20Controller'],
        tnawl5Plant20Controller: map['tnawl5Plant20Controller'],
        selectedCmdSymptomSeverityPlant20: map['selectedCmdSymptomSeverityPlant20'],
        selectedCmdInfectionSourcePlant20: map['selectedCmdInfectionSourcePlant20'],
        selectedCmdLeafSymptomLocationPlant20: map['selectedCmdLeafSymptomLocationPlant20'],
        cmdSystemicityNISControllerPlant20: map['cmdSystemicityNISControllerPlant20'],
        cmdSystemicityTNSControllerPlant20: map['cmdSystemicityTNSControllerPlant20'],
        mosaicCMDSymptomsPlant20Checked: map['mosaicCMDSymptomsPlant20Checked'],
        leafDiscortionCMDSymptomsPlant20Checked: map['leafDiscortionCMDSymptomsPlant20Checked'],
        veinClearingCMDSymptomsPlant20Checked: map['veinClearingCMDSymptomsPlant20Checked'],
        chloroticBlotchCMDSymptomsPlant20Checked: map['chloroticBlotchCMDSymptomsPlant20Checked'],
        filiformsCMDSymptomsPlant20Checked: map['filiformsCMDSymptomsPlant20Checked'],
        diebackCMDSymptomsPlant20Checked: map['diebackCMDSymptomsPlant20Checked'],
        cmdAdditionalNotesPlant20Controller: map['cmdAdditionalNotesPlant20Controller'],
        selectedCBSDLeafSymptomSeverityPlant20: map['selectedCBSDLeafSymptomSeverityPlant20'],
        selectCBSDLeafSymptomLocationPlant20: map['selectCBSDLeafSymptomLocationPlant20'],
        selectedCBSDStemSymptomSeverityPlant20: map['selectedCBSDStemSymptomSeverityPlant20'],
        selectedCBSDRootSymptomSeverityPlant20: map['selectedCBSDRootSymptomSeverityPlant20'],
        cbsdAdditionalNotesPlant20Controller: map['cbsdAdditionalNotesPlant20Controller'],
        sbnPlant20Controller: map['sbnPlant20Controller'],
        msiPlant20Controller: map['msiPlant20Controller'],
        imagePath20: map['imagePath20'], // le chemin de l'image

        // Plant21
        plant21Name: map['plant21Name'],
        selectedPlant21Cultivar: map['selectedPlant21Cultivar'],
        whiteflyCountChoicePlant21: map['whiteflyCountChoicePlant21'],
        tnawl1Plant21Controller: map['tnawl1Plant21Controller'],
        tnawl2Plant21Controller: map['tnawl2Plant21Controller'],
        tnawl3Plant21Controller: map['tnawl3Plant21Controller'],
        tnawl4Plant21Controller: map['tnawl4Plant21Controller'],
        tnawl5Plant21Controller: map['tnawl5Plant21Controller'],
        selectedCmdSymptomSeverityPlant21: map['selectedCmdSymptomSeverityPlant21'],
        selectedCmdInfectionSourcePlant21: map['selectedCmdInfectionSourcePlant21'],
        selectedCmdLeafSymptomLocationPlant21: map['selectedCmdLeafSymptomLocationPlant21'],
        cmdSystemicityNISControllerPlant21: map['cmdSystemicityNISControllerPlant21'],
        cmdSystemicityTNSControllerPlant21: map['cmdSystemicityTNSControllerPlant21'],
        mosaicCMDSymptomsPlant21Checked: map['mosaicCMDSymptomsPlant21Checked'],
        leafDiscortionCMDSymptomsPlant21Checked: map['leafDiscortionCMDSymptomsPlant21Checked'],
        veinClearingCMDSymptomsPlant21Checked: map['veinClearingCMDSymptomsPlant21Checked'],
        chloroticBlotchCMDSymptomsPlant21Checked: map['chloroticBlotchCMDSymptomsPlant21Checked'],
        filiformsCMDSymptomsPlant21Checked: map['filiformsCMDSymptomsPlant21Checked'],
        diebackCMDSymptomsPlant21Checked: map['diebackCMDSymptomsPlant21Checked'],
        cmdAdditionalNotesPlant21Controller: map['cmdAdditionalNotesPlant21Controller'],
        selectedCBSDLeafSymptomSeverityPlant21: map['selectedCBSDLeafSymptomSeverityPlant21'],
        selectCBSDLeafSymptomLocationPlant21: map['selectCBSDLeafSymptomLocationPlant21'],
        selectedCBSDStemSymptomSeverityPlant21: map['selectedCBSDStemSymptomSeverityPlant21'],
        selectedCBSDRootSymptomSeverityPlant21: map['selectedCBSDRootSymptomSeverityPlant21'],
        cbsdAdditionalNotesPlant21Controller: map['cbsdAdditionalNotesPlant21Controller'],
        sbnPlant21Controller: map['sbnPlant21Controller'],
        msiPlant21Controller: map['msiPlant21Controller'],
        imagePath21: map['imagePath21'], // le chemin de l'image

        // Plant22
        plant22Name: map['plant22Name'],
        selectedPlant22Cultivar: map['selectedPlant22Cultivar'],
        whiteflyCountChoicePlant22: map['whiteflyCountChoicePlant22'],
        tnawl1Plant22Controller: map['tnawl1Plant22Controller'],
        tnawl2Plant22Controller: map['tnawl2Plant22Controller'],
        tnawl3Plant22Controller: map['tnawl3Plant22Controller'],
        tnawl4Plant22Controller: map['tnawl4Plant22Controller'],
        tnawl5Plant22Controller: map['tnawl5Plant22Controller'],
        selectedCmdSymptomSeverityPlant22: map['selectedCmdSymptomSeverityPlant22'],
        selectedCmdInfectionSourcePlant22: map['selectedCmdInfectionSourcePlant22'],
        selectedCmdLeafSymptomLocationPlant22: map['selectedCmdLeafSymptomLocationPlant22'],
        cmdSystemicityNISControllerPlant22: map['cmdSystemicityNISControllerPlant22'],
        cmdSystemicityTNSControllerPlant22: map['cmdSystemicityTNSControllerPlant22'],
        mosaicCMDSymptomsPlant22Checked: map['mosaicCMDSymptomsPlant22Checked'],
        leafDiscortionCMDSymptomsPlant22Checked: map['leafDiscortionCMDSymptomsPlant22Checked'],
        veinClearingCMDSymptomsPlant22Checked: map['veinClearingCMDSymptomsPlant22Checked'],
        chloroticBlotchCMDSymptomsPlant22Checked: map['chloroticBlotchCMDSymptomsPlant22Checked'],
        filiformsCMDSymptomsPlant22Checked: map['filiformsCMDSymptomsPlant22Checked'],
        diebackCMDSymptomsPlant22Checked: map['diebackCMDSymptomsPlant22Checked'],
        cmdAdditionalNotesPlant22Controller: map['cmdAdditionalNotesPlant22Controller'],
        selectedCBSDLeafSymptomSeverityPlant22: map['selectedCBSDLeafSymptomSeverityPlant22'],
        selectCBSDLeafSymptomLocationPlant22: map['selectCBSDLeafSymptomLocationPlant22'],
        selectedCBSDStemSymptomSeverityPlant22: map['selectedCBSDStemSymptomSeverityPlant22'],
        selectedCBSDRootSymptomSeverityPlant22: map['selectedCBSDRootSymptomSeverityPlant22'],
        cbsdAdditionalNotesPlant22Controller: map['cbsdAdditionalNotesPlant22Controller'],
        sbnPlant22Controller: map['sbnPlant22Controller'],
        msiPlant22Controller: map['msiPlant22Controller'],
        imagePath22: map['imagePath22'], // le chemin de l'image

        // Plant23
        plant23Name: map['plant23Name'],
        selectedPlant23Cultivar: map['selectedPlant23Cultivar'],
        whiteflyCountChoicePlant23: map['whiteflyCountChoicePlant23'],
        tnawl1Plant23Controller: map['tnawl1Plant23Controller'],
        tnawl2Plant23Controller: map['tnawl2Plant23Controller'],
        tnawl3Plant23Controller: map['tnawl3Plant23Controller'],
        tnawl4Plant23Controller: map['tnawl4Plant23Controller'],
        tnawl5Plant23Controller: map['tnawl5Plant23Controller'],
        selectedCmdSymptomSeverityPlant23: map['selectedCmdSymptomSeverityPlant23'],
        selectedCmdInfectionSourcePlant23: map['selectedCmdInfectionSourcePlant23'],
        selectedCmdLeafSymptomLocationPlant23: map['selectedCmdLeafSymptomLocationPlant23'],
        cmdSystemicityNISControllerPlant23: map['cmdSystemicityNISControllerPlant23'],
        cmdSystemicityTNSControllerPlant23: map['cmdSystemicityTNSControllerPlant23'],
        mosaicCMDSymptomsPlant23Checked: map['mosaicCMDSymptomsPlant23Checked'],
        leafDiscortionCMDSymptomsPlant23Checked: map['leafDiscortionCMDSymptomsPlant23Checked'],
        veinClearingCMDSymptomsPlant23Checked: map['veinClearingCMDSymptomsPlant23Checked'],
        chloroticBlotchCMDSymptomsPlant23Checked: map['chloroticBlotchCMDSymptomsPlant23Checked'],
        filiformsCMDSymptomsPlant23Checked: map['filiformsCMDSymptomsPlant23Checked'],
        diebackCMDSymptomsPlant23Checked: map['diebackCMDSymptomsPlant23Checked'],
        cmdAdditionalNotesPlant23Controller: map['cmdAdditionalNotesPlant23Controller'],
        selectedCBSDLeafSymptomSeverityPlant23: map['selectedCBSDLeafSymptomSeverityPlant23'],
        selectCBSDLeafSymptomLocationPlant23: map['selectCBSDLeafSymptomLocationPlant23'],
        selectedCBSDStemSymptomSeverityPlant23: map['selectedCBSDStemSymptomSeverityPlant23'],
        selectedCBSDRootSymptomSeverityPlant23: map['selectedCBSDRootSymptomSeverityPlant23'],
        cbsdAdditionalNotesPlant23Controller: map['cbsdAdditionalNotesPlant23Controller'],
        sbnPlant23Controller: map['sbnPlant23Controller'],
        msiPlant23Controller: map['msiPlantController'],
        imagePath23: map['imagePath23'], // le chemin de l'image

        // Plant24
        plant24Name: map['plant24Name'],
        selectedPlant24Cultivar: map['selectedPlant24Cultivar'],
        whiteflyCountChoicePlant24: map['whiteflyCountChoicePlant24'],
        tnawl1Plant24Controller: map['tnawl1Plant24Controller'],
        tnawl2Plant24Controller: map['tnawl2Plant24Controller'],
        tnawl3Plant24Controller: map['tnawl3Plant24Controller'],
        tnawl4Plant24Controller: map['tnawl4Plant24Controller'],
        tnawl5Plant24Controller: map['tnawl5Plant24Controller'],
        selectedCmdSymptomSeverityPlant24: map['selectedCmdSymptomSeverityPlant24'],
        selectedCmdInfectionSourcePlant24: map['selectedCmdInfectionSourcePlant24'],
        selectedCmdLeafSymptomLocationPlant24: map['selectedCmdLeafSymptomLocationPlant24'],
        cmdSystemicityNISControllerPlant24: map['cmdSystemicityNISControllerPlant24'],
        cmdSystemicityTNSControllerPlant24: map['cmdSystemicityTNSControllerPlant24'],
        mosaicCMDSymptomsPlant24Checked: map['mosaicCMDSymptomsPlant24Checked'],
        leafDiscortionCMDSymptomsPlant24Checked: map['leafDiscortionCMDSymptomsPlant24Checked'],
        veinClearingCMDSymptomsPlant24Checked: map['veinClearingCMDSymptomsPlant24Checked'],
        chloroticBlotchCMDSymptomsPlant24Checked: map['chloroticBlotchCMDSymptomsPlant24Checked'],
        filiformsCMDSymptomsPlant24Checked: map['filiformsCMDSymptomsPlant24Checked'],
        diebackCMDSymptomsPlant24Checked: map['diebackCMDSymptomsPlant24Checked'],
        cmdAdditionalNotesPlant24Controller: map['cmdAdditionalNotesPlant24Controller'],
        selectedCBSDLeafSymptomSeverityPlant24: map['selectedCBSDLeafSymptomSeverityPlant24'],
        selectCBSDLeafSymptomLocationPlant24: map['selectCBSDLeafSymptomLocationPlant24'],
        selectedCBSDStemSymptomSeverityPlant24: map['selectedCBSDStemSymptomSeverityPlant24'],
        selectedCBSDRootSymptomSeverityPlant24: map['selectedCBSDRootSymptomSeverityPlant24'],
        cbsdAdditionalNotesPlant24Controller: map['cbsdAdditionalNotesPlant24Controller'],
        sbnPlant24Controller: map['sbnPlant24Controller'],
        msiPlant24Controller: map['msiPlant24Controller'],
        imagePath24: map['imagePath24'], // le chemin de l'image

        // Plant25
        plant25Name: map['plant25Name'],
        selectedPlant25Cultivar: map['selectedPlant25Cultivar'],
        whiteflyCountChoicePlant25: map['whiteflyCountChoicePlant25'],
        tnawl1Plant25Controller: map['tnawl1Plant25Controller'],
        tnawl2Plant25Controller: map['tnawl2Plant25Controller'],
        tnawl3Plant25Controller: map['tnawl3Plant25Controller'],
        tnawl4Plant25Controller: map['tnawl4Plant25Controller'],
        tnawl5Plant25Controller: map['tnawl5Plant25Controller'],
        selectedCmdSymptomSeverityPlant25: map['selectedCmdSymptomSeverityPlant25'],
        selectedCmdInfectionSourcePlant25: map['selectedCmdInfectionSourcePlant25'],
        selectedCmdLeafSymptomLocationPlant25: map['selectedCmdLeafSymptomLocationPlant25'],
        cmdSystemicityNISControllerPlant25: map['cmdSystemicityNISControllerPlant25'],
        cmdSystemicityTNSControllerPlant25: map['cmdSystemicityTNSControllerPlant25'],
        mosaicCMDSymptomsPlant25Checked: map['mosaicCMDSymptomsPlant25Checked'],
        leafDiscortionCMDSymptomsPlant25Checked: map['leafDiscortionCMDSymptomsPlant25Checked'],
        veinClearingCMDSymptomsPlant25Checked: map['veinClearingCMDSymptomsPlant25Checked'],
        chloroticBlotchCMDSymptomsPlant25Checked: map['chloroticBlotchCMDSymptomsPlant25Checked'],
        filiformsCMDSymptomsPlant25Checked: map['filiformsCMDSymptomsPlant25Checked'],
        diebackCMDSymptomsPlant25Checked: map['diebackCMDSymptomsPlant25Checked'],
        cmdAdditionalNotesPlant25Controller: map['cmdAdditionalNotesPlant25Controller'],
        selectedCBSDLeafSymptomSeverityPlant25: map['selectedCBSDLeafSymptomSeverityPlant25'],
        selectCBSDLeafSymptomLocationPlant25: map['selectCBSDLeafSymptomLocationPlant25'],
        selectedCBSDStemSymptomSeverityPlant25: map['selectedCBSDStemSymptomSeverityPlant25'],
        selectedCBSDRootSymptomSeverityPlant25: map['selectedCBSDRootSymptomSeverityPlant25'],
        cbsdAdditionalNotesPlant25Controller: map['cbsdAdditionalNotesPlant25Controller'],
        sbnPlant25Controller: map['sbnPlant25Controller'],
        msiPlant25Controller: map['msiPlant25Controller'],
        imagePath25: map['imagePath25'], // le chemin de l'image

        // Plant26
        plant26Name: map['plant26Name'],
        selectedPlant26Cultivar: map['selectedPlant26Cultivar'],
        whiteflyCountChoicePlant26: map['whiteflyCountChoicePlant26'],
        tnawl1Plant26Controller: map['tnawl1Plant26Controller'],
        tnawl2Plant26Controller: map['tnawl2Plant26Controller'],
        tnawl3Plant26Controller: map['tnawl3Plant26Controller'],
        tnawl4Plant26Controller: map['tnawl4Plant26Controller'],
        tnawl5Plant26Controller: map['tnawl5Plant26Controller'],
        selectedCmdSymptomSeverityPlant26: map['selectedCmdSymptomSeverityPlant26'],
        selectedCmdInfectionSourcePlant26: map['selectedCmdInfectionSourcePlant26'],
        selectedCmdLeafSymptomLocationPlant26: map['selectedCmdLeafSymptomLocationPlant26'],
        cmdSystemicityNISControllerPlant26: map['cmdSystemicityNISControllerPlant26'],
        cmdSystemicityTNSControllerPlant26: map['cmdSystemicityTNSControllerPlant26'],
        mosaicCMDSymptomsPlant26Checked: map['mosaicCMDSymptomsPlant26Checked'],
        leafDiscortionCMDSymptomsPlant26Checked: map['leafDiscortionCMDSymptomsPlant26Checked'],
        veinClearingCMDSymptomsPlant26Checked: map['veinClearingCMDSymptomsPlant26Checked'],
        chloroticBlotchCMDSymptomsPlant26Checked: map['chloroticBlotchCMDSymptomsPlant26Checked'],
        filiformsCMDSymptomsPlant26Checked: map['filiformsCMDSymptomsPlant26Checked'],
        diebackCMDSymptomsPlant26Checked: map['diebackCMDSymptomsPlant26Checked'],
        cmdAdditionalNotesPlant26Controller: map['cmdAdditionalNotesPlant26Controller'],
        selectedCBSDLeafSymptomSeverityPlant26: map['selectedCBSDLeafSymptomSeverityPlant26'],
        selectCBSDLeafSymptomLocationPlant26: map['selectCBSDLeafSymptomLocationPlant26'],
        selectedCBSDStemSymptomSeverityPlant26: map['selectedCBSDStemSymptomSeverityPlant26'],
        selectedCBSDRootSymptomSeverityPlant26: map['selectedCBSDRootSymptomSeverityPlant26'],
        cbsdAdditionalNotesPlant26Controller: map['cbsdAdditionalNotesPlant26Controller'],
        sbnPlant26Controller: map['sbnPlant26Controller'],
        msiPlant26Controller: map['msiPlant26Controller'],
        imagePath26: map['imagePath26'], // le chemin de l'image

        // Plant27
        plant27Name: map['plant27Name'],
        selectedPlant27Cultivar: map['selectedPlant27Cultivar'],
        whiteflyCountChoicePlant27: map['whiteflyCountChoicePlant27'],
        tnawl1Plant27Controller: map['tnawl1Plant27Controller'],
        tnawl2Plant27Controller: map['tnawl2Plant27Controller'],
        tnawl3Plant27Controller: map['tnawl3Plant27Controller'],
        tnawl4Plant27Controller: map['tnawl4Plant27Controller'],
        tnawl5Plant27Controller: map['tnawl5Plant27Controller'],
        selectedCmdSymptomSeverityPlant27: map['selectedCmdSymptomSeverityPlant27'],
        selectedCmdInfectionSourcePlant27: map['selectedCmdInfectionSourcePlant27'],
        selectedCmdLeafSymptomLocationPlant27: map['selectedCmdLeafSymptomLocationPlant27'],
        cmdSystemicityNISControllerPlant27: map['cmdSystemicityNISControllerPlant27'],
        cmdSystemicityTNSControllerPlant27: map['cmdSystemicityTNSControllerPlant27'],
        mosaicCMDSymptomsPlant27Checked: map['mosaicCMDSymptomsPlant27Checked'],
        leafDiscortionCMDSymptomsPlant27Checked: map['leafDiscortionCMDSymptomsPlant27Checked'],
        veinClearingCMDSymptomsPlant27Checked: map['veinClearingCMDSymptomsPlant27Checked'],
        chloroticBlotchCMDSymptomsPlant27Checked: map['chloroticBlotchCMDSymptomsPlant27Checked'],
        filiformsCMDSymptomsPlant27Checked: map['filiformsCMDSymptomsPlant27Checked'],
        diebackCMDSymptomsPlant27Checked: map['diebackCMDSymptomsPlant27Checked'],
        cmdAdditionalNotesPlant27Controller: map['cmdAdditionalNotesPlant27Controller'],
        selectedCBSDLeafSymptomSeverityPlant27: map['selectedCBSDLeafSymptomSeverityPlant27'],
        selectCBSDLeafSymptomLocationPlant27: map['selectCBSDLeafSymptomLocationPlant27'],
        selectedCBSDStemSymptomSeverityPlant27: map['selectedCBSDStemSymptomSeverityPlant27'],
        selectedCBSDRootSymptomSeverityPlant27: map['selectedCBSDRootSymptomSeverityPlant27'],
        cbsdAdditionalNotesPlant27Controller: map['cbsdAdditionalNotesPlant27Controller'],
        sbnPlant27Controller: map['sbnPlant27Controller'],
        msiPlant27Controller: map['msiPlant27Controller'],
        imagePath27: map['imagePath27'], // le chemin de l'image

        // Plant28
        plant28Name: map['plant28Name'],
        selectedPlant28Cultivar: map['selectedPlant28Cultivar'],
        whiteflyCountChoicePlant28: map['whiteflyCountChoicePlant28'],
        tnawl1Plant28Controller: map['tnawl1Plant28Controller'],
        tnawl2Plant28Controller: map['tnawl2Plant28Controller'],
        tnawl3Plant28Controller: map['tnawl3Plant28Controller'],
        tnawl4Plant28Controller: map['tnawl4Plant28Controller'],
        tnawl5Plant28Controller: map['tnawl5Plant28Controller'],
        selectedCmdSymptomSeverityPlant28: map['selectedCmdSymptomSeverityPlant28'],
        selectedCmdInfectionSourcePlant28: map['selectedCmdInfectionSourcePlant28'],
        selectedCmdLeafSymptomLocationPlant28: map['selectedCmdLeafSymptomLocationPlant28'],
        cmdSystemicityNISControllerPlant28: map['cmdSystemicityNISControllerPlant28'],
        cmdSystemicityTNSControllerPlant28: map['cmdSystemicityTNSControllerPlant28'],
        mosaicCMDSymptomsPlant28Checked: map['mosaicCMDSymptomsPlant28Checked'],
        leafDiscortionCMDSymptomsPlant28Checked: map['leafDiscortionCMDSymptomsPlant28Checked'],
        veinClearingCMDSymptomsPlant28Checked: map['veinClearingCMDSymptomsPlant28Checked'],
        chloroticBlotchCMDSymptomsPlant28Checked: map['chloroticBlotchCMDSymptomsPlant28Checked'],
        filiformsCMDSymptomsPlant28Checked: map['filiformsCMDSymptomsPlant28Checked'],
        diebackCMDSymptomsPlant28Checked: map['diebackCMDSymptomsPlant28Checked'],
        cmdAdditionalNotesPlant28Controller: map['cmdAdditionalNotesPlant28Controller'],
        selectedCBSDLeafSymptomSeverityPlant28: map['selectedCBSDLeafSymptomSeverityPlant28'],
        selectCBSDLeafSymptomLocationPlant28: map['selectCBSDLeafSymptomLocationPlant28'],
        selectedCBSDStemSymptomSeverityPlant28: map['selectedCBSDStemSymptomSeverityPlant28'],
        selectedCBSDRootSymptomSeverityPlant28: map['selectedCBSDRootSymptomSeverityPlant28'],
        cbsdAdditionalNotesPlant28Controller: map['cbsdAdditionalNotesPlant28Controller'],
        sbnPlant28Controller: map['sbnPlant28Controller'],
        msiPlant28Controller: map['msiPlant28Controller'],
        imagePath28: map['imagePath28'], // le chemin de l'image

        // Plant29
        plant29Name: map['plant29Name'],
        selectedPlant29Cultivar: map['selectedPlant29Cultivar'],
        whiteflyCountChoicePlant29: map['whiteflyCountChoicePlant29'],
        tnawl1Plant29Controller: map['tnawl1Plant29Controller'],
        tnawl2Plant29Controller: map['tnawl2Plant29Controller'],
        tnawl3Plant29Controller: map['tnawl3Plant29Controller'],
        tnawl4Plant29Controller: map['tnawl4Plant29Controller'],
        tnawl5Plant29Controller: map['tnawl5Plant29Controller'],
        selectedCmdSymptomSeverityPlant29: map['selectedCmdSymptomSeverityPlant29'],
        selectedCmdInfectionSourcePlant29: map['selectedCmdInfectionSourcePlant29'],
        selectedCmdLeafSymptomLocationPlant29: map['selectedCmdLeafSymptomLocationPlant29'],
        cmdSystemicityNISControllerPlant29: map['cmdSystemicityNISControllerPlant29'],
        cmdSystemicityTNSControllerPlant29: map['cmdSystemicityTNSControllerPlant29'],
        mosaicCMDSymptomsPlant29Checked: map['mosaicCMDSymptomsPlant29Checked'],
        leafDiscortionCMDSymptomsPlant29Checked: map['leafDiscortionCMDSymptomsPlant29Checked'],
        veinClearingCMDSymptomsPlant29Checked: map['veinClearingCMDSymptomsPlant29Checked'],
        chloroticBlotchCMDSymptomsPlant29Checked: map['chloroticBlotchCMDSymptomsPlant29Checked'],
        filiformsCMDSymptomsPlant29Checked: map['filiformsCMDSymptomsPlant29Checked'],
        diebackCMDSymptomsPlant29Checked: map['diebackCMDSymptomsPlant29Checked'],
        cmdAdditionalNotesPlant29Controller: map['cmdAdditionalNotesPlant29Controller'],
        selectedCBSDLeafSymptomSeverityPlant29: map['selectedCBSDLeafSymptomSeverityPlant29'],
        selectCBSDLeafSymptomLocationPlant29: map['selectCBSDLeafSymptomLocationPlant29'],
        selectedCBSDStemSymptomSeverityPlant29: map['selectedCBSDStemSymptomSeverityPlant29'],
        selectedCBSDRootSymptomSeverityPlant29: map['selectedCBSDRootSymptomSeverityPlant29'],
        cbsdAdditionalNotesPlant29Controller: map['cbsdAdditionalNotesPlant29Controller'],
        sbnPlant29Controller: map['sbnPlant29Controller'],
        msiPlant29Controller: map['msiPlant29Controller'],
        imagePath29: map['imagePath29'], // le chemin de l'image

        // Plant30
        plant30Name: map['plant30Name'],
        selectedPlant30Cultivar: map['selectedPlant30Cultivar'],
        whiteflyCountChoicePlant30: map['whiteflyCountChoicePlant30'],
        tnawl1Plant30Controller: map['tnawl1Plant30Controller'],
        tnawl2Plant30Controller: map['tnawl2Plant30Controller'],
        tnawl3Plant30Controller: map['tnawl3Plant30Controller'],
        tnawl4Plant30Controller: map['tnawl4Plant30Controller'],
        tnawl5Plant30Controller: map['tnawl5Plant30Controller'],
        selectedCmdSymptomSeverityPlant30: map['selectedCmdSymptomSeverityPlant30'],
        selectedCmdInfectionSourcePlant30: map['selectedCmdInfectionSourcePlant30'],
        selectedCmdLeafSymptomLocationPlant30: map['selectedCmdLeafSymptomLocationPlant30'],
        cmdSystemicityNISControllerPlant30: map['cmdSystemicityNISControllerPlant30'],
        cmdSystemicityTNSControllerPlant30: map['cmdSystemicityTNSControllerPlant30'],
        mosaicCMDSymptomsPlant30Checked: map['mosaicCMDSymptomsPlant30Checked'],
        leafDiscortionCMDSymptomsPlant30Checked: map['leafDiscortionCMDSymptomsPlant30Checked'],
        veinClearingCMDSymptomsPlant30Checked: map['veinClearingCMDSymptomsPlant30Checked'],
        chloroticBlotchCMDSymptomsPlant30Checked: map['chloroticBlotchCMDSymptomsPlant30Checked'],
        filiformsCMDSymptomsPlant30Checked: map['filiformsCMDSymptomsPlant30Checked'],
        diebackCMDSymptomsPlant30Checked: map['diebackCMDSymptomsPlant30Checked'],
        cmdAdditionalNotesPlant30Controller: map['cmdAdditionalNotesPlant30Controller'],
        selectedCBSDLeafSymptomSeverityPlant30: map['selectedCBSDLeafSymptomSeverityPlant30'],
        selectCBSDLeafSymptomLocationPlant30: map['selectCBSDLeafSymptomLocationPlant30'],
        selectedCBSDStemSymptomSeverityPlant30: map['selectedCBSDStemSymptomSeverityPlant30'],
        selectedCBSDRootSymptomSeverityPlant30: map['selectedCBSDRootSymptomSeverityPlant30'],
        cbsdAdditionalNotesPlant30Controller: map['cbsdAdditionalNotesPlant30Controller'],
        sbnPlant30Controller: map['sbnPlant30Controller'],
        msiPlant30Controller: map['msiPlant30Controller'],
        imagePath30: map['imagePath30'], // le chemin de l'image

        // Clé Etrangère
        crop_id: map['crop_id'],
        disease_id: map['disease_id']);
  }
}

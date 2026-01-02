class SurveyBananaModel {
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
  String? dciController;
  String? fnController;
  String? formattedDatePage1;
  String? formattedTime;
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
  int? agroZone;
  String? falGPSController;
  String? dtslfsController;
  String? ncfpslfsController;
  String? cropAgeController;
  String? interWithinFieldController;
  String? cropAroundFieldController;
  int? managedUnmanaged;
  int? weediness;
  String? productionType;
  String? otherProductionTypeController;
  String? afsController;
  String? selectedFieldAreaUnit;
  String? imageFarmPath;

  //Plant01
  int? totalSuckerNumberPlant1Controller;
  int? surveyedSuckerPlant1Controller;
  String? selectedOptionDiseaseStatePlant1;
  String? no_symptomsPlant1;
  String? bunchingPlant1;
  String? dotDashSymptomsOnLeavesPlant1;
  String? dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked;
  String? selectedOptionSeverityScorePlant1;
  String? selectedOptionVarietyPlant1;
  String? localVarietyOtherPlant1Controller;
  String? selectedImagePlant1Path;
  String? selectedImagePlant1Size;
  int? numberOfWinglessColoniesLeafSheathPlant1;
  int? numberOfWingedColoniesLeafSheathPlant1;
  int? numberOfWinglessColoniesNeckPlant1;
  int? numberOfWingedColoniesNeckPlant1;
  int? numberOfWinglessColoniesBaseOfPseudostemPlant1;
  int? numberOfWingedColoniesBaseOfPseudostemPlant1;
  String? selectedOptionCMVPlant1;
  String? selectedOptionBSVPlant1;
  String? selectedOptionBXWPlant1;
  String? selectedOptionSigatokaPlant1;
  String? selectedOptionFusariumWiltPlant1;
  String? sampleCollectedPlant1Controller;
  //Constructor
  SurveyBananaModel({
    //InfoGeneral
    this.id,
    this.isSynced = false, // Valeur par défaut à false
    this.user_id,
    required this.tmController,
    this.lfssController,
    this.lfsfController,
    this.dciController,
    this.fnController,
    this.formattedDatePage1,
    this.formattedTime,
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
    this.agroZone,
    this.falGPSController,
    this.dtslfsController,
    this.ncfpslfsController,
    this.cropAgeController,
    this.interWithinFieldController,
    this.cropAroundFieldController,
    this.managedUnmanaged,
    this.weediness,
    this.productionType,
    this.afsController,
    this.selectedFieldAreaUnit,
    this.otherProductionTypeController,
    this.imageFarmPath,
    required this.crop_id,
    required this.disease_id,
    // Plant01
    this.totalSuckerNumberPlant1Controller,
    this.surveyedSuckerPlant1Controller,
    this.selectedOptionDiseaseStatePlant1,
    this.no_symptomsPlant1,
    this.bunchingPlant1,
    this.dotDashSymptomsOnLeavesPlant1,
    this.dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked,
    this.selectedOptionSeverityScorePlant1,
    this.selectedOptionVarietyPlant1,
    this.localVarietyOtherPlant1Controller,
    this.selectedImagePlant1Path,
    this.selectedImagePlant1Size,
    this.numberOfWinglessColoniesLeafSheathPlant1,
    this.numberOfWingedColoniesLeafSheathPlant1,
    this.numberOfWinglessColoniesNeckPlant1,
    this.numberOfWingedColoniesNeckPlant1,
    this.numberOfWinglessColoniesBaseOfPseudostemPlant1,
    this.numberOfWingedColoniesBaseOfPseudostemPlant1,
    this.selectedOptionCMVPlant1,
    this.selectedOptionBSVPlant1,
    this.selectedOptionBXWPlant1,
    this.selectedOptionSigatokaPlant1,
    this.selectedOptionFusariumWiltPlant1,
    this.sampleCollectedPlant1Controller,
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
        // Clé Etrangère
        crop_id: map['crop_id'],
        disease_id: map['disease_id'],
        //Plant01
        totalSuckerNumberPlant1Controller:
            map['totalSuckerNumberPlant1Controller'],
        surveyedSuckerPlant1Controller: map['surveyedSuckerPlant1Controller'],
        selectedOptionDiseaseStatePlant1:
            map['selectedOptionDiseaseStatePlant1'],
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
        numberOfWingedColoniesNeckPlant1:
            map['numberOfWingedColoniesNeckPlant1'],
        numberOfWinglessColoniesBaseOfPseudostemPlant1:
            map['numberOfWinglessColoniesBaseOfPseudostemPlant1'],
        numberOfWingedColoniesBaseOfPseudostemPlant1:
            map['numberOfWingedColoniesBaseOfPseudostemPlant1'],
        selectedOptionCMVPlant1: map['selectedOptionCMVPlant1'],
        selectedOptionBSVPlant1: map['selectedOptionBSVPlant1'],
        selectedOptionBXWPlant1: map['selectedOptionBXWPlant1'],
        selectedOptionSigatokaPlant1: map['selectedOptionSigatokaPlant1'],
        selectedOptionFusariumWiltPlant1:
            map['selectedOptionFusariumWiltPlant1'],
        sampleCollectedPlant1Controller:
            map['sampleCollectedPlant1Controller']);
  }
}

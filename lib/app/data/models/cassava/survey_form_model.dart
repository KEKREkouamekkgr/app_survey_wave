import 'package:wave_center/app/data/models/cassava/survey_cassava_farmAttributes_model.dart';

class SurveyFormModel {
  // Farm
  // Crop
  final int cropId;
  // Disease
  final int diseaseId;
  final String? fieldID;
  final String? lfssController;
  final String? lfsfController;
  final String? formattedDatePage1;
  final String? formattedTime;
  final String? spaGPSAutoController;
  final String? latGPSAutoController;
  final String? longGPSAutoController;
  final String? altPSAutoController;
  final String? preGPSAutoController;
  final String? selectedOptionNorthSouth;
  final String? dlaController;
  final String? selectedOptionEastWest;
  final String? dloController;
  final String? dtslfsController;

  // Farm Attribute
  final List<FarmAttributesModel> farmAttributes;

  // Plant
  final String? plantName;

  // Plant Attribute
  final String? plantAttrColumnName;
  final String? plantAttrColumnValue;
  final String? plantAttrColumnType;

  SurveyFormModel({
    required this.cropId,
    required this.diseaseId,
    this.fieldID,
    this.lfssController,
    this.lfsfController,
    this.formattedDatePage1,
    this.formattedTime,
    this.spaGPSAutoController,
    this.latGPSAutoController,
    this.longGPSAutoController,
    this.altPSAutoController,
    this.preGPSAutoController,
    this.selectedOptionNorthSouth,
    this.dlaController,
    this.selectedOptionEastWest,
    this.dloController,
    this.dtslfsController,
    required this.farmAttributes,
    this.plantName,
    this.plantAttrColumnName,
    this.plantAttrColumnValue,
    this.plantAttrColumnType,
  });

  Map<String, dynamic> toMap() {
    return {
      'crop_id': cropId,
      'disease_id': diseaseId,
      'field_ID': fieldID,
      'lfssController': lfssController,
      'lfsfController': lfsfController,
      'formattedDatePage1': formattedDatePage1,
      'formattedTime': formattedTime,
      'spaGPSAutoController': spaGPSAutoController,
      'latGPSAutoController': latGPSAutoController,
      'longGPSAutoController': longGPSAutoController,
      'altPSAutoController': altPSAutoController,
      'preGPSAutoController': preGPSAutoController,
      'selectedOptionNorthSouth': selectedOptionNorthSouth,
      'dlaController': dlaController,
      'selectedOptionEastWest': selectedOptionEastWest,
      'dloController': dloController,
      'dtslfsController': dtslfsController,

      'plantName': plantName,
      'plantAttrColumnName': plantAttrColumnName,
      'plantAttrColumnValue': plantAttrColumnValue,
      'plantAttrColumnType': plantAttrColumnType,
    };
  }
}

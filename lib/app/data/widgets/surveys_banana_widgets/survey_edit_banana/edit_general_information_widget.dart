import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_farm.dart';
import '../../../../modules/surveys_banana_modules/editSurveysBanana/controllers/edit_gestion_surveys_banana_controller.dart';
import '../../../../utils/functions.dart';

class EditGeneralInformationWidgetBanana extends StatefulWidget {
  const EditGeneralInformationWidgetBanana({super.key});

  @override
  State<EditGeneralInformationWidgetBanana> createState() =>
      _EditGeneralInformationWidgetBananaState();
}

class _EditGeneralInformationWidgetBananaState
    extends State<EditGeneralInformationWidgetBanana> {
  final FocusNode _focusNode = FocusNode();
  final FocusNode _focusNode1 = FocusNode();
  final FocusNode _focusNode2 = FocusNode();
  final FocusNode _focusNode3 = FocusNode();
  final FocusNode _focusNode4 = FocusNode();
  final FocusNode _focusNode5 = FocusNode();
  final FocusNode _focusNode6 = FocusNode();
  final FocusNode _focusNode7 = FocusNode();
  final FocusNode _focusNode8 = FocusNode();
  final FocusNode _focusNode9 = FocusNode();
  final FocusNode _focusNode10 = FocusNode();
  final FocusNode _focusNode11 = FocusNode();
  final FocusNode _focusNode12 = FocusNode();
  final FocusNode _focusNode13 = FocusNode();
  final FocusNode _focusNode14 = FocusNode();
  final FocusNode _focusNode15 = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    _focusNode1.dispose();
    _focusNode2.dispose();
    _focusNode3.dispose();
    _focusNode4.dispose();
    _focusNode5.dispose();
    _focusNode6.dispose();
    _focusNode7.dispose();
    _focusNode8.dispose();
    _focusNode9.dispose();
    _focusNode10.dispose();
    _focusNode11.dispose();
    _focusNode12.dispose();
    _focusNode13.dispose();
    _focusNode14.dispose();
    _focusNode15.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    EditGestionSurveysBananaController editGestionSurveysBananaController =
        Get.put(EditGestionSurveysBananaController());

    final EditImagePickerFarmController editImagePickerFarmController =
        Get.put(EditImagePickerFarmController());

    return SingleChildScrollView(
      child: Column(children: [
        // Page 1
        SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "BBTD".tr,
                  style: TextStyle(
                    fontSize: 22.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blueFormColor, // Couleur du texte
                    letterSpacing: 1.1, // Espacement des lettres
                    decoration: TextDecoration.underline, // Souligner le texte
                  ),
                ),
                SizedBox(
                  height: 45.0,
                ),
                TextFormField(
                  focusNode: _focusNode,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode1);
                  },
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.tmController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'tm'.tr;
                    }
                    if (value.contains('@') ||
                        value.contains('.') ||
                        value.contains('[') ||
                        value.contains(']')) {
                      return 'tm'.tr;
                    } else {
                      return null;
                    }
                  },
                  readOnly: false, // ⬅️ faut le laisser éditable si vide
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  onChanged: (val) {
                    // Sauvegarde à chaque modification
                    editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .saveTmController();
                  },
                  decoration: InputDecoration(
                    labelText: 'tm'.tr,
                    prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                    border: OutlineInputBorder(),
                    hintText: 'tm'.tr,
                    filled: true,
                    fillColor: Colors.grey[300],
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  focusNode: _focusNode1,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode2);
                  },
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.lfssController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'field_empty'.tr;
                    }
                    if (value.contains('@') ||
                        value.contains('.') ||
                        value.contains('[') ||
                        value.contains(']')) {
                      return 'field_invalid'.tr;
                    } else {
                      return null;
                    }
                  },
                  readOnly: true,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  enabled: true,
                  decoration: InputDecoration(
                    labelText: 'lead_field_surname'.tr,
                    prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                    border: OutlineInputBorder(),
                    hintText: 'lead_field_surname_hint'.tr,
                    // 🎨 FOND GRIS
                    filled: true,
                    fillColor: Colors.grey[
                        300], // Tu peux essayer aussi Colors.grey.shade300
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  enabled: true,
                  focusNode: _focusNode2,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode3);
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.lfsfController,
                  decoration: InputDecoration(
                    labelText: 'lead_field_forename'.tr,
                    prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                    border: OutlineInputBorder(),
                    hintText: 'lead_field_forename_hint'.tr,
                    // 🎨 FOND GRIS
                    filled: true,
                    fillColor: Colors.grey[
                        300], // Tu peux essayer aussi Colors.grey.shade300
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  enabled: true,
                  focusNode: _focusNode3,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode4);
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.dciController,
                  decoration: InputDecoration(
                    labelText: 'dataCi'.tr,
                    prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                    border: OutlineInputBorder(),
                    hintText: 'dataCi'.tr,
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  focusNode: _focusNode4,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode5);
                  },
                  enabled: true,
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.fnController,
                  decoration: InputDecoration(
                    labelText: 'field_number'.tr,
                    prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                    border: OutlineInputBorder(),
                    hintText: 'field_number_hint'.tr,
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                Obx(
                  () => TextFormField(
                    focusNode: _focusNode5,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusNode6);
                    },
                    readOnly: true,
                    onTap: () => Functions.selectDatePage1(context),
                    decoration: InputDecoration(
                      labelText: 'date_of_survey'.tr,
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                      hintText: 'date_of_survey_hint'.tr,
                    ),
                    controller: TextEditingController(
                      text: editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .formattedDatePage1, // Affiche la date formatée
                    ),
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                Obx(
                  () => TextFormField(
                    focusNode: _focusNode6,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusNode7);
                    },
                    readOnly: true,
                    onTap: () => Functions.selectTimePage1(context),
                    decoration: InputDecoration(
                      labelText: 'time_of_survey'.tr,
                      prefixIcon: Icon(Icons.access_time),
                      border: OutlineInputBorder(),
                      hintText: 'time_of_survey_hint'.tr,
                    ),
                    controller: TextEditingController(
                      text: editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .formattedTime, // Affiche l'heure formatée
                    ),
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                SizedBox(
                  height: 25.0,
                ),
                Text('gps_coordinates_title'.tr,
                    style: TextStyle(
                      fontSize: 16.0, // Taille de police
                      fontWeight: FontWeight.bold, // Style en gras
                      color: AppColors.blueFormColor, // Couleur du texte
                      letterSpacing: 1.1, // Espacement des lettres
                    )),
                Text('gps_coordinates_desc'.tr,
                    style: TextStyle(
                      fontSize: 13.0, // Taille de police
                      fontWeight: FontWeight.bold, // Style en gras
                      color: AppColors.blackWaveColor, // Couleur du texte
                      letterSpacing: 1.1, // Espacement des lettres
                    )),
                SizedBox(
                  height: 25.0,
                ),
                //
                Obx(() {
                  // Met à jour le TextFormField avec l'adresse obtenue
                  return Column(
                    children: [
                      TextFormField(
                        controller: TextEditingController(
                            text:
                                '${editGestionSurveysBananaController.editGeneralInformationBananaController.spaGPSAutoController.value}'),
                        decoration: InputDecoration(
                          labelText: 'place_or_address'.tr,
                          prefixIcon: Icon(Icons.location_on),
                          border: OutlineInputBorder(),
                          hintText: 'search_for_place_or_address'.tr,
                        ),
                        readOnly: true, // Empêche la modification manuelle
                      ),
                      SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: TextEditingController(
                            text:
                                '${editGestionSurveysBananaController.editGeneralInformationBananaController.latGPSAutoController.value}'),
                        keyboardType: TextInputType.text,
                        readOnly: true,
                        decoration: InputDecoration(
                            labelText: 'latitude'.tr,
                            prefixIcon:
                                Icon(FontAwesomeIcons.locationCrosshairs),
                            border: OutlineInputBorder(),
                            hintText: 'latitude'.tr),
                      ),
                      SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: TextEditingController(
                            text:
                                '${editGestionSurveysBananaController.editGeneralInformationBananaController.longGPSAutoController.value}'),
                        readOnly: true,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            labelText: 'longitude'.tr,
                            prefixIcon:
                                Icon(FontAwesomeIcons.locationCrosshairs),
                            border: OutlineInputBorder(),
                            hintText: 'longitude'.tr),
                      ),
                      SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: TextEditingController(
                            text:
                                '${editGestionSurveysBananaController.editGeneralInformationBananaController.altGPSAutoController.value}'),
                        readOnly: true,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            labelText: 'Altitude'.tr,
                            prefixIcon:
                                Icon(FontAwesomeIcons.locationCrosshairs),
                            border: OutlineInputBorder(),
                            hintText: 'Altitude'.tr),
                      ),
                      SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: TextEditingController(
                            text:
                                '${editGestionSurveysBananaController.editGeneralInformationBananaController.accGPSAutoController.value}'),
                        readOnly: true,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            labelText: 'Précision'.tr,
                            prefixIcon:
                                Icon(FontAwesomeIcons.locationCrosshairs),
                            border: OutlineInputBorder(),
                            hintText: 'Précision'.tr),
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),

        SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "manual_coordinates".tr,
                  style: TextStyle(
                    fontSize: 22.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blueFormColor, // Couleur du texte
                    letterSpacing: 1.1, // Espacement des lettres
                    decoration: TextDecoration.underline, // Souligner le texte
                  ),
                ),
                SizedBox(
                  height: 15,
                ),
                Text(
                  "Latitude",
                  style: TextStyle(
                    fontSize: 20.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blueFormColor, // Couleur du texte
                    letterSpacing: 1.1, // Espacement des lettres
                  ),
                ),
                SizedBox(
                  height: 15.0,
                ),
                Text(
                  "latitude_hemisphere".tr,
                  style: TextStyle(
                    fontSize: 16.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blackWaveColor, // Couleur du texte
                    letterSpacing: 1.1, // Espacement des lettres
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("north".tr),
                    value: "North",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("south".tr),
                    value: "South",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.dlaController,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'degrees_latitude'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.locationDot),
                      border: OutlineInputBorder(),
                      hintText: 'degrees_latitude_hint'.tr),
                ),
                SizedBox(
                  height: 25,
                ),
                Text(
                  "Longitude",
                  style: TextStyle(
                    fontSize: 20.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blueFormColor, // Couleur du texte
                    letterSpacing: 1.1, // Espacement des lettres
                  ),
                ),
                SizedBox(
                  height: 15.0,
                ),
                Text(
                  "longitude_hemisphere".tr,
                  style: TextStyle(
                    fontSize: 16.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blackWaveColor, // Couleur du texte
                    letterSpacing: 1.1, // Espacement des lettres
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("west".tr),
                    value: "West",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("east".tr),
                    value: "East",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.dloController,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'degrees_longitude'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.locationDot),
                      border: OutlineInputBorder(),
                      hintText: 'degrees_longitude_hint'.tr),
                ),
              ],
            ),
          ),
        ),

        SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "field_level_data_collection".tr,
                  style: TextStyle(
                    fontSize: 20.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blueFormColor, // Couleur du texte
                    letterSpacing: 0.8, // Espacement des lettres
                    decoration: TextDecoration.underline, // Souligner le texte
                  ),
                ),

                SizedBox(
                  height: 25.0,
                ),
                // Dropdown pour Institution
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black),
                  ),
                  child: Obx(() {
                    return DropdownButton<String>(
                      hint: Text('sui'.tr),
                      value: editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectedInstitution
                              .value
                              .isEmpty
                          ? null
                          : editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectedInstitution
                              .value,
                      onChanged: (newValue) {
                        if (newValue != null) {
                          // Met à jour l'institution sélectionnée
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectedInstitution
                              .value = newValue;

                          // Réinitialise les champs dépendants
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectedCountry
                              .value = '';
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectedRegion
                              .value = '';
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectedDistrict
                              .value = '';
                        }
                      },
                      isExpanded: true,
                      underline: SizedBox(),
                      items: editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .institutionList
                          .map((institution) {
                        return DropdownMenuItem<String>(
                          value: institution,
                          child: Text(institution),
                        );
                      }).toList(),
                    );
                  }),
                ),

                // Dropdown pour le pays
                Obx(() {
                  String selectedInstitution =
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectedInstitution
                          .value;

                  if (selectedInstitution.isEmpty) {
                    return SizedBox.shrink(); // Ne rien afficher
                  }

                  List<String> countries = editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .countryList[selectedInstitution] ??
                      [];

                  return Padding(
                    padding: EdgeInsets.only(top: 25.0),
                    child: Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black),
                      ),
                      child: DropdownButton<String>(
                        hint: Text(
                          'sup'.tr,
                          style: TextStyle(color: Colors.black),
                        ),
                        value: editGestionSurveysBananaController
                                .editGeneralInformationBananaController
                                .selectedCountry
                                .value
                                .isEmpty
                            ? null
                            : editGestionSurveysBananaController
                                .editGeneralInformationBananaController
                                .selectedCountry
                                .value,
                        onChanged: (newValue) {
                          if (newValue != null) {
                            editGestionSurveysBananaController
                                .editGeneralInformationBananaController
                                .selectedCountry
                                .value = newValue;
                            editGestionSurveysBananaController
                                .editGeneralInformationBananaController
                                .resetRegionDistrict();
                          }
                        },
                        isExpanded: true,
                        underline: SizedBox(),
                        items: countries.map((country) {
                          return DropdownMenuItem<String>(
                            value: country,
                            child: Text(
                              country,
                              style: TextStyle(color: Colors.black),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  );
                }),

                // Dropdown pour les Régions
                Obx(() {
                  if (editGestionSurveysBananaController
                      .editGeneralInformationBananaController
                      .selectedCountry
                      .value
                      .isNotEmpty) {
                    return Padding(
                      padding: EdgeInsets.only(top: 25.0, bottom: 25.0),
                      child: Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.blueAccent),
                        ),
                        child: Obx(() {
                          String? selectedRegion =
                              editGestionSurveysBananaController
                                  .editGeneralInformationBananaController
                                  .selectedCountry
                                  .value;

                          List<String>? regions =
                              editGestionSurveysBananaController
                                  .editGeneralInformationBananaController
                                  .regionList[selectedRegion];

                          // Vérifier si la région sélectionné est valide, sinon le réinitialiser
                          String? selectedRegionValue =
                              editGestionSurveysBananaController
                                  .editGeneralInformationBananaController
                                  .selectedRegion
                                  .value;
                          if (regions == null ||
                              !regions.contains(selectedRegionValue)) {
                            selectedRegionValue = null;
                          }

                          return DropdownButton<String>(
                            hint: Text(
                              'Sélectionnez la region/province/zone',
                              style: TextStyle(color: Colors.black),
                            ),
                            // Utiliser null si aucune Région n'est valide
                            value: regions!.contains(
                                    editGestionSurveysBananaController
                                        .editGeneralInformationBananaController
                                        .selectedRegion
                                        .value)
                                ? editGestionSurveysBananaController
                                    .editGeneralInformationBananaController
                                    .selectedRegion
                                    .value
                                : null,
                            onChanged: (newValue) {
                              if (newValue != null) {
                                editGestionSurveysBananaController
                                    .editGeneralInformationBananaController
                                    .selectedRegion
                                    .value = newValue;
                                editGestionSurveysBananaController
                                    .editGeneralInformationBananaController
                                    .resetDistrict(); // Réinitialiser la Région et le district sélectionnés
                              }
                            },
                            isExpanded: true,
                            underline: SizedBox(),
                            items: (regions ?? []).map((region) {
                              return DropdownMenuItem<String>(
                                value: region,
                                child: Text(
                                  region,
                                  style: TextStyle(color: Colors.blueAccent),
                                ),
                              );
                            }).toList(),
                          );
                        }),
                      ),
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                }),

                //Dropdown District
                Obx(() {
                  if (editGestionSurveysBananaController
                      .editGeneralInformationBananaController
                      .selectedRegion
                      .value
                      .isNotEmpty) {
                    // Dropdown pour le district
                    return Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blueAccent),
                      ),
                      child: Obx(() {
                        String? selectedRegion =
                            editGestionSurveysBananaController
                                .editGeneralInformationBananaController
                                .selectedRegion
                                .value;
                        List<String>? districts =
                            editGestionSurveysBananaController
                                .editGeneralInformationBananaController
                                .districtList[selectedRegion];

                        // Vérifier si le district sélectionné est valide, sinon le réinitialiser
                        String? selectedDistrictValue =
                            editGestionSurveysBananaController
                                .editGeneralInformationBananaController
                                .selectedDistrict
                                .value;
                        if (districts == null ||
                            !districts.contains(selectedDistrictValue)) {
                          selectedDistrictValue = null;
                        }

                        return DropdownButton<String>(
                          hint: Text(
                            'Sélectionnez le District',
                            style: TextStyle(color: Colors.black),
                          ),
                          // Utiliser null si aucun district n'est valide
                          value: editGestionSurveysBananaController
                                  .editGeneralInformationBananaController
                                  .selectedDistrict
                                  .value
                                  .isNotEmpty
                              ? editGestionSurveysBananaController
                                  .editGeneralInformationBananaController
                                  .selectedDistrict
                                  .value
                              : null,
                          onChanged: (newValue) {
                            if (newValue != null) {
                              editGestionSurveysBananaController
                                  .editGeneralInformationBananaController
                                  .selectedDistrict
                                  .value = newValue;
                            }
                          },
                          isExpanded: true,
                          underline: SizedBox(),
                          items: (districts ?? []).map((district) {
                            return DropdownMenuItem<String>(
                              value: district,
                              child: Text(
                                district,
                                style: TextStyle(color: Colors.blueAccent),
                              ),
                            );
                          }).toList(),
                        );
                      }),
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                }),

                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController
                      .locationVillageController,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'location_village_name'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.hotel),
                      border: OutlineInputBorder(),
                      hintText: 'location_village_name'.tr),
                ),
                SizedBox(
                  height: 30.0,
                ),

                Obx(
                  () => Column(
                    children: [
                      Text(
                        'Agro_ecology_zone'.tr,
                        style: TextStyle(
                          fontSize: 17.0,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blackWaveColor,
                          letterSpacing: 1.1,
                        ),
                      ),
                      RadioListTile<int>(
                        title: Text("1".tr),
                        value: 1,
                        groupValue: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .agroZone
                            .value,
                        onChanged: (value) {
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("2"),
                        value: 2,
                        groupValue: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .agroZone
                            .value,
                        onChanged: (value) {
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("3"),
                        value: 3,
                        groupValue: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .agroZone
                            .value,
                        onChanged: (value) {
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("4"),
                        value: 4,
                        groupValue: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .agroZone
                            .value,
                        onChanged: (value) {
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("5"),
                        value: 5,
                        groupValue: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .agroZone
                            .value,
                        onChanged: (value) {
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("6"),
                        value: 6,
                        groupValue: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .agroZone
                            .value,
                        onChanged: (value) {
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("7"),
                        value: 7,
                        groupValue: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .agroZone
                            .value,
                        onChanged: (value) {
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("8"),
                        value: 8,
                        groupValue: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .agroZone
                            .value,
                        onChanged: (value) {
                          editGestionSurveysBananaController
                              .editGeneralInformationBananaController
                              .selectAgroZone(value!);
                        },
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  focusNode: _focusNode8,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode9);
                  },
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.falGPSController,
                  enabled: true,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'field_altitude'.tr,
                    prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                    border: OutlineInputBorder(),
                    hintText: 'field_altitude'.tr,
                  ),
                ),

                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  focusNode: _focusNode9,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode10);
                  },
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.dtslfsController,
                  enabled: true,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
                  ],
                  decoration: InputDecoration(
                      labelText: 'distance_traveled'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                      border: OutlineInputBorder(),
                      hintText: 'distance_traveled'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  focusNode: _focusNode10,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode11);
                  },
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController
                      .ncfpslfsController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: InputDecoration(
                    labelText: 'number_of_cassava_fields'.tr,
                    prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                Text(
                    "${editGestionSurveysBananaController.editGeneralInformationBananaController.ncfpslfsController.text} cassava fields found"),
              ],
            ),
          ),
        ),
        // Page 4
        SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "crop_information".tr,
                  style: TextStyle(
                    fontSize: 22.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blueFormColor, // Couleur du texte
                    letterSpacing: 1.1, // Espacement des lettres
                    decoration: TextDecoration.underline, // Souligner le texte
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  focusNode: _focusNode11,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode12);
                  },
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController
                      .interWithinFieldController,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'IntercropsWF'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.hotel),
                      border: OutlineInputBorder(),
                      hintText: 'IntercropsWF'.tr),
                ),
                SizedBox(height: 25.0),
                TextFormField(
                  focusNode: _focusNode12,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode13);
                  },
                  minLines: 2, // ✅ Hauteur initiale (tu peux ajuster le nombre)
                  maxLines:
                      null, // Permet au champ de texte de s'agrandir dynamiquement
                  keyboardType: TextInputType.multiline,
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController
                      .cropAroundFieldController,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'CropsAF'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.hotel),
                      border: OutlineInputBorder(),
                      hintText: 'CropsAF'.tr),
                ),
                SizedBox(height: 25.0),
                Text(
                  'ManagedOrUnmanaged'.tr,
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.bold,
                    color: AppColors.blackWaveColor,
                    letterSpacing: 1.1,
                  ),
                ),
                Obx(
                  () => RadioListTile<int>(
                    title: Text("Managed".tr),
                    value: 1,
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .managedUnmanaged
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectManagedUnmanaged(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<int>(
                    title: Text("Unmanaged".tr),
                    value: 0,
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .managedUnmanaged
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectManagedUnmanaged(value!);
                    },
                  ),
                ),
                SizedBox(height: 25.0),
                Text(
                  'Weediness'.tr,
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.bold,
                    color: AppColors.blackWaveColor,
                    letterSpacing: 1.1,
                  ),
                ),
                Obx(
                  () => RadioListTile<int>(
                    title: Text("Yes".tr),
                    value: 1,
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController.weediness.value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectWeediness(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<int>(
                    title: Text("No".tr),
                    value: 0,
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController.weediness.value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectWeediness(value!);
                    },
                  ),
                ),
                SizedBox(height: 25.0),
                Text(
                  'Production_type'.tr,
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.bold,
                    color: AppColors.blackWaveColor,
                    letterSpacing: 1.1,
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Smallholder_Farm_(intercropped)".tr),
                    value: "Smallholder Farm (intercropped)",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .productionType
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Smallholder_Farm_(monoculture)".tr),
                    value: "Smallholder Farm (monoculture)",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .productionType
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Home_Garden_(intercropped)".tr),
                    value: "Home Garden (intercropped)",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .productionType
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Plantation/Commercial_Farm_(monoculture)"),
                    value: "Plantation/Commercial Farm (monoculture)",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .productionType
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('other'.tr),
                    value: "other",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .productionType
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => Visibility(
                    visible: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .productionType
                            .value ==
                        "other",
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: TextFormField(
                        focusNode: _focusNode13,
                        onFieldSubmitted: (_) {
                          FocusScope.of(context).requestFocus(_focusNode14);
                        },
                        controller: editGestionSurveysBananaController
                            .editGeneralInformationBananaController
                            .otherProductionTypeController,
                        enabled: true,
                        decoration: InputDecoration(
                          labelText: 'other'.tr,
                          prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                          border: OutlineInputBorder(),
                          hintText: 'other'.tr,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 25.0),
                TextFormField(
                  focusNode: _focusNode14,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode15);
                  },
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.cropAgeController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: InputDecoration(
                      labelText: 'crop_age_months'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                      border: OutlineInputBorder(),
                      hintText: 'number_of_months'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                Text(
                  'list_up_to_three_of_most_dominant_cultivars'.tr,
                  style: TextStyle(
                    fontSize: 13.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blueFormColor, // Couleur du texte
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  focusNode: _focusNode15,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).unfocus();
                  },
                  controller: editGestionSurveysBananaController
                      .editGeneralInformationBananaController.afsController,
                  enabled: true,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
                  ],
                  decoration: InputDecoration(
                      labelText: 'approximate_field_size'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                      border: OutlineInputBorder(),
                      hintText: 'approximate_field_size'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                SizedBox(height: 25.0),
                Text(
                  'field_area_unit'.tr,
                  style: TextStyle(
                    fontSize: 16.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blackWaveColor, // Couleur du texte
                    letterSpacing: 1.1, // Espacement des lettres
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('hectares'.tr),
                    value: "Hectares",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('acres'.tr),
                    value: "Acres",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("square_meters".tr),
                    value: "Square meters",
                    groupValue: editGestionSurveysBananaController
                        .editGeneralInformationBananaController
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      editGestionSurveysBananaController
                          .editGeneralInformationBananaController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                SizedBox(height: 25.0),
                SizedBox(height: 25.0),
                Obx(() => editImagePickerFarmController
                            .editSelectedImageFarmPath.value ==
                        ''
                    ? Text(
                        'Select_image_from_Camera/Gallery'.tr,
                        style: TextStyle(
                          fontSize: 16.0, // Taille de police
                          fontWeight: FontWeight.bold, // Style en gras
                          color: AppColors.blackWaveColor, // Couleur du texte
                          letterSpacing: 1.1, // Espacement des lettres
                        ),
                      )
                    : Image.file(File(editImagePickerFarmController
                        .editSelectedImageFarmPath.value))),
                SizedBox(height: 10.0),
                Obx(() => editImagePickerFarmController
                            .editSelectedImageFarmPath.value !=
                        ''
                    ? Text(
                        'Image Size/Taille de l\'image: ${editImagePickerFarmController.editSelectedImageFarmSize.value}',
                        style: TextStyle(
                          fontSize: 14.0, // Taille de police
                          color: AppColors.blackWaveColor, // Couleur du texte
                        ),
                      )
                    : SizedBox.shrink()),
                SizedBox(height: 10.0),
                // Column(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   children: [
                //     SizedBox(height: 25.0),
                //     Obx(() => editGestionSurveysBananaController
                //                 .editGeneralInformationBananaController
                //                 .selectedImageFarmPath
                //                 .value ==
                //             ''
                //         ? Text(
                //             'Aucun Image'.tr,
                //             style: TextStyle(
                //               fontSize: 16.0, // Taille de police
                //               fontWeight: FontWeight.bold, // Style en gras
                //               color:
                //                   AppColors.blackWaveColor, // Couleur du texte
                //               letterSpacing: 1.1, // Espacement des lettres
                //             ),
                //           )
                //         : Image.file(
                //             File(editGestionSurveysBananaController
                //                 .editGeneralInformationBananaController
                //                 .selectedImageFarmPath
                //                 .value),
                //             fit: BoxFit.cover,
                //           )),
                //     SizedBox(height: 10.0),
                //     Obx(() => editGestionSurveysBananaController
                //                 .editGeneralInformationBananaController
                //                 .selectedImageFarmPath
                //                 .value !=
                //             ''
                //         ? Text(
                //             'Image Size: ${editGestionSurveysBananaController.editGeneralInformationBananaController.selectedImageFarmSize.value}',
                //             style: TextStyle(
                //               fontSize: 14.0, // Taille de police
                //               color:
                //                   AppColors.blackWaveColor, // Couleur du texte
                //             ),
                //           )
                //         : SizedBox.shrink())
                //   ],
                // )
              ],
            ),
          ),
        ),
      ]),
    );
  }
}

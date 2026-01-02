import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import '../../../../modules/surveys_cassava_modules/editSurveysCassava/controllers/edit_survey_controller.dart';
import '../../../../utils/functions.dart';
import '../../../databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_farm.dart';

class EditGeneralInformationWidget extends StatelessWidget {
  EditGeneralInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final EditSurveyController editSurveyController =
        Get.find<EditSurveyController>();
    final EditImagePickerFarmController editImagePickerController =
        Get.find<EditImagePickerFarmController>();
    final FocusNode _focusNode = FocusNode();
    final FocusNode _focusNode1 = FocusNode();
    final FocusNode _focusNode2 = FocusNode();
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
                  "survey_guinee_page1".tr,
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
                  controller: editSurveyController
                      .editGeneralInformationController.tmController,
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
                  focusNode: _focusNode,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  decoration: InputDecoration(
                    labelText: 'tm'.tr,
                    prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                    border: OutlineInputBorder(),
                    hintText: 'tm'.tr,
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.lfssController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'lead_field_empty'.tr;
                    }
                    if (value.contains('@') ||
                        value.contains('.') ||
                        value.contains('[') ||
                        value.contains(']')) {
                      return 'lead_field_invalid'.tr;
                    } else {
                      return null;
                    }
                  },
                  focusNode: _focusNode1,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'lead_field_surname'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                      border: OutlineInputBorder(),
                      hintText: 'lead_field_surname_hint'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  focusNode: _focusNode2,
                  enabled: true,
                  controller: editSurveyController
                      .editGeneralInformationController.lfsfController,
                  decoration: InputDecoration(
                      labelText: 'lead_field_forename'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                      border: OutlineInputBorder(),
                      hintText: 'lead_field_forename_hint'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.fnController,
                  enabled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter
                        .digitsOnly, // Permet seulement les chiffres
                    FilteringTextInputFormatter.deny(
                        RegExp(r'^0')), // Empêche le début avec zéro
                  ],
                  decoration: InputDecoration(
                      labelText: 'field_number'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                      border: OutlineInputBorder(),
                      hintText: 'field_number_hint'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                Obx(
                  () => TextFormField(
                    readOnly: true,
                    onTap: () => Functions.selectDatePage1(context),
                    decoration: InputDecoration(
                      labelText: 'date_of_survey'.tr,
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                      hintText: 'date_of_survey_hint'.tr,
                    ),
                    controller: TextEditingController(
                      text: editSurveyController
                          .editGeneralInformationController
                          .formattedDatePage1, // Affiche la date formatée
                    ),
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                Obx(
                  () => TextFormField(
                    readOnly: true,
                    onTap: () => Functions.selectTimePage1(context),
                    decoration: InputDecoration(
                      labelText: 'time_of_survey'.tr,
                      prefixIcon: Icon(Icons.access_time),
                      border: OutlineInputBorder(),
                      hintText: 'time_of_survey_hint'.tr,
                    ),
                    controller: TextEditingController(
                      text: editSurveyController
                          .editGeneralInformationController
                          .formattedTime, // Affiche l'heure formatée
                    ),
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  enabled: true,
                  maxLines:
                      null, // Permet au champ de texte de s'agrandir dynamiquement
                  keyboardType: TextInputType.multiline, //
                  controller: editSurveyController
                      .editGeneralInformationController.scController,
                  decoration: InputDecoration(
                      labelText: 'surveyor_comments'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                      border: OutlineInputBorder(),
                      hintText: 'surveyor_comments_hint'.tr),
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
                Center(
                  child: Obx(
                    () => Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        editSurveyController.editGeneralInformationController
                                .isLoading.value
                            ? CircularProgressIndicator()
                            : Column(
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: editSurveyController
                                        .editGeneralInformationController
                                        .getCurrentLocation,
                                    label: Text('get_current_location'.tr),
                                    icon: Icon(Icons.location_pin),
                                  ),
                                  SizedBox(height: 20),
                                ],
                              ),
                      ],
                    ),
                  ),
                ),
                Obx(() {
                  // Met à jour le TextFormField avec l'adresse obtenue
                  return Column(
                    children: [
                      TextFormField(
                        controller: TextEditingController(
                            text:
                                '${editSurveyController.editGeneralInformationController.spaGPSAutoController.value}'),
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
                                '${editSurveyController.editGeneralInformationController.latGPSAutoController.value}'),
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
                                '${editSurveyController.editGeneralInformationController.longGPSAutoController.value}'),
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
                                '${editSurveyController.editGeneralInformationController.altGPSAutoController.value}'),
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
                                '${editSurveyController.editGeneralInformationController.accGPSAutoController.value}'),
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
                    groupValue: editSurveyController
                        .editGeneralInformationController
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        editSurveyController.editGeneralInformationController
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("south".tr),
                    value: "South",
                    groupValue: editSurveyController
                        .editGeneralInformationController
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        editSurveyController.editGeneralInformationController
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.dlaController,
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
                    groupValue: editSurveyController
                        .editGeneralInformationController
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        editSurveyController.editGeneralInformationController
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("east".tr),
                    value: "East",
                    groupValue: editSurveyController
                        .editGeneralInformationController
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        editSurveyController.editGeneralInformationController
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.dloController,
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
                      value: editSurveyController
                              .editGeneralInformationController
                              .selectedInstitution
                              .value
                              .isEmpty
                          ? null
                          : editSurveyController
                              .editGeneralInformationController
                              .selectedInstitution
                              .value,
                      onChanged: (newValue) {
                        if (newValue != null) {
                          // Met à jour l'institution sélectionnée
                          editSurveyController.editGeneralInformationController
                              .selectedInstitution.value = newValue;

                          // Réinitialise les champs dépendants
                          editSurveyController.editGeneralInformationController
                              .selectedCountry.value = '';
                          editSurveyController.editGeneralInformationController
                              .selectedRegion.value = '';
                          editSurveyController.editGeneralInformationController
                              .selectedDistrict.value = '';
                        }
                      },
                      isExpanded: true,
                      underline: SizedBox(),
                      items: editSurveyController
                          .editGeneralInformationController.institutionList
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
                  String selectedInstitution = editSurveyController
                      .editGeneralInformationController
                      .selectedInstitution
                      .value;

                  if (selectedInstitution.isEmpty) {
                    return SizedBox.shrink(); // Ne rien afficher
                  }

                  List<String> countries = editSurveyController
                          .editGeneralInformationController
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
                        value: editSurveyController
                                .editGeneralInformationController
                                .selectedCountry
                                .value
                                .isEmpty
                            ? null
                            : editSurveyController
                                .editGeneralInformationController
                                .selectedCountry
                                .value,
                        onChanged: (newValue) {
                          if (newValue != null) {
                            editSurveyController
                                .editGeneralInformationController
                                .selectedCountry
                                .value = newValue;
                            editSurveyController
                                .editGeneralInformationController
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
                  if (editSurveyController.editGeneralInformationController
                      .selectedCountry.value.isNotEmpty) {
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
                          String? selectedRegion = editSurveyController
                              .editGeneralInformationController
                              .selectedCountry
                              .value;
                          List<String>? regions = editSurveyController
                              .editGeneralInformationController
                              .regionList[selectedRegion];

                          // Vérifier si la région sélectionné est valide, sinon le réinitialiser
                          String? selectedRegionValue = editSurveyController
                              .editGeneralInformationController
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
                            value: selectedRegionValue,
                            onChanged: (newValue) {
                              if (newValue != null) {
                                editSurveyController
                                    .editGeneralInformationController
                                    .selectedRegion
                                    .value = newValue;
                                editSurveyController
                                    .editGeneralInformationController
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
                  if (editSurveyController.editGeneralInformationController
                      .selectedRegion.value.isNotEmpty) {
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
                        String? selectedRegion = editSurveyController
                            .editGeneralInformationController
                            .selectedRegion
                            .value;
                        List<String>? districts = editSurveyController
                            .editGeneralInformationController
                            .districtList[selectedRegion];

                        // Vérifier si le district sélectionné est valide, sinon le réinitialiser
                        String? selectedDistrictValue = editSurveyController
                            .editGeneralInformationController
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
                          value: editSurveyController
                                  .editGeneralInformationController
                                  .selectedDistrict
                                  .value
                                  .isEmpty
                              ? null
                              : editSurveyController
                                  .editGeneralInformationController
                                  .selectedDistrict
                                  .value,
                          onChanged: (newValue) {
                            if (newValue != null) {
                              editSurveyController
                                  .editGeneralInformationController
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
                  controller: editSurveyController
                      .editGeneralInformationController
                      .locationVillageController,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'location_village_name'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.hotel),
                      border: OutlineInputBorder(),
                      hintText: 'location_village_name'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.falGPSController,
                  enabled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter
                        .digitsOnly, // Permet seulement les chiffres
                    FilteringTextInputFormatter.deny(
                        RegExp(r'^0')), // Empêche le début avec zéro
                  ],
                  decoration: InputDecoration(
                      labelText: 'field_altitude'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                      border: OutlineInputBorder(),
                      hintText: 'field_altitude'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.dtslfsController,
                  enabled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter
                        .digitsOnly, // Permet seulement les chiffres
                    FilteringTextInputFormatter.deny(
                        RegExp(r'^0')), // Empêche le début avec zéro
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
                  controller: editSurveyController
                      .editGeneralInformationController.ncfpslfsController,
                  enabled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter
                        .digitsOnly, // Permet seulement les chiffres
                    FilteringTextInputFormatter.deny(
                        RegExp(r'^0')), // Empêche le début avec zéro
                  ],
                  decoration: InputDecoration(
                      labelText: 'number_of_cassava_fields'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                      border: OutlineInputBorder(),
                      hintText: 'number_of_cassava_fieldsy'.tr),
                ),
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
                  controller: editSurveyController
                      .editGeneralInformationController.cropAgeController,
                  enabled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter
                        .digitsOnly, // Permet seulement les chiffres
                    FilteringTextInputFormatter.deny(
                        RegExp(r'^0')), // Empêche le début avec zéro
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
                    fontSize: 14.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blueFormColor, // Couleur du texte
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.dCulController,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'dominant_cultivar'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                      border: OutlineInputBorder(),
                      hintText: 'dominant_cultivar'.tr),
                ),
                SizedBox(
                  height: 25,
                ),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.sdCulController,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'second_cultivar'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                      border: OutlineInputBorder(),
                      hintText: 'second_cultivar'.tr),
                ),
                SizedBox(
                  height: 25,
                ),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.thdCulController,
                  enabled: true,
                  decoration: InputDecoration(
                      labelText: 'third_cultivar'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                      border: OutlineInputBorder(),
                      hintText: 'third_cultivar'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.novController,
                  enabled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter
                        .digitsOnly, // Permet seulement les chiffres
                    FilteringTextInputFormatter.deny(
                        RegExp(r'^0')), // Empêche le début avec zéro
                  ],
                  decoration: InputDecoration(
                      labelText: 'number_of_varieties'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                      border: OutlineInputBorder(),
                      hintText: 'number_of_varieties'.tr),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  controller: editSurveyController
                      .editGeneralInformationController.afsController,
                  enabled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter
                        .digitsOnly, // Permet seulement les chiffres
                    FilteringTextInputFormatter.deny(
                        RegExp(r'^0')), // Empêche le début avec zéro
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
                    groupValue: editSurveyController
                        .editGeneralInformationController
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      editSurveyController.editGeneralInformationController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('acres'.tr),
                    value: "Acres",
                    groupValue: editSurveyController
                        .editGeneralInformationController
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      editSurveyController.editGeneralInformationController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("square_meters".tr),
                    value: "Square meters",
                    groupValue: editSurveyController
                        .editGeneralInformationController
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      editSurveyController.editGeneralInformationController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                SizedBox(height: 25.0),
                SizedBox(height: 25.0),
                Text(
                  'field_planting_type'.tr,
                  style: TextStyle(
                    fontSize: 16.0, // Taille de police
                    fontWeight: FontWeight.bold, // Style en gras
                    color: AppColors.blackWaveColor, // Couleur du texte
                    letterSpacing: 1.1, // Espacement des lettres
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('monoculture'.tr),
                    value: "Monoculture",
                    groupValue: editSurveyController
                        .editGeneralInformationController
                        .selectedFieldPlantingType
                        .value,
                    onChanged: (value) {
                      editSurveyController.editGeneralInformationController
                          .selectFieldPlantingType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('intercropped'.tr),
                    value: "Intercropped",
                    groupValue: editSurveyController
                        .editGeneralInformationController
                        .selectedFieldPlantingType
                        .value,
                    onChanged: (value) {
                      editSurveyController.editGeneralInformationController
                          .selectFieldPlantingType(value!);
                    },
                  ),
                ),
                Obx(
                  () => Visibility(
                    visible: editSurveyController
                            .editGeneralInformationController
                            .selectedFieldPlantingType
                            .value ==
                        "Intercropped",
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: TextFormField(
                        controller: editSurveyController
                            .editGeneralInformationController
                            .ninterfieldController,
                        enabled: true,
                        decoration: InputDecoration(
                          labelText: 'name_of_intercrop'.tr,
                          prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                          border: OutlineInputBorder(),
                          hintText: 'name_of_intercrop'.tr,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 25.0),
                Obx(() => editImagePickerController
                            .editSelectedImageFarmPath.value ==
                        ''
                    ? Text(
                        'Select image from Camera/Gallery'.tr,
                        style: TextStyle(
                          fontSize: 16.0, // Taille de police
                          fontWeight: FontWeight.bold, // Style en gras
                          color: AppColors.blackWaveColor, // Couleur du texte
                          letterSpacing: 1.1, // Espacement des lettres
                        ),
                      )
                    : Image.file(
                        File(editImagePickerController
                            .editSelectedImageFarmPath.value),
                        height: 200.0,
                        width: double.infinity,
                        fit: BoxFit.cover)),
                // SizedBox(height: 10.0),
                //        Obx(() => Text('Test ${editImagePickerController.editSelectedImageFarmPath.value}')),

                SizedBox(height: 10.0),
                Obx(() => editImagePickerController
                            .editSelectedImageFarmPath.value !=
                        ''
                    ? Text(
                        'Image Size: ${editImagePickerController.editSelectedImageFarmSize.value}',
                        style: TextStyle(
                          fontSize: 14.0, // Taille de police
                          color: AppColors.blackWaveColor, // Couleur du texte
                        ),
                      )
                    : SizedBox.shrink()),
                SizedBox(height: 10.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        editImagePickerController.getImage(ImageSource.camera);
                      },
                      icon: Icon(Icons.camera_alt_outlined,
                          color: AppColors.waveGreenColor), // Icône
                      label: Text('Camera'.tr),
                      style: ElevatedButton.styleFrom(
                        foregroundColor:
                            AppColors.waveGreenColor, // Couleur de fond
                        backgroundColor:
                            AppColors.waveWhiteColor, // Couleur du texte
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.0, vertical: 15.0), // Padding
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10.0), // Bordure arrondie
                        ),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        editImagePickerController.getImage(ImageSource.gallery);
                      },
                      icon: Icon(Icons.photo,
                          color: AppColors.waveGreenColor), // Icône
                      label: Text('gallery'.tr),
                      style: ElevatedButton.styleFrom(
                        foregroundColor:
                            AppColors.waveGreenColor, // Couleur de fond
                        backgroundColor:
                            AppColors.waveWhiteColor, // Couleur du texte
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.0, vertical: 15.0), // Padding
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(10.0), // Bordure arrondie
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ]),
    );
  }
}

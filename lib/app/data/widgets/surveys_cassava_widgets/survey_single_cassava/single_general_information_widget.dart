import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_controller.dart';
import '../../../../utils/functions.dart';
import 'dart:io';

class SingleGeneralInformationWidget extends StatelessWidget {
  SingleGeneralInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final SingleViewGestionSurveyController singleViewGestionSurveyController =
        Get.find<SingleViewGestionSurveyController>();
    final FocusNode _focusNode = FocusNode();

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
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.tmController,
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
                  readOnly: true, // ⬅️ faut le laisser éditable si vide
                  focusNode: _focusNode,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  enabled: true,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.lfssController,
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
                  focusNode: _focusNode,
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
                  readOnly: true,
                  enabled: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.lfsfController,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.fnController,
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
                      text: singleViewGestionSurveyController
                          .singleGeneralInformationController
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
                      text: singleViewGestionSurveyController
                          .singleGeneralInformationController
                          .formattedTime, // Affiche l'heure formatée
                    ),
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  readOnly: true,
                  enabled: true,
                  maxLines:
                      null, // Permet au champ de texte de s'agrandir dynamiquement
                  keyboardType: TextInputType.multiline, //
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.scController,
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
                // Center(
                //   child: Obx(
                //     () => Column(
                //       mainAxisAlignment: MainAxisAlignment.center,
                //       children: [
                //         singleViewGestionSurveyController
                //                 .singleGeneralInformationController
                //                 .isLoading
                //                 .value
                //             ? CircularProgressIndicator()
                //             : Column(
                //                 children: [
                //                   ElevatedButton.icon(
                //                     onPressed: singleViewGestionSurveyController
                //                         .singleGeneralInformationController
                //                         .getCurrentLocation,
                //                     label: Text('get_current_location'.tr),
                //                     icon: Icon(Icons.location_pin),
                //                   ),
                //                   SizedBox(height: 20),
                //                 ],
                //               ),
                //       ],
                //     ),
                //   ),
                // ),
                Obx(() {
                  // Met à jour le TextFormField avec l'adresse obtenue
                  return Column(
                    children: [
                      TextFormField(
                        controller: TextEditingController(
                            text:
                                '${singleViewGestionSurveyController.singleGeneralInformationController.spaGPSAutoController.value}'),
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
                        readOnly: true,
                        controller: TextEditingController(
                            text:
                                '${singleViewGestionSurveyController.singleGeneralInformationController.latGPSAutoController.value}'),
                        keyboardType: TextInputType.text,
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
                        readOnly: true,
                        controller: TextEditingController(
                            text:
                                '${singleViewGestionSurveyController.singleGeneralInformationController.longGPSAutoController.value}'),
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
                        readOnly: true,
                        controller: TextEditingController(
                            text:
                                '${singleViewGestionSurveyController.singleGeneralInformationController.altGPSAutoController.value}'),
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
                        readOnly: true,
                        controller: TextEditingController(
                            text:
                                '${singleViewGestionSurveyController.singleGeneralInformationController.accGPSAutoController.value}'),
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
                    groupValue: singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        singleViewGestionSurveyController
                            .singleGeneralInformationController
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("south".tr),
                    value: "South",
                    groupValue: singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        singleViewGestionSurveyController
                            .singleGeneralInformationController
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.dlaController,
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
                    groupValue: singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        singleViewGestionSurveyController
                            .singleGeneralInformationController
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("east".tr),
                    value: "East",
                    groupValue: singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        singleViewGestionSurveyController
                            .singleGeneralInformationController
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.dloController,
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
                  // INstitution Dropdown
                  child: Obx(() {
                    return DropdownButton<String>(
                      hint: Text('sui'.tr),
                      value: singleViewGestionSurveyController
                              .singleGeneralInformationController
                              .selectedInstitution
                              .value
                              .isEmpty
                          ? null
                          : singleViewGestionSurveyController
                              .singleGeneralInformationController
                              .selectedInstitution
                              .value,
                      onChanged: (newValue) {
                        if (newValue != null) {
                          // Met à jour l'institution sélectionnée
                          singleViewGestionSurveyController
                              .singleGeneralInformationController
                              .selectedInstitution
                              .value = newValue;

                          // Réinitialise les champs dépendants
                          singleViewGestionSurveyController
                              .singleGeneralInformationController
                              .selectedCountry
                              .value = '';
                          singleViewGestionSurveyController
                              .singleGeneralInformationController
                              .selectedRegion
                              .value = '';
                          singleViewGestionSurveyController
                              .singleGeneralInformationController
                              .selectedDistrict
                              .value = '';
                        }
                      },
                      isExpanded: true,
                      underline: SizedBox(),
                      items: singleViewGestionSurveyController
                          .singleGeneralInformationController.institutionList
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
                  String selectedInstitution = singleViewGestionSurveyController
                      .singleGeneralInformationController
                      .selectedInstitution
                      .value;

                  if (selectedInstitution.isEmpty) {
                    return SizedBox.shrink(); // Ne rien afficher
                  }

                  List<String> countries = singleViewGestionSurveyController
                          .singleGeneralInformationController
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
                        value: singleViewGestionSurveyController
                                .singleGeneralInformationController
                                .selectedCountry
                                .value
                                .isEmpty
                            ? null
                            : singleViewGestionSurveyController
                                .singleGeneralInformationController
                                .selectedCountry
                                .value,
                        onChanged: (newValue) {
                          if (newValue != null) {
                            singleViewGestionSurveyController
                                .singleGeneralInformationController
                                .selectedCountry
                                .value = newValue;
                            singleViewGestionSurveyController
                                .singleGeneralInformationController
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
                  if (singleViewGestionSurveyController
                      .singleGeneralInformationController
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
                              singleViewGestionSurveyController
                                  .singleGeneralInformationController
                                  .selectedCountry
                                  .value;
                          List<String>? regions =
                              singleViewGestionSurveyController
                                  .singleGeneralInformationController
                                  .regionList[selectedRegion];

                          // Vérifier si la région sélectionné est valide, sinon le réinitialiser
                          String? selectedRegionValue =
                              singleViewGestionSurveyController
                                  .singleGeneralInformationController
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
                                singleViewGestionSurveyController
                                    .singleGeneralInformationController
                                    .selectedRegion
                                    .value = newValue;
                                singleViewGestionSurveyController
                                    .singleGeneralInformationController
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
                  if (singleViewGestionSurveyController
                      .singleGeneralInformationController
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
                            singleViewGestionSurveyController
                                .singleGeneralInformationController
                                .selectedRegion
                                .value;
                        List<String>? districts =
                            singleViewGestionSurveyController
                                .singleGeneralInformationController
                                .districtList[selectedRegion];

                        // Vérifier si le district sélectionné est valide, sinon le réinitialiser
                        String? selectedDistrictValue =
                            singleViewGestionSurveyController
                                .singleGeneralInformationController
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
                          value: singleViewGestionSurveyController
                                  .singleGeneralInformationController
                                  .selectedDistrict
                                  .value
                                  .isEmpty
                              ? null
                              : singleViewGestionSurveyController
                                  .singleGeneralInformationController
                                  .selectedDistrict
                                  .value,
                          onChanged: (newValue) {
                            if (newValue != null) {
                              singleViewGestionSurveyController
                                  .singleGeneralInformationController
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.falGPSController,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.dtslfsController,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.ncfpslfsController,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.cropAgeController,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.dCulController,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.sdCulController,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.thdCulController,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.novController,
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
                  readOnly: true,
                  controller: singleViewGestionSurveyController
                      .singleGeneralInformationController.afsController,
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
                    groupValue: singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleGeneralInformationController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('acres'.tr),
                    value: "Acres",
                    groupValue: singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleGeneralInformationController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("square_meters".tr),
                    value: "Square meters",
                    groupValue: singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleGeneralInformationController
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
                    groupValue: singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedFieldPlantingType
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleGeneralInformationController
                          .selectFieldPlantingType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('intercropped'.tr),
                    value: "Intercropped",
                    groupValue: singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedFieldPlantingType
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleGeneralInformationController
                          .selectFieldPlantingType(value!);
                    },
                  ),
                ),
                Obx(
                  () => Visibility(
                    visible: singleViewGestionSurveyController
                            .singleGeneralInformationController
                            .selectedFieldPlantingType
                            .value ==
                        "Intercropped",
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: TextFormField(
                        readOnly: true,
                        controller: singleViewGestionSurveyController
                            .singleGeneralInformationController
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
                Obx(() => singleViewGestionSurveyController
                            .singleGeneralInformationController
                            .selectedImageFarmPath
                            .value ==
                        ''
                    ? Text(
                        'Aucun Image'.tr,
                        style: TextStyle(
                          fontSize: 16.0, // Taille de police
                          fontWeight: FontWeight.bold, // Style en gras
                          color: AppColors.blackWaveColor, // Couleur du texte
                          letterSpacing: 1.1, // Espacement des lettres
                        ),
                      )
                    : Image.file(File(singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedImageFarmPath
                        .value))),
                SizedBox(height: 10.0),
                Obx(() => singleViewGestionSurveyController
                            .singleGeneralInformationController
                            .selectedImageFarmPath
                            .value !=
                        ''
                    ? Text(
                        'Image Size: ${singleViewGestionSurveyController.singleGeneralInformationController.selectedImageFarmSize.value}',
                        style: TextStyle(
                          fontSize: 14.0, // Taille de police
                          color: AppColors.blackWaveColor, // Couleur du texte
                        ),
                      )
                    : SizedBox.shrink())
              ],
            ),
          ),
        ),
      ]),
    );
  }
}

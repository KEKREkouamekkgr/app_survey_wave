import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_farm.dart';
import '../../../../modules/surveys_cassava_modules/addSurveysCassava/controllers/survey_controller.dart';
import '../../../../utils/functions.dart';

class GeneralInformationWidget extends StatelessWidget {
  const GeneralInformationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final SurveyController surveyController = Get.find<SurveyController>();
    final ImagePickerFarmController imagePickerController =
        Get.put(ImagePickerFarmController());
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
                Visibility(
                  visible: false, // rend le champ invisible mais présent
                  maintainState: false,
                  maintainAnimation: false,
                  maintainSize: false,
                  child: TextFormField(
                    controller: generalInformationController.userIdController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                    ),
                  ),
                ),
                TextFormField(
                  controller: surveyController
                      .generalInformationController.tmController,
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
                  onChanged: (val) {
                    // Sauvegarde à chaque modification
                    surveyController.generalInformationController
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
                  controller: surveyController
                      .generalInformationController.lfssController,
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
                  readOnly: true,
                  focusNode: _focusNode1,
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
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: surveyController
                      .generalInformationController.lfsfController,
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
                  controller: surveyController
                      .generalInformationController.fnController,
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
                    readOnly: true,
                    onTap: () => Functions.selectDatePage1(context),
                    decoration: InputDecoration(
                      labelText: 'date_of_survey'.tr,
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                      hintText: 'date_of_survey_hint'.tr,
                    ),
                    controller: TextEditingController(
                      text: surveyController.generalInformationController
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
                      text: surveyController.generalInformationController
                          .formattedTime, // Affiche l'heure formatée
                    ),
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                TextFormField(
                  enabled: true,
                  minLines: 2, // ✅ Hauteur initiale (tu peux ajuster le nombre)
                  maxLines:
                      null, // Permet au champ de texte de s'agrandir dynamiquement
                  keyboardType: TextInputType.multiline,
                  controller: surveyController
                      .generalInformationController.scController,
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
                        surveyController
                                .generalInformationController.isLoading.value
                            ? CircularProgressIndicator()
                            : Column(
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: surveyController
                                        .generalInformationController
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
                                '${surveyController.generalInformationController.spaGPSAutoController.value}'),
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
                                '${surveyController.generalInformationController.latGPSAutoController.value}'),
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
                                '${surveyController.generalInformationController.longGPSAutoController.value}'),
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
                                '${surveyController.generalInformationController.altGPSAutoController.value}'),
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
                                '${surveyController.generalInformationController.accGPSAutoController.value}'),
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
                    groupValue: surveyController.generalInformationController
                        .selectedOptionNorthSouth.value,
                    onChanged: (value) {
                      if (value != null) {
                        surveyController.generalInformationController
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("south".tr),
                    value: "South",
                    groupValue: surveyController.generalInformationController
                        .selectedOptionNorthSouth.value,
                    onChanged: (value) {
                      if (value != null) {
                        surveyController.generalInformationController
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: surveyController
                      .generalInformationController.dlaController,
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
                    groupValue: surveyController.generalInformationController
                        .selectedOptionEastWest.value,
                    onChanged: (value) {
                      if (value != null) {
                        surveyController.generalInformationController
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("east".tr),
                    value: "East",
                    groupValue: surveyController.generalInformationController
                        .selectedOptionEastWest.value,
                    onChanged: (value) {
                      if (value != null) {
                        surveyController.generalInformationController
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: surveyController
                      .generalInformationController.dloController,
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
                      value: surveyController.generalInformationController
                              .selectedInstitution.value.isEmpty
                          ? null
                          : surveyController.generalInformationController
                              .selectedInstitution.value,
                      onChanged: (newValue) {
                        if (newValue != null) {
                          // Met à jour l'institution sélectionnée
                          surveyController.generalInformationController
                              .selectedInstitution.value = newValue;

                          // Réinitialise les champs dépendants
                          surveyController.generalInformationController
                              .selectedCountry.value = '';
                          surveyController.generalInformationController
                              .selectedRegion.value = '';
                          surveyController.generalInformationController
                              .selectedDistrict.value = '';
                        }
                      },
                      isExpanded: true,
                      underline: SizedBox(),
                      items: surveyController
                          .generalInformationController.institutionList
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
                  String selectedInstitution = surveyController
                      .generalInformationController.selectedInstitution.value;

                  if (selectedInstitution.isEmpty) {
                    return SizedBox.shrink(); // Ne rien afficher
                  }

                  List<String> countries = surveyController
                          .generalInformationController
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
                        value: surveyController.generalInformationController
                                .selectedCountry.value.isEmpty
                            ? null
                            : surveyController.generalInformationController
                                .selectedCountry.value,
                        onChanged: (newValue) {
                          if (newValue != null) {
                            surveyController.generalInformationController
                                .selectedCountry.value = newValue;
                            surveyController.generalInformationController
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
                  if (surveyController.generalInformationController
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
                          String? selectedRegion = surveyController
                              .generalInformationController
                              .selectedCountry
                              .value;

                          List<String>? regions = surveyController
                              .generalInformationController
                              .regionList[selectedRegion];

                          // Vérifier si la région sélectionné est valide, sinon le réinitialiser
                          String? selectedRegionValue = surveyController
                              .generalInformationController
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
                            value: regions!.contains(surveyController
                                    .generalInformationController
                                    .selectedRegion
                                    .value)
                                ? surveyController.generalInformationController
                                    .selectedRegion.value
                                : null,
                            onChanged: (newValue) {
                              if (newValue != null) {
                                surveyController.generalInformationController
                                    .selectedRegion.value = newValue;
                                surveyController.generalInformationController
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
                  if (surveyController.generalInformationController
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
                        String? selectedRegion = surveyController
                            .generalInformationController.selectedRegion.value;
                        List<String>? districts = surveyController
                            .generalInformationController
                            .districtList[selectedRegion];

                        // Vérifier si le district sélectionné est valide, sinon le réinitialiser
                        String? selectedDistrictValue = surveyController
                            .generalInformationController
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
                          value: surveyController.generalInformationController
                                  .selectedDistrict.value.isNotEmpty
                              ? surveyController.generalInformationController
                                  .selectedDistrict.value
                              : null,
                          onChanged: (newValue) {
                            if (newValue != null) {
                              surveyController.generalInformationController
                                  .selectedDistrict.value = newValue;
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
                  controller: surveyController
                      .generalInformationController.locationVillageController,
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
                  controller: surveyController
                      .generalInformationController.falGPSController,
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
                  controller: surveyController
                      .generalInformationController.dtslfsController,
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
                  controller: surveyController
                      .generalInformationController.ncfpslfsController,
                  enabled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: InputDecoration(
                      labelText: 'number_of_cassava_fields'.tr,
                      prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                      border: OutlineInputBorder(),
                      hintText: 'number_of_cassava_fields'.tr),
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
                  controller: surveyController
                      .generalInformationController.cropAgeController,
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
                  height: 25,
                ),
                TextFormField(
                  controller: surveyController
                      .generalInformationController.dCulController,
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
                  controller: surveyController
                      .generalInformationController.sdCulController,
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
                  controller: surveyController
                      .generalInformationController.thdCulController,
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
                  controller: surveyController
                      .generalInformationController.novController,
                  enabled: true,
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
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
                  controller: surveyController
                      .generalInformationController.afsController,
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
                    groupValue: surveyController.generalInformationController
                        .selectedFieldAreaUnit.value,
                    onChanged: (value) {
                      surveyController.generalInformationController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('acres'.tr),
                    value: "Acres",
                    groupValue: surveyController.generalInformationController
                        .selectedFieldAreaUnit.value,
                    onChanged: (value) {
                      surveyController.generalInformationController
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("square_meters".tr),
                    value: "Square meters",
                    groupValue: surveyController.generalInformationController
                        .selectedFieldAreaUnit.value,
                    onChanged: (value) {
                      surveyController.generalInformationController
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
                    groupValue: surveyController.generalInformationController
                        .selectedFieldPlantingType.value,
                    onChanged: (value) {
                      surveyController.generalInformationController
                          .selectFieldPlantingType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('intercropped'.tr),
                    value: "Intercropped",
                    groupValue: surveyController.generalInformationController
                        .selectedFieldPlantingType.value,
                    onChanged: (value) {
                      surveyController.generalInformationController
                          .selectFieldPlantingType(value!);
                    },
                  ),
                ),
                Obx(
                  () => Visibility(
                    visible: surveyController.generalInformationController
                            .selectedFieldPlantingType.value ==
                        "Intercropped",
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: TextFormField(
                        controller: surveyController
                            .generalInformationController.ninterfieldController,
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
                Obx(() => imagePickerController.selectedImageFarmPath.value ==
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
                    : Image.file(File(
                        imagePickerController.selectedImageFarmPath.value))),
                SizedBox(height: 10.0),
                Obx(() => imagePickerController.selectedImageFarmPath.value !=
                        ''
                    ? Text(
                        'Image Size: ${imagePickerController.selectedImageFarmSize.value}',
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
                        imagePickerController.getImage(ImageSource.camera);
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
                        imagePickerController.getImage(ImageSource.gallery);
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

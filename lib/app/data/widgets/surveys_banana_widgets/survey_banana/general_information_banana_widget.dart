import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_farm.dart';
import '../../../../modules/surveys_banana_modules/addSurveysBanana/controllers/surveys_banana_controller.dart';
import '../../../../utils/functions.dart';

class GeneralInformationWidgetBanana extends StatelessWidget {
  const GeneralInformationWidgetBanana({super.key});

  @override
  Widget build(BuildContext context) {
    final SurveyControllerBanana surveyControllerBanana =
        Get.find<SurveyControllerBanana>();
    final ImagePickerFarmController imagePickerController =
        Get.put(ImagePickerFarmController());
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
                Visibility(
                  visible: false, // rend le champ invisible mais présent
                  maintainState: false,
                  maintainAnimation: false,
                  maintainSize: false,
                  child: TextFormField(
                    controller:
                        generalInformationControllerBanana.userIdController,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                    ),
                  ),
                ),
                TextFormField(
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.tmController,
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
                    surveyControllerBanana.generalInformationControllerBanana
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
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.lfssController,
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
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.lfsfController,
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
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.dciController,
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
                  enabled: true,
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.fnController,
                  focusNode: _focusNode4,
                  autovalidateMode: AutovalidateMode.onUserInteraction,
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
                    focusNode: _focusNode5,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    onTap: () => Functions.selectDatePage1(context),
                    decoration: InputDecoration(
                      labelText: 'date_of_survey'.tr,
                      prefixIcon: Icon(Icons.calendar_today),
                      border: OutlineInputBorder(),
                      hintText: 'date_of_survey_hint'.tr,
                    ),
                    controller: TextEditingController(
                      text: surveyControllerBanana
                          .generalInformationControllerBanana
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
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    readOnly: true,
                    onTap: () => Functions.selectTimePage1(context),
                    decoration: InputDecoration(
                      labelText: 'time_of_survey'.tr,
                      prefixIcon: Icon(Icons.access_time),
                      border: OutlineInputBorder(),
                      hintText: 'time_of_survey_hint'.tr,
                    ),
                    controller: TextEditingController(
                      text: surveyControllerBanana
                          .generalInformationControllerBanana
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
                Center(
                  child: Obx(
                    () => Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        surveyControllerBanana
                                .generalInformationControllerBanana
                                .isLoading
                                .value
                            ? CircularProgressIndicator()
                            : Column(
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: surveyControllerBanana
                                        .generalInformationControllerBanana
                                        .getCurrentLocation,
                                    label: Text('get_current_location'.tr),
                                    icon: Icon(Icons.location_pin),
                                  ),
                                  SizedBox(height: 25),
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
                                '${surveyControllerBanana.generalInformationControllerBanana.spaGPSAutoController.value}'),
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
                                '${surveyControllerBanana.generalInformationControllerBanana.latGPSAutoController.value}'),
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
                                '${surveyControllerBanana.generalInformationControllerBanana.longGPSAutoController.value}'),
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
                                '${surveyControllerBanana.generalInformationControllerBanana.altGPSAutoController.value}'),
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
                                '${surveyControllerBanana.generalInformationControllerBanana.accGPSAutoController.value}'),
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
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        surveyControllerBanana
                            .generalInformationControllerBanana
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("south".tr),
                    value: "South",
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        surveyControllerBanana
                            .generalInformationControllerBanana
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.dlaController,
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
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        surveyControllerBanana
                            .generalInformationControllerBanana
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("east".tr),
                    value: "East",
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        surveyControllerBanana
                            .generalInformationControllerBanana
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.dloController,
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
                      value: surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedInstitution
                              .value
                              .isEmpty
                          ? null
                          : surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedInstitution
                              .value,
                      onChanged: (newValue) {
                        if (newValue != null) {
                          // Met à jour l'institution sélectionnée
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedInstitution
                              .value = newValue;

                          // Réinitialise les champs dépendants
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedCountry
                              .value = '';
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedRegion
                              .value = '';
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedDistrict
                              .value = '';
                        }
                      },
                      isExpanded: true,
                      underline: SizedBox(),
                      items: surveyControllerBanana
                          .generalInformationControllerBanana.institutionList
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
                  String selectedInstitution = surveyControllerBanana
                      .generalInformationControllerBanana
                      .selectedInstitution
                      .value;

                  if (selectedInstitution.isEmpty) {
                    return SizedBox.shrink(); // Ne rien afficher
                  }

                  List<String> countries = surveyControllerBanana
                          .generalInformationControllerBanana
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
                        value: surveyControllerBanana
                                .generalInformationControllerBanana
                                .selectedCountry
                                .value
                                .isEmpty
                            ? null
                            : surveyControllerBanana
                                .generalInformationControllerBanana
                                .selectedCountry
                                .value,
                        onChanged: (newValue) {
                          if (newValue != null) {
                            surveyControllerBanana
                                .generalInformationControllerBanana
                                .selectedCountry
                                .value = newValue;
                            surveyControllerBanana
                                .generalInformationControllerBanana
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
                  if (surveyControllerBanana.generalInformationControllerBanana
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
                          String? selectedRegion = surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedCountry
                              .value;

                          List<String>? regions = surveyControllerBanana
                              .generalInformationControllerBanana
                              .regionList[selectedRegion];

                          // Vérifier si la région sélectionné est valide, sinon le réinitialiser
                          String? selectedRegionValue = surveyControllerBanana
                              .generalInformationControllerBanana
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
                            value: regions!.contains(surveyControllerBanana
                                    .generalInformationControllerBanana
                                    .selectedRegion
                                    .value)
                                ? surveyControllerBanana
                                    .generalInformationControllerBanana
                                    .selectedRegion
                                    .value
                                : null,
                            onChanged: (newValue) {
                              if (newValue != null) {
                                surveyControllerBanana
                                    .generalInformationControllerBanana
                                    .selectedRegion
                                    .value = newValue;
                                surveyControllerBanana
                                    .generalInformationControllerBanana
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
                  if (surveyControllerBanana.generalInformationControllerBanana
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
                        String? selectedRegion = surveyControllerBanana
                            .generalInformationControllerBanana
                            .selectedRegion
                            .value;
                        List<String>? districts = surveyControllerBanana
                            .generalInformationControllerBanana
                            .districtList[selectedRegion];

                        // Vérifier si le district sélectionné est valide, sinon le réinitialiser
                        String? selectedDistrictValue = surveyControllerBanana
                            .generalInformationControllerBanana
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
                          value: surveyControllerBanana
                                  .generalInformationControllerBanana
                                  .selectedDistrict
                                  .value
                                  .isNotEmpty
                              ? surveyControllerBanana
                                  .generalInformationControllerBanana
                                  .selectedDistrict
                                  .value
                              : null,
                          onChanged: (newValue) {
                            if (newValue != null) {
                              surveyControllerBanana
                                  .generalInformationControllerBanana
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
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana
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
                        'Agro-ecology zone'.tr,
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
                        groupValue: surveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("2"),
                        value: 2,
                        groupValue: surveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("3"),
                        value: 3,
                        groupValue: surveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("4"),
                        value: 4,
                        groupValue: surveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("5"),
                        value: 5,
                        groupValue: surveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("6"),
                        value: 6,
                        groupValue: surveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("7"),
                        value: 7,
                        groupValue: surveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          surveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("8"),
                        value: 8,
                        groupValue: surveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          surveyControllerBanana
                              .generalInformationControllerBanana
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
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.falGPSController,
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
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.dtslfsController,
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
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.ncfpslfsController,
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
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana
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
                  minLines: 2, // ✅ Hauteur initiale (tu peux ajuster le nombre)
                  maxLines:
                      null, // Permet au champ de texte de s'agrandir dynamiquement
                  keyboardType: TextInputType.multiline,
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana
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
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .managedUnmanaged
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectManagedUnmanaged(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<int>(
                    title: Text("Unmanaged".tr),
                    value: 0,
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .managedUnmanaged
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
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
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana.weediness.value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectWeediness(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<int>(
                    title: Text("No".tr),
                    value: 0,
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana.weediness.value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectWeediness(value!);
                    },
                  ),
                ),
                SizedBox(height: 25.0),
                Text(
                  'Production Type'.tr,
                  style: TextStyle(
                    fontSize: 17.0,
                    fontWeight: FontWeight.bold,
                    color: AppColors.blackWaveColor,
                    letterSpacing: 1.1,
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Smallholder Farm (intercropped)".tr),
                    value: "Smallholder Farm (intercropped)",
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Smallholder Farm (monoculture)".tr),
                    value: "Smallholder Farm (monoculture)",
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Home Garden (intercropped)".tr),
                    value: "Home Garden (intercropped)",
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Plantation/Commercial Farm (monoculture)"),
                    value: "Plantation/Commercial Farm (monoculture)",
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('Other'.tr),
                    value: "Other",
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => Visibility(
                    visible: surveyControllerBanana
                            .generalInformationControllerBanana
                            .productionType
                            .value ==
                        "Other",
                    child: Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: TextFormField(
                        controller: surveyControllerBanana
                            .generalInformationControllerBanana
                            .otherProductionTypeController,
                        enabled: true,
                        decoration: InputDecoration(
                          labelText: 'Other'.tr,
                          prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                          border: OutlineInputBorder(),
                          hintText: 'Other'.tr,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 25.0),
                TextFormField(
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.cropAgeController,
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
                  controller: surveyControllerBanana
                      .generalInformationControllerBanana.afsController,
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
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('acres'.tr),
                    value: "Acres",
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("square_meters".tr),
                    value: "Square meters",
                    groupValue: surveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      surveyControllerBanana.generalInformationControllerBanana
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                SizedBox(height: 25.0),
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

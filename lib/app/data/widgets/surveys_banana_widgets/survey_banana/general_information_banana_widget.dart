import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_farm.dart';
import '../../../../modules/surveys_banana_modules/addSurveysBanana/controllers/add_surveys_banana_controller.dart';
import '../../../../utils/functions.dart';
import '../widget_banana.dart';

class GeneralInformationWidgetBanana extends StatefulWidget {
  const GeneralInformationWidgetBanana({super.key});

  @override
  State<GeneralInformationWidgetBanana> createState() =>
      _GeneralInformationWidgetBananaState();
}

class _GeneralInformationWidgetBananaState
    extends State<GeneralInformationWidgetBanana> {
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
    final AddSurveyControllerBanana addSurveyControllerBanana =
        Get.find<AddSurveyControllerBanana>();
    final ImagePickerFarmController imagePickerFarmController =
        Get.put(ImagePickerFarmController());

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
                WidgetBanana.customTextFormField(
                  readOnly: false, // ⬅️ faut le laisser éditable si vide
                  controller: addSurveyControllerBanana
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
                  labelText: 'tm'.tr,
                  hintText: 'tm'.tr,
                  prefixIcon: FontAwesomeIcons.penToSquare,
                  focusNode: _focusNode,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode1);
                  },
                ),
                SizedBox(
                  height: 25.0,
                ),
                WidgetBanana.customTextFormField(
                  controller: addSurveyControllerBanana
                      .generalInformationControllerBanana.lfssController,
                  labelText: 'field_surname'.tr,
                  hintText: 'field_surname_hint'.tr,
                  prefixIcon: FontAwesomeIcons.penToSquare,
                  readOnly: true,
                  focusNode: _focusNode1,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode2);
                  },
                  fillColor: Colors.grey.shade300,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'field_empty'.tr;
                    }
                    if (value.contains('@') ||
                        value.contains('.') ||
                        value.contains('[') ||
                        value.contains(']')) {
                      return 'field_invalid'.tr;
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 25.0,
                ),
                WidgetBanana.customTextFormField(
                  enabled: true,
                  focusNode: _focusNode2,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode3);
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: addSurveyControllerBanana
                      .generalInformationControllerBanana.lfsfController,
                  labelText: 'lead_field_forename'.tr,
                  hintText: 'lead_field_forename_hint'.tr,
                  prefixIcon: FontAwesomeIcons.penToSquare,
                  readOnly: true,
                  fillColor: Colors.grey.shade300,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'field_empty'.tr;
                    }
                    if (value.contains('@') ||
                        value.contains('.') ||
                        value.contains('[') ||
                        value.contains(']')) {
                      return 'field_invalid'.tr;
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 25.0,
                ),
                WidgetBanana.customTextFormField(
                  enabled: true,
                  focusNode: _focusNode3,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode4);
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: addSurveyControllerBanana
                      .generalInformationControllerBanana.dciController,
                  labelText: 'dataCi'.tr,
                  hintText: 'dataCi'.tr,
                  prefixIcon: FontAwesomeIcons.penToSquare,
                  readOnly: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'field_empty'.tr;
                    }
                    if (value.contains('@') ||
                        value.contains('.') ||
                        value.contains('[') ||
                        value.contains(']')) {
                      return 'field_invalid'.tr;
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 25.0,
                ),
                WidgetBanana.customTextFormField(
                  enabled: true,
                  controller: addSurveyControllerBanana
                      .generalInformationControllerBanana.fnController,
                  focusNode: _focusNode4,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode5);
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  labelText: 'field_number'.tr,
                  hintText: 'field_number_hint'.tr,
                  prefixIcon: FontAwesomeIcons.penToSquare,
                  readOnly: false,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'field_empty'.tr;
                    }
                    if (value.contains('@') ||
                        value.contains('.') ||
                        value.contains('[') ||
                        value.contains(']')) {
                      return 'field_invalid'.tr;
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 25.0,
                ),
                Obx(
                  () => WidgetBanana.customTextFormField(
                    readOnly: false,
                    focusNode: _focusNode5,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusNode6);
                    },
                    controller: TextEditingController(
                      text: addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .formattedDatePage1, // Affiche la date formatée
                    ),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    onTap: () => Functions.selectDatePage1(context),
                    labelText: 'date_of_survey'.tr,
                    hintText: 'date_of_survey_hint'.tr,
                    prefixIcon: Icons.calendar_today,
                    fillColor: Colors.grey.shade300,
                  ),
                ),
                SizedBox(
                  height: 25.0,
                ),
                Obx(() => WidgetBanana.customTextFormField(
                      focusNode: _focusNode6,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context).requestFocus(_focusNode7);
                      },
                      controller: TextEditingController(
                        text: addSurveyControllerBanana
                            .generalInformationControllerBanana
                            .formattedTime, // Affiche l'heure formatée
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      readOnly: false,
                      onTap: () => Functions.selectTimePage1(context),
                      labelText: 'time_of_survey'.tr,
                      hintText: 'time_of_survey_hint'.tr,
                      prefixIcon: Icons.access_time,
                      fillColor: Colors.grey.shade300,
                    )),
                SizedBox(height: 25.0),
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
                        addSurveyControllerBanana
                                .generalInformationControllerBanana
                                .isLoading
                                .value
                            ? CircularProgressIndicator()
                            : Column(
                                children: [
                                  ElevatedButton.icon(
                                    onPressed: addSurveyControllerBanana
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
                                '${addSurveyControllerBanana.generalInformationControllerBanana.spaGPSAutoController.value}'),
                        decoration: InputDecoration(
                          labelText: 'place_or_address'.tr,
                          prefixIcon: Icon(Icons.location_on),
                          border: OutlineInputBorder(),
                          hintText: 'search_for_place_or_address'.tr,
                          fillColor: Colors.grey.shade300,
                        ),
                        readOnly: true, // Empêche la modification manuelle
                      ),
                      SizedBox(
                        height: 25.0,
                      ),
                      TextFormField(
                        controller: TextEditingController(
                            text:
                                '${addSurveyControllerBanana.generalInformationControllerBanana.latGPSAutoController.value}'),
                        keyboardType: TextInputType.text,
                        readOnly: true,
                        decoration: InputDecoration(
                            fillColor: Colors.grey.shade300,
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
                                '${addSurveyControllerBanana.generalInformationControllerBanana.longGPSAutoController.value}'),
                        readOnly: true,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            fillColor: Colors.grey.shade300,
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
                                '${addSurveyControllerBanana.generalInformationControllerBanana.altGPSAutoController.value}'),
                        readOnly: true,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            fillColor: Colors.grey.shade300,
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
                                '${addSurveyControllerBanana.generalInformationControllerBanana.accGPSAutoController.value}'),
                        readOnly: true,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            fillColor: Colors.grey.shade300,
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
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        addSurveyControllerBanana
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
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedOptionNorthSouth
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        addSurveyControllerBanana
                            .generalInformationControllerBanana
                            .selectOptionNorthSouth(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: addSurveyControllerBanana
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
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        addSurveyControllerBanana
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
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedOptionEastWest
                        .value,
                    onChanged: (value) {
                      if (value != null) {
                        addSurveyControllerBanana
                            .generalInformationControllerBanana
                            .selectOptionEastWest(value);
                      }
                    },
                  ),
                ),
                SizedBox(height: 25),
                TextFormField(
                  controller: addSurveyControllerBanana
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
                      value: addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedInstitution
                              .value
                              .isEmpty
                          ? null
                          : addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedInstitution
                              .value,
                      onChanged: (newValue) {
                        if (newValue != null) {
                          // Met à jour l'institution sélectionnée
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedInstitution
                              .value = newValue;

                          // Réinitialise les champs dépendants
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedCountry
                              .value = '';
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedRegion
                              .value = '';
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedDistrict
                              .value = '';
                        }
                      },
                      isExpanded: true,
                      underline: SizedBox(),
                      items: addSurveyControllerBanana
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
                  String selectedInstitution = addSurveyControllerBanana
                      .generalInformationControllerBanana
                      .selectedInstitution
                      .value;

                  if (selectedInstitution.isEmpty) {
                    return SizedBox.shrink(); // Ne rien afficher
                  }

                  List<String> countries = addSurveyControllerBanana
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
                        value: addSurveyControllerBanana
                                .generalInformationControllerBanana
                                .selectedCountry
                                .value
                                .isEmpty
                            ? null
                            : addSurveyControllerBanana
                                .generalInformationControllerBanana
                                .selectedCountry
                                .value,
                        onChanged: (newValue) {
                          if (newValue != null) {
                            addSurveyControllerBanana
                                .generalInformationControllerBanana
                                .selectedCountry
                                .value = newValue;
                            addSurveyControllerBanana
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
                  if (addSurveyControllerBanana
                      .generalInformationControllerBanana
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
                          String? selectedRegion = addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectedCountry
                              .value;

                          List<String>? regions = addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .regionList[selectedRegion];

                          // Vérifier si la région sélectionné est valide, sinon le réinitialiser
                          String? selectedRegionValue =
                              addSurveyControllerBanana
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
                            value: regions!.contains(addSurveyControllerBanana
                                    .generalInformationControllerBanana
                                    .selectedRegion
                                    .value)
                                ? addSurveyControllerBanana
                                    .generalInformationControllerBanana
                                    .selectedRegion
                                    .value
                                : null,
                            onChanged: (newValue) {
                              if (newValue != null) {
                                addSurveyControllerBanana
                                    .generalInformationControllerBanana
                                    .selectedRegion
                                    .value = newValue;
                                addSurveyControllerBanana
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
                  if (addSurveyControllerBanana
                      .generalInformationControllerBanana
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
                        String? selectedRegion = addSurveyControllerBanana
                            .generalInformationControllerBanana
                            .selectedRegion
                            .value;
                        List<String>? districts = addSurveyControllerBanana
                            .generalInformationControllerBanana
                            .districtList[selectedRegion];

                        // Vérifier si le district sélectionné est valide, sinon le réinitialiser
                        String? selectedDistrictValue =
                            addSurveyControllerBanana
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
                          value: addSurveyControllerBanana
                                  .generalInformationControllerBanana
                                  .selectedDistrict
                                  .value
                                  .isNotEmpty
                              ? addSurveyControllerBanana
                                  .generalInformationControllerBanana
                                  .selectedDistrict
                                  .value
                              : null,
                          onChanged: (newValue) {
                            if (newValue != null) {
                              addSurveyControllerBanana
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
                  focusNode: _focusNode7,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode8);
                  },
                  controller: addSurveyControllerBanana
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
                        groupValue: addSurveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("2"),
                        value: 2,
                        groupValue: addSurveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("3"),
                        value: 3,
                        groupValue: addSurveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("4"),
                        value: 4,
                        groupValue: addSurveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("5"),
                        value: 5,
                        groupValue: addSurveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("6"),
                        value: 6,
                        groupValue: addSurveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("7"),
                        value: 7,
                        groupValue: addSurveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          addSurveyControllerBanana
                              .generalInformationControllerBanana
                              .selectAgroZone(value!);
                        },
                      ),
                      RadioListTile<int>(
                        title: Text("8"),
                        value: 8,
                        groupValue: addSurveyControllerBanana
                            .generalInformationControllerBanana.agroZone.value,
                        onChanged: (value) {
                          addSurveyControllerBanana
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
                  focusNode: _focusNode8,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode9);
                  },
                  controller: addSurveyControllerBanana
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
                  focusNode: _focusNode9,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode10);
                  },
                  controller: addSurveyControllerBanana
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
                  focusNode: _focusNode10,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode11);
                  },
                  controller: addSurveyControllerBanana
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
                  focusNode: _focusNode11,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode12);
                  },
                  controller: addSurveyControllerBanana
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
                  focusNode: _focusNode12,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).requestFocus(_focusNode13);
                  },
                  minLines: 2, // ✅ Hauteur initiale (tu peux ajuster le nombre)
                  maxLines:
                      null, // Permet au champ de texte de s'agrandir dynamiquement
                  keyboardType: TextInputType.multiline,
                  controller: addSurveyControllerBanana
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
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .managedUnmanaged
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectManagedUnmanaged(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<int>(
                    title: Text("Unmanaged".tr),
                    value: 0,
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .managedUnmanaged
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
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
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana.weediness.value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectWeediness(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<int>(
                    title: Text("No".tr),
                    value: 0,
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana.weediness.value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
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
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Smallholder_Farm_(monoculture)".tr),
                    value: "Smallholder Farm (monoculture)",
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Home_Garden_(intercropped)".tr),
                    value: "Home Garden (intercropped)",
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("Plantation/Commercial_Farm_(monoculture)".tr),
                    value: "Plantation/Commercial Farm (monoculture)",
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('other'.tr),
                    value: "other",
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .productionType
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectProductionType(value!);
                    },
                  ),
                ),
                Obx(
                  () => Visibility(
                    visible: addSurveyControllerBanana
                            .generalInformationControllerBanana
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
                        controller: addSurveyControllerBanana
                            .generalInformationControllerBanana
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
                  controller: addSurveyControllerBanana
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
                  focusNode: _focusNode15,
                  onFieldSubmitted: (_) {
                    FocusScope.of(context).unfocus();
                  },
                  controller: addSurveyControllerBanana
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
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text('acres'.tr),
                    value: "Acres",
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                Obx(
                  () => RadioListTile<String>(
                    title: Text("square_meters".tr),
                    value: "Square meters",
                    groupValue: addSurveyControllerBanana
                        .generalInformationControllerBanana
                        .selectedFieldAreaUnit
                        .value,
                    onChanged: (value) {
                      addSurveyControllerBanana
                          .generalInformationControllerBanana
                          .selectFieldAreaUnit(value!);
                    },
                  ),
                ),
                SizedBox(height: 25.0),
                SizedBox(height: 25.0),
                Obx(() =>
                    imagePickerFarmController.selectedImageFarmPath.value == ''
                        ? Text(
                            'Select_image_from_Camera/Gallery'.tr,
                            style: TextStyle(
                              fontSize: 16.0, // Taille de police
                              fontWeight: FontWeight.bold, // Style en gras
                              color:
                                  AppColors.blackWaveColor, // Couleur du texte
                              letterSpacing: 1.1, // Espacement des lettres
                            ),
                          )
                        : Image.file(File(imagePickerFarmController
                            .selectedImageFarmPath.value))),
                SizedBox(height: 10.0),
                Obx(() =>
                    imagePickerFarmController.selectedImageFarmPath.value != ''
                        ? Text(
                            'Image Size/Taille de l\'image: ${imagePickerFarmController.selectedImageFarmSize.value}',
                            style: TextStyle(
                              fontSize: 14.0, // Taille de police
                              color:
                                  AppColors.blackWaveColor, // Couleur du texte
                            ),
                          )
                        : SizedBox.shrink()),
                SizedBox(height: 10.0),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        imagePickerFarmController.getImage(ImageSource.camera);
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
                        imagePickerFarmController.getImage(ImageSource.gallery);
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

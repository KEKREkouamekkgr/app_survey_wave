import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_controller.dart';

class SinglePlant16SurveyGuineeWidget extends StatelessWidget {
  const SinglePlant16SurveyGuineeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final SingleViewGestionSurveyController singleViewGestionSurveyController =
        Get.find<SingleViewGestionSurveyController>();
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant16_page17'.tr,
              style: TextStyle(
                fontSize: 22.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
                decoration: TextDecoration.underline, // Souligner le texte
              ),
            ),
            SizedBox(
              height: 15.0,
            ),
            Text(
              'cultivar_info'.tr,
              style: TextStyle(
                fontSize: 20.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(height: 10.0),
            Text(
              'plant_cultivar'.tr,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            Obx(
              () => Column(
                children: [
                  RadioListTile<String>(
                    title: Text('most_dominant'.tr),
                    value: "MostDominant",
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedPlant16Cultivar
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectPlant16Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('second_most_dominant'.tr),
                    value: "SecondMostDominant",
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedPlant16Cultivar
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectPlant16Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('third_most_dominant'.tr),
                    value: "ThirdMostDominant",
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedPlant16Cultivar
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectPlant16Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('other_cultivar'.tr),
                    value: "OtherCultivar",
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedPlant16Cultivar
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectPlant16Cultivar(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            Text(
              'whitefly_survey'.tr,
              style: TextStyle(
                fontSize: 20.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(
              height: 10.0,
            ),
            Text(
              'whitefly_counted'.tr,
              style: TextStyle(
                fontSize: 17.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blackWaveColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            Obx(
              () => Column(
                children: [
                  RadioListTile<String>(
                    title: Text('yes'.tr),
                    value: "Yes",
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .whiteflyCountChoicePlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectWhiteflyCountChoicePlant16(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('no'.tr),
                    value: "No",
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .whiteflyCountChoicePlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectWhiteflyCountChoicePlant16(value!);
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller.tnawl1Plant16Controller
                          .clear();
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller.tnawl2Plant16Controller
                          .clear();
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller.tnawl3Plant16Controller
                          .clear();
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller.tnawl4Plant16Controller
                          .clear();
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller.tnawl5Plant16Controller
                          .clear();
                    },
                  ),
                  Visibility(
                    visible: singleViewGestionSurveyController
                            .singleViewPlant16Controller
                            .whiteflyCountChoicePlant16
                            .value ==
                        "Yes",
                    child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          children: [
                            TextFormField(
                              readOnly: true,
                              controller: singleViewGestionSurveyController
                                  .singleViewPlant16Controller
                                  .tnawl1Plant16Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter
                                    .digitsOnly, // Permet seulement les chiffres
                                FilteringTextInputFormatter.deny(RegExp(
                                    r'^0')), // Empêche le début avec zéro
                              ],
                              decoration: InputDecoration(
                                  labelText: 'whitefly_leaf1'.tr,
                                  prefixIcon:
                                      Icon(FontAwesomeIcons.listNumeric),
                                  border: OutlineInputBorder(),
                                  hintText: 'whitefly_leaf1'.tr),
                            ),
                            SizedBox(height: 15.0),
                            TextFormField(
                              readOnly: true,
                              controller: singleViewGestionSurveyController
                                  .singleViewPlant16Controller
                                  .tnawl2Plant16Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter
                                    .digitsOnly, // Permet seulement les chiffres
                                FilteringTextInputFormatter.deny(RegExp(
                                    r'^0')), // Empêche le début avec zéro
                              ],
                              decoration: InputDecoration(
                                  labelText: 'whitefly_leaf2'.tr,
                                  prefixIcon:
                                      Icon(FontAwesomeIcons.listNumeric),
                                  border: OutlineInputBorder(),
                                  hintText: 'whitefly_leaf2'.tr),
                            ),
                            SizedBox(height: 15.0),
                            TextFormField(
                              readOnly: true,
                              controller: singleViewGestionSurveyController
                                  .singleViewPlant16Controller
                                  .tnawl3Plant16Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter
                                    .digitsOnly, // Permet seulement les chiffres
                                FilteringTextInputFormatter.deny(RegExp(
                                    r'^0')), // Empêche le début avec zéro
                              ],
                              decoration: InputDecoration(
                                  labelText: 'whitefly_leaf3'.tr,
                                  prefixIcon:
                                      Icon(FontAwesomeIcons.listNumeric),
                                  border: OutlineInputBorder(),
                                  hintText: 'whitefly_leaf3'.tr),
                            ),
                            SizedBox(height: 15.0),
                            TextFormField(
                              readOnly: true,
                              controller: singleViewGestionSurveyController
                                  .singleViewPlant16Controller
                                  .tnawl4Plant16Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter
                                    .digitsOnly, // Permet seulement les chiffres
                                FilteringTextInputFormatter.deny(RegExp(
                                    r'^0')), // Empêche le début avec zéro
                              ],
                              decoration: InputDecoration(
                                  labelText: 'whitefly_leaf4'.tr,
                                  prefixIcon:
                                      Icon(FontAwesomeIcons.listNumeric),
                                  border: OutlineInputBorder(),
                                  hintText: 'whitefly_leaf4'.tr),
                            ),
                            SizedBox(height: 15.0),
                            TextFormField(
                              readOnly: true,
                              controller: singleViewGestionSurveyController
                                  .singleViewPlant16Controller
                                  .tnawl5Plant16Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter
                                    .digitsOnly, // Permet seulement les chiffres
                                FilteringTextInputFormatter.deny(RegExp(
                                    r'^0')), // Empêche le début avec zéro
                              ],
                              decoration: InputDecoration(
                                  labelText: 'whitefly_leaf5'.tr,
                                  prefixIcon:
                                      Icon(FontAwesomeIcons.listNumeric),
                                  border: OutlineInputBorder(),
                                  hintText: 'whitefly_leaf5'.tr),
                            ),
                          ],
                        )),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            Text(
              'cmd_survey'.tr,
              style: TextStyle(
                fontSize: 20.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blueFormColor,
                letterSpacing: 1.1,
              ),
            ),
            SizedBox(height: 8.0),
            Text(
              'cmd_symptom_severity'.tr,
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            SizedBox(height: 10.0),
            Obx(
              () => Column(
                children: [
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCmdSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCMDSymptomSeverityPlant16(value!);
                      // Réinitialiser les champs associés
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectedCmdInfectionSourcePlant16
                          .value = '';
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectedCmdLeafSymptomLocationPlant16
                          .value = '';
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .cmdSystemicityNISControllerPlant16
                          .clear(); // Pour TextEditingController
                      // Réinitialise les cases à cocher associées
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .resetCmdSymptomsDescriptionPlant16Checkboxes();
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCmdSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCMDSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCmdSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCMDSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCmdSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCMDSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCmdSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCMDSymptomSeverityPlant16(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            Obx(
              () => Visibility(
                visible: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCmdSymptomSeverityPlant16
                        .value >
                    1,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Column(
                    children: [
                      Text(
                        'cmd_infection_source'.tr,
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blackWaveColor,
                          letterSpacing: 1.1,
                        ),
                      ),
                      SizedBox(height: 10.0),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text('cutting'.tr),
                          value: "cutting",
                          groupValue: singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .selectedCmdInfectionSourcePlant16
                              .value,
                          onChanged: (value) {
                            singleViewGestionSurveyController
                                .singleViewPlant16Controller
                                .selectCMDInfectionSourcePlant16(value!);
                          },
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text("whitefly".tr),
                          value: "whitefly",
                          groupValue: singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .selectedCmdInfectionSourcePlant16
                              .value,
                          onChanged: (value) {
                            singleViewGestionSurveyController
                                .singleViewPlant16Controller
                                .selectCMDInfectionSourcePlant16(value!);
                          },
                        ),
                      ),
                      SizedBox(height: 10.0),
                      Text(
                        'cmd_leaf_symptom_location'.tr,
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blackWaveColor,
                          letterSpacing: 1.1,
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text('lower_leaves'.tr),
                          value: 'Only on lower leaves',
                          groupValue: singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .selectedCmdLeafSymptomLocationPlant16
                              .value,
                          onChanged: (value) {
                            singleViewGestionSurveyController
                                .singleViewPlant16Controller
                                .selectCMDLeafSymptomLocationPlant16(value!);
                          },
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text('upper_leaves'.tr),
                          value: "Only on upper leaves",
                          groupValue: singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .selectedCmdLeafSymptomLocationPlant16
                              .value,
                          onChanged: (value) {
                            singleViewGestionSurveyController
                                .singleViewPlant16Controller
                                .selectCMDLeafSymptomLocationPlant16(value!);
                          },
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text('upper_lower_leaves'.tr),
                          value: "both",
                          groupValue: singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .selectedCmdLeafSymptomLocationPlant16
                              .value,
                          onChanged: (value) {
                            singleViewGestionSurveyController
                                .singleViewPlant16Controller
                                .selectCMDLeafSymptomLocationPlant16(value!);
                          },
                        ),
                      ),
                      SizedBox(height: 15.0),
                      TextFormField(
                        readOnly: true,
                        controller: singleViewGestionSurveyController
                            .singleViewPlant16Controller
                            .cmdSystemicityNISControllerPlant16,
                        enabled: true,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          FilteringTextInputFormatter.deny(RegExp(r'^0')),
                        ],
                        decoration: InputDecoration(
                          labelText: 'cmd_systemicity_infected_shoots'.tr,
                          prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                          border: OutlineInputBorder(),
                          hintText: 'cmd_systemicity_infected_shoots'.tr,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            TextFormField(
              readOnly: true,
              controller: singleViewGestionSurveyController
                  .singleViewPlant16Controller
                  .cmdSystemicityTNSControllerPlant16,
              enabled: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter
                    .digitsOnly, // Permet seulement les chiffres
                FilteringTextInputFormatter.deny(
                    RegExp(r'^0')), // Empêche le début avec zéro
              ],
              decoration: InputDecoration(
                  labelText: 'cmd_systemicity_total_shoots'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                  border: OutlineInputBorder(),
                  hintText: 'cmd_systemicity_total_shoots'.tr),
            ),
            Obx(
              () => Visibility(
                  visible: singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectedCmdSymptomSeverityPlant16
                          .value >
                      1,
                  child: Column(children: [
                    SizedBox(
                      height: 20.0,
                    ),
                    Text(
                      'cmd_symptoms_description'.tr,
                      style: TextStyle(
                        fontSize: 16.0, // Taille de police
                        fontWeight: FontWeight.bold, // Style en gras
                        color: AppColors.blackWaveColor, // Couleur du texte
                        letterSpacing: 1.1, // Espacement des lettres
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('mosaic'.tr),
                        value: singleViewGestionSurveyController
                            .singleViewPlant16Controller
                            .mosaicCMDSymptomsPlant16Checked
                            .value,
                        onChanged: (newValue) {
                          singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .toggleMosaicCMDSymptomsPlant16Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('leaf_distortion'.tr),
                        value: singleViewGestionSurveyController
                            .singleViewPlant16Controller
                            .leafDiscortionCMDSymptomsPlant16Checked
                            .value,
                        onChanged: (newValue) {
                          singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .toggleLeafDiscortionCMDSymptomsPlant16Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('vein_clearing'.tr),
                        value: singleViewGestionSurveyController
                            .singleViewPlant16Controller
                            .veinClearingCMDSymptomsPlant16Checked
                            .value,
                        onChanged: (newValue) {
                          singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .toggleVeinClearingCMDSymptomsPlant16Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('chlorotic_blotch'.tr),
                        value: singleViewGestionSurveyController
                            .singleViewPlant16Controller
                            .chloroticBlotchCMDSymptomsPlant16Checked
                            .value,
                        onChanged: (newValue) {
                          singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .toggleChloroticBlotchCMDSymptomsPlant16Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('filiforms'.tr),
                        value: singleViewGestionSurveyController
                            .singleViewPlant16Controller
                            .filiformsCMDSymptomsPlant16Checked
                            .value,
                        onChanged: (newValue) {
                          singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .toggleFiliformsCMDSymptomsPlant16Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('dieback'.tr),
                        value: singleViewGestionSurveyController
                            .singleViewPlant16Controller
                            .diebackCMDSymptomsPlant16Checked
                            .value,
                        onChanged: (newValue) {
                          singleViewGestionSurveyController
                              .singleViewPlant16Controller
                              .toggleDiebackCMDSymptomsPlant16Checkbox();
                        },
                      ),
                    ),
                  ])),
            ),
            SizedBox(height: 20),
            TextFormField(
              readOnly: true,
              controller: singleViewGestionSurveyController
                  .singleViewPlant16Controller
                  .cmdAdditionalNotesPlant16Controller,
              enabled: true,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                  labelText: 'cmd_additional_notes'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'cmd_additional_notes'.tr),
            ),
            SizedBox(
              height: 20.0,
            ),
            Text(
              'cassava_brown_streak_disease_survey'.tr,
              style: TextStyle(
                fontSize: 19.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(
              height: 8.0,
            ),
            Text(
              'cbsd_leaf_symptom_severity'.tr,
              style: TextStyle(
                fontSize: 16.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blackWaveColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            Obx(
              () => Column(
                children: [
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDLeafSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDLeafSymptomSeverityPlant16(value!);
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDLeafSymptomLocationPlant16
                          .value = "";
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDLeafSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDLeafSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDLeafSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDLeafSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDLeafSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDLeafSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDLeafSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDLeafSymptomSeverityPlant16(value!);
                    },
                  ),
                ],
              ),
            ),
            Obx(() => Visibility(
                visible: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDLeafSymptomSeverityPlant16
                        .value >
                    1,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Column(
                    children: [
                      SizedBox(height: 8.0),
                      Text(
                        'leaf_symptom_location'.tr,
                        style: TextStyle(
                          fontSize: 16.0,
                          fontWeight: FontWeight.bold,
                          color: AppColors.blackWaveColor,
                          letterSpacing: 1.1,
                        ),
                      ),
                      Obx(
                        () => Column(
                          children: [
                            RadioListTile<String>(
                              title: Text('lower_leaves'.tr),
                              value: 'Only on lower leaves',
                              groupValue: singleViewGestionSurveyController
                                  .singleViewPlant16Controller
                                  .selectCBSDLeafSymptomLocationPlant16
                                  .value,
                              onChanged: (value) {
                                singleViewGestionSurveyController
                                    .singleViewPlant16Controller
                                    .selectedCBSDLeafSymptomLocationPlant16(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_leaves'.tr),
                              value: "Only on upper leaves",
                              groupValue: singleViewGestionSurveyController
                                  .singleViewPlant16Controller
                                  .selectCBSDLeafSymptomLocationPlant16
                                  .value,
                              onChanged: (value) {
                                singleViewGestionSurveyController
                                    .singleViewPlant16Controller
                                    .selectedCBSDLeafSymptomLocationPlant16(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_lower_leaves'.tr),
                              value: "Upper and lower leaves",
                              groupValue: singleViewGestionSurveyController
                                  .singleViewPlant16Controller
                                  .selectCBSDLeafSymptomLocationPlant16
                                  .value,
                              onChanged: (value) {
                                singleViewGestionSurveyController
                                    .singleViewPlant16Controller
                                    .selectedCBSDLeafSymptomLocationPlant16(
                                        value!);
                                ;
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ))),
            SizedBox(
              height: 20.0,
            ),
            Text(
              'stem_severity'.tr,
              style: TextStyle(
                fontSize: 16.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blackWaveColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            SizedBox(height: 20.0),
            Obx(
              () => Column(
                children: [
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDStemSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDStemSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDStemSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDStemSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDStemSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDStemSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDStemSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDStemSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDStemSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDStemSymptomSeverityPlant16(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            Text(
              'root_severity'.tr,
              style: TextStyle(
                fontSize: 16.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blackWaveColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(height: 20.0),
            Obx(
              () => Column(
                children: [
                  RadioListTile<int>(
                    title: Text('not_tested'.tr),
                    value: 0,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDRootSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDRootSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDRootSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDRootSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDRootSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDRootSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDRootSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDRootSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDRootSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDRootSymptomSeverityPlant16(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: singleViewGestionSurveyController
                        .singleViewPlant16Controller
                        .selectedCBSDRootSymptomSeverityPlant16
                        .value,
                    onChanged: (value) {
                      singleViewGestionSurveyController
                          .singleViewPlant16Controller
                          .selectCBSDRootSymptomSeverityPlant16(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              readOnly: true,
              controller: singleViewGestionSurveyController
                  .singleViewPlant16Controller
                  .cbsdAdditionalNotesPlant16Controller,
              enabled: true,
              maxLines: null,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(
                  labelText: 'additional_notes'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'additional_notes'.tr),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              readOnly: true,
              controller: singleViewGestionSurveyController
                  .singleViewPlant16Controller.sbnPlant16Controller,
              enabled: true,
              decoration: InputDecoration(
                  labelText: 'sample_barcode'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'barcode_hint'.tr),
            ),
            SizedBox(height: 15.0),
            SizedBox(height: 15.0),
            TextFormField(
              readOnly: true,
              controller: singleViewGestionSurveyController
                  .singleViewPlant16Controller.msiPlant16Controller,
              enabled: true,
              decoration: InputDecoration(
                  labelText: 'manual_sample_hint'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'manual_sample_hint'.tr),
            ),
            SizedBox(height: 15.0),
            SizedBox(height: 25.0),
            Obx(() => singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedImagePlant16Path
                        .value ==
                    ''
                ? Text(
                    'Aucun image'.tr,
                    style: TextStyle(
                      fontSize: 16.0, // Taille de police
                      fontWeight: FontWeight.bold, // Style en gras
                      color: AppColors.blackWaveColor, // Couleur du texte
                      letterSpacing: 1.1, // Espacement des lettres
                    ),
                  )
                : Image.file(File(singleViewGestionSurveyController
                    .singleGeneralInformationController
                    .selectedImagePlant16Path
                    .value))),
            SizedBox(height: 10.0),
            Obx(() => singleViewGestionSurveyController
                        .singleGeneralInformationController
                        .selectedImagePlant16Path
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
    );
  }
}

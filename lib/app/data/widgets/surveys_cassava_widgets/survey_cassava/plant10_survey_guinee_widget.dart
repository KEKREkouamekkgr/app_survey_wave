import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import '../../../../modules/surveys_cassava_modules/addSurveysCassava/controllers/survey_controller.dart';
import '../../../databases/Helpers/ImagePath/AddImagePickers/image_picker_plant10.dart';

class Plant10SurveyGuineeWidget extends StatelessWidget {
  const Plant10SurveyGuineeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final SurveyController surveyController = Get.find<SurveyController>();
    ImagePickerPlant10Controller imagePickerPlant10Controller =
        Get.find<ImagePickerPlant10Controller>();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant10_page11'.tr,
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
                    groupValue: surveyController
                        .plant10Controller.selectedPlant10Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectPlant10Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('second_most_dominant'.tr),
                    value: "SecondMostDominant",
                    groupValue: surveyController
                        .plant10Controller.selectedPlant10Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectPlant10Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('third_most_dominant'.tr),
                    value: "ThirdMostDominant",
                    groupValue: surveyController
                        .plant10Controller.selectedPlant10Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectPlant10Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('other_cultivar'.tr),
                    value: "OtherCultivar",
                    groupValue: surveyController
                        .plant10Controller.selectedPlant10Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectPlant10Cultivar(value!);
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
                    groupValue: surveyController
                        .plant10Controller.whiteflyCountChoicePlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectWhiteflyCountChoicePlant10(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('no'.tr),
                    value: "No",
                    groupValue: surveyController
                        .plant10Controller.whiteflyCountChoicePlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectWhiteflyCountChoicePlant10(value!);
                      surveyController.plant10Controller.tnawl1Plant10Controller
                          .clear();
                      surveyController.plant10Controller.tnawl2Plant10Controller
                          .clear();
                      surveyController.plant10Controller.tnawl3Plant10Controller
                          .clear();
                      surveyController.plant10Controller.tnawl4Plant10Controller
                          .clear();
                      surveyController.plant10Controller.tnawl5Plant10Controller
                          .clear();
                    },
                  ),
                  Visibility(
                    visible: surveyController.plant10Controller
                            .whiteflyCountChoicePlant10.value ==
                        "Yes",
                    child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: surveyController
                                  .plant10Controller.tnawl1Plant10Controller,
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
                              controller: surveyController
                                  .plant10Controller.tnawl2Plant10Controller,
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
                              controller: surveyController
                                  .plant10Controller.tnawl3Plant10Controller,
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
                              controller: surveyController
                                  .plant10Controller.tnawl4Plant10Controller,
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
                              controller: surveyController
                                  .plant10Controller.tnawl5Plant10Controller,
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
                    groupValue: surveyController.plant10Controller
                        .selectedCmdSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCMDSymptomSeverityPlant10(value!);
                      // Réinitialiser les champs associés
                      surveyController.plant10Controller
                          .selectedCmdInfectionSourcePlant10.value = '';
                      surveyController.plant10Controller
                          .selectedCmdLeafSymptomLocationPlant10.value = '';
                      surveyController
                          .plant10Controller.cmdSystemicityNISControllerPlant10
                          .clear(); // Pour TextEditingController
                      // Réinitialise les cases à cocher associées
                      surveyController.plant10Controller
                          .resetCmdSymptomsDescriptionPlant10Checkboxes();
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant10Controller
                        .selectedCmdSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCMDSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant10Controller
                        .selectedCmdSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCMDSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant10Controller
                        .selectedCmdSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCMDSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant10Controller
                        .selectedCmdSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCMDSymptomSeverityPlant10(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            Obx(
              () => Visibility(
                visible: surveyController.plant10Controller
                        .selectedCmdSymptomSeverityPlant10.value >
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
                          groupValue: surveyController.plant10Controller
                              .selectedCmdInfectionSourcePlant10.value,
                          onChanged: (value) {
                            surveyController.plant10Controller
                                .selectCMDInfectionSourcePlant10(value!);
                          },
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text("whitefly".tr),
                          value: "whitefly",
                          groupValue: surveyController.plant10Controller
                              .selectedCmdInfectionSourcePlant10.value,
                          onChanged: (value) {
                            surveyController.plant10Controller
                                .selectCMDInfectionSourcePlant10(value!);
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
                        () => Visibility(
                          visible: surveyController.plant10Controller
                                  .selectedCmdInfectionSourcePlant10.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('lower_leaves'.tr),
                            value: 'Only on lower leaves',
                            groupValue: surveyController.plant10Controller
                                .selectedCmdLeafSymptomLocationPlant10.value,
                            onChanged: (value) {
                              surveyController.plant10Controller
                                  .selectCMDLeafSymptomLocationPlant10(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: surveyController.plant10Controller
                                  .selectedCmdInfectionSourcePlant10.value ==
                              "whitefly",
                          child: RadioListTile<String>(
                            title: Text('upper_leaves'.tr),
                            value: "Only on upper leaves",
                            groupValue: surveyController.plant10Controller
                                .selectedCmdLeafSymptomLocationPlant10.value,
                            onChanged: (value) {
                              surveyController.plant10Controller
                                  .selectCMDLeafSymptomLocationPlant10(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: surveyController.plant10Controller
                                  .selectedCmdInfectionSourcePlant10.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('upper_lower_leaves'.tr),
                            value: "both",
                            groupValue: surveyController.plant10Controller
                                .selectedCmdLeafSymptomLocationPlant10.value,
                            onChanged: (value) {
                              surveyController.plant10Controller
                                  .selectCMDLeafSymptomLocationPlant10(value!);
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 15.0),
                      TextFormField(
                        controller: surveyController.plant10Controller
                            .cmdSystemicityNISControllerPlant10,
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
              controller: surveyController
                  .plant10Controller.cmdSystemicityTNSControllerPlant10,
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
                  visible: surveyController.plant10Controller
                          .selectedCmdSymptomSeverityPlant10.value >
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
                        value: surveyController.plant10Controller
                            .mosaicCMDSymptomsPlant10Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant10Controller
                              .toggleMosaicCMDSymptomsPlant10Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('leaf_distortion'.tr),
                        value: surveyController.plant10Controller
                            .leafDiscortionCMDSymptomsPlant10Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant10Controller
                              .toggleLeafDiscortionCMDSymptomsPlant10Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('vein_clearing'.tr),
                        value: surveyController.plant10Controller
                            .veinClearingCMDSymptomsPlant10Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant10Controller
                              .toggleVeinClearingCMDSymptomsPlant10Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('chlorotic_blotch'.tr),
                        value: surveyController.plant10Controller
                            .chloroticBlotchCMDSymptomsPlant10Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant10Controller
                              .toggleChloroticBlotchCMDSymptomsPlant10Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('filiforms'.tr),
                        value: surveyController.plant10Controller
                            .filiformsCMDSymptomsPlant10Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant10Controller
                              .toggleFiliformsCMDSymptomsPlant10Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('dieback'.tr),
                        value: surveyController.plant10Controller
                            .diebackCMDSymptomsPlant10Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant10Controller
                              .toggleDiebackCMDSymptomsPlant10Checkbox();
                        },
                      ),
                    ),
                  ])),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: surveyController
                  .plant10Controller.cmdAdditionalNotesPlant10Controller,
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
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDLeafSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDLeafSymptomSeverityPlant10(value!);
                      surveyController.plant10Controller
                          .selectCBSDLeafSymptomLocationPlant10.value = "";
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDLeafSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDLeafSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDLeafSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDLeafSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDLeafSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDLeafSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDLeafSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDLeafSymptomSeverityPlant10(value!);
                    },
                  ),
                ],
              ),
            ),
            Obx(() => Visibility(
                visible: surveyController.plant10Controller
                        .selectedCBSDLeafSymptomSeverityPlant10.value >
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
                              groupValue: surveyController.plant10Controller
                                  .selectCBSDLeafSymptomLocationPlant10.value,
                              onChanged: (value) {
                                surveyController.plant10Controller
                                    .selectedCBSDLeafSymptomLocationPlant10(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_leaves'.tr),
                              value: "Only on upper leaves",
                              groupValue: surveyController.plant10Controller
                                  .selectCBSDLeafSymptomLocationPlant10.value,
                              onChanged: (value) {
                                surveyController.plant10Controller
                                    .selectedCBSDLeafSymptomLocationPlant10(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_lower_leaves'.tr),
                              value: "Upper and lower leaves",
                              groupValue: surveyController.plant10Controller
                                  .selectCBSDLeafSymptomLocationPlant10.value,
                              onChanged: (value) {
                                surveyController.plant10Controller
                                    .selectedCBSDLeafSymptomLocationPlant10(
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
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDStemSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDStemSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDStemSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDStemSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDStemSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDStemSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDStemSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDStemSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDStemSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDStemSymptomSeverityPlant10(value!);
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
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDRootSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDRootSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDRootSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDRootSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDRootSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDRootSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDRootSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDRootSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDRootSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDRootSymptomSeverityPlant10(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant10Controller
                        .selectedCBSDRootSymptomSeverityPlant10.value,
                    onChanged: (value) {
                      surveyController.plant10Controller
                          .selectCBSDRootSymptomSeverityPlant10(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              controller: surveyController
                  .plant10Controller.cbsdAdditionalNotesPlant10Controller,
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
              controller:
                  surveyController.plant10Controller.sbnPlant10Controller,
              enabled: true,
              decoration: InputDecoration(
                  labelText: 'sample_barcode'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'barcode_hint'.tr),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              controller:
                  surveyController.plant10Controller.msiPlant10Controller,
              enabled: true,
              decoration: InputDecoration(
                  labelText: 'manual_sample_hint'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'manual_sample_hint'.tr),
            ),
            SizedBox(height: 15.0),
            SizedBox(height: 30.0),
            Obx(() =>
                imagePickerPlant10Controller.selectedImagePlant10Path.value ==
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
                    : Image.file(File(imagePickerPlant10Controller
                        .selectedImagePlant10Path.value))),
            SizedBox(height: 10.0),
            Obx(() =>
                imagePickerPlant10Controller.selectedImagePlant10Path.value !=
                        ''
                    ? Text(
                        'Image Size: ${imagePickerPlant10Controller.selectedImagePlant10Size.value}',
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
                    imagePickerPlant10Controller.getImage(ImageSource.camera);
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
                    imagePickerPlant10Controller.getImage(ImageSource.gallery);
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
    );
  }
}

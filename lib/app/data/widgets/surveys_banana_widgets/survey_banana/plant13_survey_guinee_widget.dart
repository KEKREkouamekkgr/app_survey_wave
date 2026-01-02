import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import '../../../../modules/surveys_cassava_modules/addSurveysCassava/controllers/survey_controller.dart';
import '../../../databases/Helpers/ImagePath/AddImagePickers/image_picker_plant13.dart';

class Plant13SurveyGuineeWidget extends StatelessWidget {
  const Plant13SurveyGuineeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final SurveyController surveyController = Get.find<SurveyController>();

    ImagePickerPlant13Controller imagePickerPlant13Controller =
        Get.find<ImagePickerPlant13Controller>();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant13_page14'.tr,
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
                        .plant13Controller.selectedPlant13Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectPlant13Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('second_most_dominant'.tr),
                    value: "SecondMostDominant",
                    groupValue: surveyController
                        .plant13Controller.selectedPlant13Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectPlant13Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('third_most_dominant'.tr),
                    value: "ThirdMostDominant",
                    groupValue: surveyController
                        .plant13Controller.selectedPlant13Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectPlant13Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('other_cultivar'.tr),
                    value: "OtherCultivar",
                    groupValue: surveyController
                        .plant13Controller.selectedPlant13Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectPlant13Cultivar(value!);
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
                        .plant13Controller.whiteflyCountChoicePlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectWhiteflyCountChoicePlant13(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('no'.tr),
                    value: "No",
                    groupValue: surveyController
                        .plant13Controller.whiteflyCountChoicePlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectWhiteflyCountChoicePlant13(value!);
                      surveyController.plant13Controller.tnawl1Plant13Controller
                          .clear();
                      surveyController.plant13Controller.tnawl2Plant13Controller
                          .clear();
                      surveyController.plant13Controller.tnawl3Plant13Controller
                          .clear();
                      surveyController.plant13Controller.tnawl4Plant13Controller
                          .clear();
                      surveyController.plant13Controller.tnawl5Plant13Controller
                          .clear();
                    },
                  ),
                  Visibility(
                    visible: surveyController.plant13Controller
                            .whiteflyCountChoicePlant13.value ==
                        "Yes",
                    child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: surveyController
                                  .plant13Controller.tnawl1Plant13Controller,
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
                                  .plant13Controller.tnawl2Plant13Controller,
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
                                  .plant13Controller.tnawl3Plant13Controller,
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
                                  .plant13Controller.tnawl4Plant13Controller,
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
                                  .plant13Controller.tnawl5Plant13Controller,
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
                    groupValue: surveyController.plant13Controller
                        .selectedCmdSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCMDSymptomSeverityPlant13(value!);
                      // Réinitialiser les champs associés
                      surveyController.plant13Controller
                          .selectedCmdInfectionSourcePlant13.value = '';
                      surveyController.plant13Controller
                          .selectedCmdLeafSymptomLocationPlant13.value = '';
                      surveyController
                          .plant13Controller.cmdSystemicityNISControllerPlant13
                          .clear(); // Pour TextEditingController
                      // Réinitialise les cases à cocher associées
                      surveyController.plant13Controller
                          .resetCmdSymptomsDescriptionPlant13Checkboxes();
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant13Controller
                        .selectedCmdSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCMDSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant13Controller
                        .selectedCmdSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCMDSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant13Controller
                        .selectedCmdSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCMDSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant13Controller
                        .selectedCmdSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCMDSymptomSeverityPlant13(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            Obx(
              () => Visibility(
                visible: surveyController.plant13Controller
                        .selectedCmdSymptomSeverityPlant13.value >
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
                        () => Visibility(
                          child: RadioListTile<String>(
                            title: Text('cutting'.tr),
                            value: "cutting",
                            groupValue: surveyController.plant13Controller
                                .selectedCmdInfectionSourcePlant13.value,
                            onChanged: (value) {
                              surveyController.plant13Controller
                                  .selectCMDInfectionSourcePlant13(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text("whitefly".tr),
                          value: "whitefly",
                          groupValue: surveyController.plant13Controller
                              .selectedCmdInfectionSourcePlant13.value,
                          onChanged: (value) {
                            surveyController.plant13Controller
                                .selectCMDInfectionSourcePlant13(value!);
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
                          visible: surveyController.plant13Controller
                                  .selectedCmdInfectionSourcePlant13.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('lower_leaves'.tr),
                            value: 'Only on lower leaves',
                            groupValue: surveyController.plant13Controller
                                .selectedCmdLeafSymptomLocationPlant13.value,
                            onChanged: (value) {
                              surveyController.plant13Controller
                                  .selectCMDLeafSymptomLocationPlant13(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: surveyController.plant13Controller
                                  .selectedCmdInfectionSourcePlant13.value ==
                              "whitefly",
                          child: RadioListTile<String>(
                            title: Text('upper_leaves'.tr),
                            value: "Only on upper leaves",
                            groupValue: surveyController.plant13Controller
                                .selectedCmdLeafSymptomLocationPlant13.value,
                            onChanged: (value) {
                              surveyController.plant13Controller
                                  .selectCMDLeafSymptomLocationPlant13(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: surveyController.plant13Controller
                                  .selectedCmdInfectionSourcePlant13.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('upper_lower_leaves'.tr),
                            value: "both",
                            groupValue: surveyController.plant13Controller
                                .selectedCmdLeafSymptomLocationPlant13.value,
                            onChanged: (value) {
                              surveyController.plant13Controller
                                  .selectCMDLeafSymptomLocationPlant13(value!);
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 15.0),
                      TextFormField(
                        controller: surveyController.plant13Controller
                            .cmdSystemicityNISControllerPlant13,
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
                  .plant13Controller.cmdSystemicityTNSControllerPlant13,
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
                  visible: surveyController.plant13Controller
                          .selectedCmdSymptomSeverityPlant13.value >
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
                        value: surveyController.plant13Controller
                            .mosaicCMDSymptomsPlant13Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant13Controller
                              .toggleMosaicCMDSymptomsPlant13Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('leaf_distortion'.tr),
                        value: surveyController.plant13Controller
                            .leafDiscortionCMDSymptomsPlant13Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant13Controller
                              .toggleLeafDiscortionCMDSymptomsPlant13Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('vein_clearing'.tr),
                        value: surveyController.plant13Controller
                            .veinClearingCMDSymptomsPlant13Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant13Controller
                              .toggleVeinClearingCMDSymptomsPlant13Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('chlorotic_blotch'.tr),
                        value: surveyController.plant13Controller
                            .chloroticBlotchCMDSymptomsPlant13Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant13Controller
                              .toggleChloroticBlotchCMDSymptomsPlant13Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('filiforms'.tr),
                        value: surveyController.plant13Controller
                            .filiformsCMDSymptomsPlant13Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant13Controller
                              .toggleFiliformsCMDSymptomsPlant13Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('dieback'.tr),
                        value: surveyController.plant13Controller
                            .diebackCMDSymptomsPlant13Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant13Controller
                              .toggleDiebackCMDSymptomsPlant13Checkbox();
                        },
                      ),
                    ),
                  ])),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: surveyController
                  .plant13Controller.cmdAdditionalNotesPlant13Controller,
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
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDLeafSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDLeafSymptomSeverityPlant13(value!);
                      surveyController.plant13Controller
                          .selectCBSDLeafSymptomLocationPlant13.value = "";
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDLeafSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDLeafSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDLeafSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDLeafSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDLeafSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDLeafSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDLeafSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDLeafSymptomSeverityPlant13(value!);
                    },
                  ),
                ],
              ),
            ),
            Obx(() => Visibility(
                visible: surveyController.plant13Controller
                        .selectedCBSDLeafSymptomSeverityPlant13.value >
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
                              groupValue: surveyController.plant13Controller
                                  .selectCBSDLeafSymptomLocationPlant13.value,
                              onChanged: (value) {
                                surveyController.plant13Controller
                                    .selectedCBSDLeafSymptomLocationPlant13(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_leaves'.tr),
                              value: "Only on upper leaves",
                              groupValue: surveyController.plant13Controller
                                  .selectCBSDLeafSymptomLocationPlant13.value,
                              onChanged: (value) {
                                surveyController.plant13Controller
                                    .selectedCBSDLeafSymptomLocationPlant13(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_lower_leaves'.tr),
                              value: "Upper and lower leaves",
                              groupValue: surveyController.plant13Controller
                                  .selectCBSDLeafSymptomLocationPlant13.value,
                              onChanged: (value) {
                                surveyController.plant13Controller
                                    .selectedCBSDLeafSymptomLocationPlant13(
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
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDStemSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDStemSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDStemSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDStemSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDStemSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDStemSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDStemSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDStemSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDStemSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDStemSymptomSeverityPlant13(value!);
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
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDRootSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDRootSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDRootSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDRootSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDRootSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDRootSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDRootSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDRootSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDRootSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDRootSymptomSeverityPlant13(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant13Controller
                        .selectedCBSDRootSymptomSeverityPlant13.value,
                    onChanged: (value) {
                      surveyController.plant13Controller
                          .selectCBSDRootSymptomSeverityPlant13(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              controller: surveyController
                  .plant13Controller.cbsdAdditionalNotesPlant13Controller,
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
                  surveyController.plant13Controller.sbnPlant13Controller,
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
                  surveyController.plant13Controller.msiPlant13Controller,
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
                imagePickerPlant13Controller.selectedImagePlant13Path.value ==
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
                    : Image.file(File(imagePickerPlant13Controller
                        .selectedImagePlant13Path.value))),
            SizedBox(height: 10.0),
            Obx(() =>
                imagePickerPlant13Controller.selectedImagePlant13Path.value !=
                        ''
                    ? Text(
                        'Image Size: ${imagePickerPlant13Controller.selectedImagePlant13Size.value}',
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
                    imagePickerPlant13Controller.getImage(ImageSource.camera);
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
                    imagePickerPlant13Controller.getImage(ImageSource.gallery);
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

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import '../../../../modules/surveys_cassava_modules/addSurveysCassava/controllers/survey_controller.dart';
import '../../../databases/Helpers/ImagePath/AddImagePickers/image_picker_plant28.dart';

class Plant28SurveyGuineeWidget extends StatelessWidget {
  const Plant28SurveyGuineeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final SurveyController surveyController = Get.find<SurveyController>();
    ImagePickerPlant28Controller imagePickerPlant28Controller =
        Get.find<ImagePickerPlant28Controller>();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant28_page29'.tr,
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
                        .plant28Controller.selectedPlant28Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectPlant28Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('second_most_dominant'.tr),
                    value: "SecondMostDominant",
                    groupValue: surveyController
                        .plant28Controller.selectedPlant28Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectPlant28Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('third_most_dominant'.tr),
                    value: "ThirdMostDominant",
                    groupValue: surveyController
                        .plant28Controller.selectedPlant28Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectPlant28Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('other_cultivar'.tr),
                    value: "OtherCultivar",
                    groupValue: surveyController
                        .plant28Controller.selectedPlant28Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectPlant28Cultivar(value!);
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
                        .plant28Controller.whiteflyCountChoicePlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectWhiteflyCountChoicePlant28(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('no'.tr),
                    value: "No",
                    groupValue: surveyController
                        .plant28Controller.whiteflyCountChoicePlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectWhiteflyCountChoicePlant28(value!);
                      surveyController.plant28Controller.tnawl1Plant28Controller
                          .clear();
                      surveyController.plant28Controller.tnawl2Plant28Controller
                          .clear();
                      surveyController.plant28Controller.tnawl3Plant28Controller
                          .clear();
                      surveyController.plant28Controller.tnawl4Plant28Controller
                          .clear();
                      surveyController.plant28Controller.tnawl5Plant28Controller
                          .clear();
                    },
                  ),
                  Visibility(
                    visible: surveyController.plant28Controller
                            .whiteflyCountChoicePlant28.value ==
                        "Yes",
                    child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: surveyController
                                  .plant28Controller.tnawl1Plant28Controller,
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
                                  .plant28Controller.tnawl2Plant28Controller,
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
                                  .plant28Controller.tnawl3Plant28Controller,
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
                                  .plant28Controller.tnawl4Plant28Controller,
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
                                  .plant28Controller.tnawl5Plant28Controller,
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
                    groupValue: surveyController.plant28Controller
                        .selectedCmdSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCMDSymptomSeverityPlant28(value!);
                      // Réinitialiser les champs associés
                      surveyController.plant28Controller
                          .selectedCmdInfectionSourcePlant28.value = '';
                      surveyController.plant28Controller
                          .selectedCmdLeafSymptomLocationPlant28.value = '';
                      surveyController
                          .plant28Controller.cmdSystemicityNISControllerPlant28
                          .clear(); // Pour TextEditingController
                      // Réinitialise les cases à cocher associées
                      surveyController.plant28Controller
                          .resetCmdSymptomsDescriptionPlant28Checkboxes();
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant28Controller
                        .selectedCmdSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCMDSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant28Controller
                        .selectedCmdSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCMDSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant28Controller
                        .selectedCmdSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCMDSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant28Controller
                        .selectedCmdSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCMDSymptomSeverityPlant28(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            Obx(
              () => Visibility(
                visible: surveyController.plant28Controller
                        .selectedCmdSymptomSeverityPlant28.value >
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
                          groupValue: surveyController.plant28Controller
                              .selectedCmdInfectionSourcePlant28.value,
                          onChanged: (value) {
                            surveyController.plant28Controller
                                .selectCMDInfectionSourcePlant28(value!);
                          },
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text("whitefly".tr),
                          value: "whitefly",
                          groupValue: surveyController.plant28Controller
                              .selectedCmdInfectionSourcePlant28.value,
                          onChanged: (value) {
                            surveyController.plant28Controller
                                .selectCMDInfectionSourcePlant28(value!);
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
                          visible: surveyController.plant28Controller
                                  .selectedCmdInfectionSourcePlant28.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('lower_leaves'.tr),
                            value: 'Only on lower leaves',
                            groupValue: surveyController.plant28Controller
                                .selectedCmdLeafSymptomLocationPlant28.value,
                            onChanged: (value) {
                              surveyController.plant28Controller
                                  .selectCMDLeafSymptomLocationPlant28(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: surveyController.plant28Controller
                                  .selectedCmdInfectionSourcePlant28.value ==
                              "whitefly",
                          child: RadioListTile<String>(
                            title: Text('upper_leaves'.tr),
                            value: "Only on upper leaves",
                            groupValue: surveyController.plant28Controller
                                .selectedCmdLeafSymptomLocationPlant28.value,
                            onChanged: (value) {
                              surveyController.plant28Controller
                                  .selectCMDLeafSymptomLocationPlant28(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: surveyController.plant28Controller
                                  .selectedCmdInfectionSourcePlant28.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('upper_lower_leaves'.tr),
                            value: "both",
                            groupValue: surveyController.plant28Controller
                                .selectedCmdLeafSymptomLocationPlant28.value,
                            onChanged: (value) {
                              surveyController.plant28Controller
                                  .selectCMDLeafSymptomLocationPlant28(value!);
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 15.0),
                      TextFormField(
                        controller: surveyController.plant28Controller
                            .cmdSystemicityNISControllerPlant28,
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
                  .plant28Controller.cmdSystemicityTNSControllerPlant28,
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
                  visible: surveyController.plant28Controller
                          .selectedCmdSymptomSeverityPlant28.value >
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
                        value: surveyController.plant28Controller
                            .mosaicCMDSymptomsPlant28Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant28Controller
                              .toggleMosaicCMDSymptomsPlant28Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('leaf_distortion'.tr),
                        value: surveyController.plant28Controller
                            .leafDiscortionCMDSymptomsPlant28Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant28Controller
                              .toggleLeafDiscortionCMDSymptomsPlant28Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('vein_clearing'.tr),
                        value: surveyController.plant28Controller
                            .veinClearingCMDSymptomsPlant28Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant28Controller
                              .toggleVeinClearingCMDSymptomsPlant28Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('chlorotic_blotch'.tr),
                        value: surveyController.plant28Controller
                            .chloroticBlotchCMDSymptomsPlant28Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant28Controller
                              .toggleChloroticBlotchCMDSymptomsPlant28Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('filiforms'.tr),
                        value: surveyController.plant28Controller
                            .filiformsCMDSymptomsPlant28Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant28Controller
                              .toggleFiliformsCMDSymptomsPlant28Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('dieback'.tr),
                        value: surveyController.plant28Controller
                            .diebackCMDSymptomsPlant28Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant28Controller
                              .toggleDiebackCMDSymptomsPlant28Checkbox();
                        },
                      ),
                    ),
                  ])),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: surveyController
                  .plant28Controller.cmdAdditionalNotesPlant28Controller,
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
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDLeafSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDLeafSymptomSeverityPlant28(value!);
                      surveyController.plant28Controller
                          .selectCBSDLeafSymptomLocationPlant28.value = "";
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDLeafSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDLeafSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDLeafSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDLeafSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDLeafSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDLeafSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDLeafSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDLeafSymptomSeverityPlant28(value!);
                    },
                  ),
                ],
              ),
            ),
            Obx(() => Visibility(
                visible: surveyController.plant28Controller
                        .selectedCBSDLeafSymptomSeverityPlant28.value >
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
                              groupValue: surveyController.plant28Controller
                                  .selectCBSDLeafSymptomLocationPlant28.value,
                              onChanged: (value) {
                                surveyController.plant28Controller
                                    .selectedCBSDLeafSymptomLocationPlant28(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_leaves'.tr),
                              value: "Only on upper leaves",
                              groupValue: surveyController.plant28Controller
                                  .selectCBSDLeafSymptomLocationPlant28.value,
                              onChanged: (value) {
                                surveyController.plant28Controller
                                    .selectedCBSDLeafSymptomLocationPlant28(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_lower_leaves'.tr),
                              value: "Upper and lower leaves",
                              groupValue: surveyController.plant28Controller
                                  .selectCBSDLeafSymptomLocationPlant28.value,
                              onChanged: (value) {
                                surveyController.plant28Controller
                                    .selectedCBSDLeafSymptomLocationPlant28(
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
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDStemSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDStemSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDStemSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDStemSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDStemSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDStemSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDStemSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDStemSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDStemSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDStemSymptomSeverityPlant28(value!);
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
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDRootSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDRootSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDRootSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDRootSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDRootSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDRootSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDRootSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDRootSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDRootSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDRootSymptomSeverityPlant28(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant28Controller
                        .selectedCBSDRootSymptomSeverityPlant28.value,
                    onChanged: (value) {
                      surveyController.plant28Controller
                          .selectCBSDRootSymptomSeverityPlant28(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              controller: surveyController
                  .plant28Controller.cbsdAdditionalNotesPlant28Controller,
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
                  surveyController.plant28Controller.sbnPlant28Controller,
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
              controller:
                  surveyController.plant28Controller.msiPlant28Controller,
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
                imagePickerPlant28Controller.selectedImagePlant28Path.value ==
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
                    : Image.file(File(imagePickerPlant28Controller
                        .selectedImagePlant28Path.value))),
            SizedBox(height: 10.0),
            Obx(() =>
                imagePickerPlant28Controller.selectedImagePlant28Path.value !=
                        ''
                    ? Text(
                        'Image Size: ${imagePickerPlant28Controller.selectedImagePlant28Size.value}',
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
                    imagePickerPlant28Controller.getImage(ImageSource.camera);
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
                    imagePickerPlant28Controller.getImage(ImageSource.gallery);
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

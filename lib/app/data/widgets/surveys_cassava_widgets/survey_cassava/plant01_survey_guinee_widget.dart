import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant01.dart';
import '../../../../modules/surveys_cassava_modules/addSurveysCassava/controllers/survey_controller.dart';

class Plant01SurveyGuineeWidget extends StatelessWidget {
  const Plant01SurveyGuineeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final SurveyController surveyController = Get.find<SurveyController>();
    ImagePickerPlant1Controller imagePickerPlant1Controller =
        Get.find<ImagePickerPlant1Controller>();
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant1_page2'.tr,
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
                        .plant1Controller.selectedPlant1Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectPlant1Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('second_most_dominant'.tr),
                    value: "SecondMostDominant",
                    groupValue: surveyController
                        .plant1Controller.selectedPlant1Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectPlant1Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('third_most_dominant'.tr),
                    value: "ThirdMostDominant",
                    groupValue: surveyController
                        .plant1Controller.selectedPlant1Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectPlant1Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('other_cultivar'.tr),
                    value: "OtherCultivar",
                    groupValue: surveyController
                        .plant1Controller.selectedPlant1Cultivar.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectPlant1Cultivar(value!);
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
                        .plant1Controller.whiteflyCountChoicePlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectWhiteflyCountChoicePlant1(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('no'.tr),
                    value: "No",
                    groupValue: surveyController
                        .plant1Controller.whiteflyCountChoicePlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectWhiteflyCountChoicePlant1(value!);
                      surveyController.plant1Controller.tnawl1Plant1Controller
                          .clear();
                      surveyController.plant1Controller.tnawl2Plant1Controller
                          .clear();
                      surveyController.plant1Controller.tnawl3Plant1Controller
                          .clear();
                      surveyController.plant1Controller.tnawl4Plant1Controller
                          .clear();
                      surveyController.plant1Controller.tnawl5Plant1Controller
                          .clear();
                    },
                  ),
                  Visibility(
                    visible: surveyController
                            .plant1Controller.whiteflyCountChoicePlant1.value ==
                        "Yes",
                    child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: surveyController
                                  .plant1Controller.tnawl1Plant1Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d+')),
                                // autorise uniquement les chiffres de 0 à 9
                              ],
                              decoration: InputDecoration(
                                labelText: 'whitefly_leaf1'.tr,
                                prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                                border: OutlineInputBorder(),
                                hintText: 'whitefly_leaf1'.tr,
                              ),
                            ),
                            SizedBox(height: 15.0),
                            TextFormField(
                              controller: surveyController
                                  .plant1Controller.tnawl2Plant1Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d+')),
                                // autorise uniquement les chiffres de 0 à 9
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
                                  .plant1Controller.tnawl3Plant1Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d+')),
                                // autorise uniquement les chiffres de 0 à 9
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
                                  .plant1Controller.tnawl4Plant1Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d+')),
                                // autorise uniquement les chiffres de 0 à 9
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
                                  .plant1Controller.tnawl5Plant1Controller,
                              enabled: true,
                              keyboardType: TextInputType.number,
                              inputFormatters: [
                                FilteringTextInputFormatter.allow(
                                    RegExp(r'^\d+')),
                                // autorise uniquement les chiffres de 0 à 9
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
                    groupValue: surveyController.plant1Controller
                        .selectedCmdSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCMDSymptomSeverityPlant1(value!);
                      // Réinitialiser les champs associés
                      surveyController.plant1Controller
                          .selectedCmdInfectionSourcePlant1.value = '';
                      surveyController.plant1Controller
                          .selectedCmdLeafSymptomLocationPlant1.value = '';
                      surveyController
                          .plant1Controller.cmdSystemicityNISControllerPlant1
                          .clear(); // Pour TextEditingController
                      // Réinitialise les cases à cocher associées
                      surveyController.plant1Controller
                          .resetCmdSymptomsDescriptionPlant1Checkboxes();
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant1Controller
                        .selectedCmdSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCMDSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant1Controller
                        .selectedCmdSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCMDSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant1Controller
                        .selectedCmdSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCMDSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant1Controller
                        .selectedCmdSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCMDSymptomSeverityPlant1(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            Obx(
              () => Visibility(
                visible: surveyController.plant1Controller
                        .selectedCmdSymptomSeverityPlant1.value >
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
                          groupValue: surveyController.plant1Controller
                              .selectedCmdInfectionSourcePlant1.value,
                          onChanged: (value) {
                            surveyController.plant1Controller
                                .selectCMDInfectionSourcePlant1(value!);
                          },
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text("whitefly".tr),
                          value: "whitefly",
                          groupValue: surveyController.plant1Controller
                              .selectedCmdInfectionSourcePlant1.value,
                          onChanged: (value) {
                            surveyController.plant1Controller
                                .selectCMDInfectionSourcePlant1(value!);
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
                          visible: surveyController.plant1Controller
                                  .selectedCmdInfectionSourcePlant1.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('lower_leaves'.tr),
                            value: 'Only on lower leaves',
                            groupValue: surveyController.plant1Controller
                                .selectedCmdLeafSymptomLocationPlant1.value,
                            onChanged: (value) {
                              surveyController.plant1Controller
                                  .selectCMDLeafSymptomLocationPlant1(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: surveyController.plant1Controller
                                  .selectedCmdInfectionSourcePlant1.value ==
                              "whitefly",
                          child: RadioListTile<String>(
                            title: Text('upper_leaves'.tr),
                            value: "Only on upper leaves",
                            groupValue: surveyController.plant1Controller
                                .selectedCmdLeafSymptomLocationPlant1.value,
                            onChanged: (value) {
                              surveyController.plant1Controller
                                  .selectCMDLeafSymptomLocationPlant1(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: surveyController.plant1Controller
                                  .selectedCmdInfectionSourcePlant1.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('upper_lower_leaves'.tr),
                            value: "both",
                            groupValue: surveyController.plant1Controller
                                .selectedCmdLeafSymptomLocationPlant1.value,
                            onChanged: (value) {
                              surveyController.plant1Controller
                                  .selectCMDLeafSymptomLocationPlant1(value!);
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 15.0),
                      TextFormField(
                        controller: surveyController
                            .plant1Controller.cmdSystemicityNISControllerPlant1,
                        enabled: true,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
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
                  .plant1Controller.cmdSystemicityTNSControllerPlant1,
              enabled: true,
              keyboardType: TextInputType.number,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^[1-9][0-9]*$')),
              ],
              decoration: InputDecoration(
                labelText: 'cmd_systemicity_total_shoots'.tr,
                prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                border: OutlineInputBorder(),
                hintText: 'cmd_systemicity_total_shoots'.tr,
              ),
            ),
            Obx(
              () => Visibility(
                  visible: surveyController.plant1Controller
                          .selectedCmdSymptomSeverityPlant1.value >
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
                        value: surveyController.plant1Controller
                            .mosaicCMDSymptomsPlant1Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant1Controller
                              .toggleMosaicCMDSymptomsPlant1Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('leaf_distortion'.tr),
                        value: surveyController.plant1Controller
                            .leafDiscortionCMDSymptomsPlant1Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant1Controller
                              .toggleLeafDiscortionCMDSymptomsPlant1Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('vein_clearing'.tr),
                        value: surveyController.plant1Controller
                            .veinClearingCMDSymptomsPlant1Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant1Controller
                              .toggleVeinClearingCMDSymptomsPlant1Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('chlorotic_blotch'.tr),
                        value: surveyController.plant1Controller
                            .chloroticBlotchCMDSymptomsPlant1Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant1Controller
                              .toggleChloroticBlotchCMDSymptomsPlant1Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('filiforms'.tr),
                        value: surveyController.plant1Controller
                            .filiformsCMDSymptomsPlant1Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant1Controller
                              .toggleFiliformsCMDSymptomsPlant1Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('dieback'.tr),
                        value: surveyController.plant1Controller
                            .diebackCMDSymptomsPlant1Checked.value,
                        onChanged: (newValue) {
                          surveyController.plant1Controller
                              .toggleDiebackCMDSymptomsPlant1Checkbox();
                        },
                      ),
                    ),
                  ])),
            ),
            SizedBox(height: 20),
            TextFormField(
              enabled: true,
              minLines: 2, // ✅ Hauteur initiale (tu peux ajuster le nombre)
              maxLines:
                  null, // Permet au champ de texte de s'agrandir dynamiquement
              keyboardType: TextInputType.multiline,
              controller: surveyController
                  .plant1Controller.cmdAdditionalNotesPlant1Controller,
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
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDLeafSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDLeafSymptomSeverityPlant1(value!);
                      surveyController.plant1Controller
                          .selectCBSDLeafSymptomLocationPlant1.value = "";
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDLeafSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDLeafSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDLeafSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDLeafSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDLeafSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDLeafSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDLeafSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDLeafSymptomSeverityPlant1(value!);
                    },
                  ),
                ],
              ),
            ),
            Obx(() => Visibility(
                visible: surveyController.plant1Controller
                        .selectedCBSDLeafSymptomSeverityPlant1.value >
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
                              groupValue: surveyController.plant1Controller
                                  .selectCBSDLeafSymptomLocationPlant1.value,
                              onChanged: (value) {
                                surveyController.plant1Controller
                                    .selectedCBSDLeafSymptomLocationPlant1(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_leaves'.tr),
                              value: "Only on upper leaves",
                              groupValue: surveyController.plant1Controller
                                  .selectCBSDLeafSymptomLocationPlant1.value,
                              onChanged: (value) {
                                surveyController.plant1Controller
                                    .selectedCBSDLeafSymptomLocationPlant1(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_lower_leaves'.tr),
                              value: "Upper and lower leaves",
                              groupValue: surveyController.plant1Controller
                                  .selectCBSDLeafSymptomLocationPlant1.value,
                              onChanged: (value) {
                                surveyController.plant1Controller
                                    .selectedCBSDLeafSymptomLocationPlant1(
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
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDStemSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDStemSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDStemSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDStemSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDStemSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDStemSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDStemSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDStemSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDStemSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDStemSymptomSeverityPlant1(value!);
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
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDRootSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDRootSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDRootSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDRootSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDRootSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDRootSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDRootSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDRootSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDRootSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDRootSymptomSeverityPlant1(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: surveyController.plant1Controller
                        .selectedCBSDRootSymptomSeverityPlant1.value,
                    onChanged: (value) {
                      surveyController.plant1Controller
                          .selectCBSDRootSymptomSeverityPlant1(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              controller: surveyController
                  .plant1Controller.cbsdAdditionalNotesPlant1Controller,
              enabled: true,
              minLines: 2, // ✅ Hauteur initiale (tu peux ajuster le nombre)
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
              controller: surveyController.plant1Controller.sbnPlant1Controller,
              enabled: true,
              decoration: InputDecoration(
                  labelText: 'sample_barcode'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'barcode_hint'.tr),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              controller: surveyController.plant1Controller.msiPlant1Controller,
              enabled: true,
              decoration: InputDecoration(
                  labelText: 'manual_sample_hint'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'manual_sample_hint'.tr),
            ),
            SizedBox(height: 30.0),
            Obx(() =>
                imagePickerPlant1Controller.selectedImagePlant1Path.value == ''
                    ? Text(
                        'Select image from Camera/Gallery'.tr,
                        style: TextStyle(
                          fontSize: 16.0, // Taille de police
                          fontWeight: FontWeight.bold, // Style en gras
                          color: AppColors.blackWaveColor, // Couleur du texte
                          letterSpacing: 1.1, // Espacement des lettres
                        ),
                      )
                    : Image.file(File(imagePickerPlant1Controller
                        .selectedImagePlant1Path.value))),
            SizedBox(height: 10.0),
            Obx(() =>
                imagePickerPlant1Controller.selectedImagePlant1Path.value != ''
                    ? Text(
                        'Image Size: ${imagePickerPlant1Controller.selectedImagePlant1Size.value}',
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
                    imagePickerPlant1Controller.getImage(ImageSource.camera);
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
                    imagePickerPlant1Controller.getImage(ImageSource.gallery);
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

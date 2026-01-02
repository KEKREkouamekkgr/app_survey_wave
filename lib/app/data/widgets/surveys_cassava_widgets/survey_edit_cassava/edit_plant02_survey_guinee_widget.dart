import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';

import '../../../../modules/surveys_cassava_modules/editSurveysCassava/controllers/edit_survey_controller.dart';
import '../../../databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant02.dart';

class EditPlant02SurveyGuineeWidget extends StatelessWidget {
  const EditPlant02SurveyGuineeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final EditSurveyController editSurveyController =
        Get.find<EditSurveyController>();
    final EditImagePickerPlant2Controller editImagePickerPlant2Controller =
        Get.put(EditImagePickerPlant2Controller());
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant2_page3'.tr,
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
                    groupValue: editSurveyController
                        .editPlant2Controller.selectedPlant2Cultivar.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectPlant2Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('second_most_dominant'.tr),
                    value: "SecondMostDominant",
                    groupValue: editSurveyController
                        .editPlant2Controller.selectedPlant2Cultivar.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectPlant2Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('third_most_dominant'.tr),
                    value: "ThirdMostDominant",
                    groupValue: editSurveyController
                        .editPlant2Controller.selectedPlant2Cultivar.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectPlant2Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('other_cultivar'.tr),
                    value: "OtherCultivar",
                    groupValue: editSurveyController
                        .editPlant2Controller.selectedPlant2Cultivar.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectPlant2Cultivar(value!);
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
                    groupValue: editSurveyController
                        .editPlant2Controller.whiteflyCountChoicePlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectWhiteflyCountChoicePlant2(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('no'.tr),
                    value: "No",
                    groupValue: editSurveyController
                        .editPlant2Controller.whiteflyCountChoicePlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectWhiteflyCountChoicePlant2(value!);
                      editSurveyController
                          .editPlant2Controller.tnawl1Plant2Controller
                          .clear();
                      editSurveyController
                          .editPlant2Controller.tnawl2Plant2Controller
                          .clear();
                      editSurveyController
                          .editPlant2Controller.tnawl3Plant2Controller
                          .clear();
                      editSurveyController
                          .editPlant2Controller.tnawl4Plant2Controller
                          .clear();
                      editSurveyController
                          .editPlant2Controller.tnawl5Plant2Controller
                          .clear();
                    },
                  ),
                  Visibility(
                    visible: editSurveyController.editPlant2Controller
                            .whiteflyCountChoicePlant2.value ==
                        "Yes",
                    child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: editSurveyController
                                  .editPlant2Controller.tnawl1Plant2Controller,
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
                              controller: editSurveyController
                                  .editPlant2Controller.tnawl2Plant2Controller,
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
                              controller: editSurveyController
                                  .editPlant2Controller.tnawl3Plant2Controller,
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
                              controller: editSurveyController
                                  .editPlant2Controller.tnawl4Plant2Controller,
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
                              controller: editSurveyController
                                  .editPlant2Controller.tnawl5Plant2Controller,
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
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCmdSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCMDSymptomSeverityPlant2(value!);
                      // Réinitialiser les champs associés
                      editSurveyController.editPlant2Controller
                          .selectedCmdInfectionSourcePlant2.value = '';
                      editSurveyController.editPlant2Controller
                          .selectedCmdLeafSymptomLocationPlant2.value = '';
                      editSurveyController.editPlant2Controller
                          .cmdSystemicityNISControllerPlant2
                          .clear(); // Pour TextEditingController
                      // Réinitialise les cases à cocher associées
                      editSurveyController.editPlant2Controller
                          .resetCmdSymptomsDescriptionPlant2Checkboxes();
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCmdSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCMDSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCmdSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCMDSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCmdSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCMDSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCmdSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCMDSymptomSeverityPlant2(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            Obx(
              () => Visibility(
                visible: editSurveyController.editPlant2Controller
                        .selectedCmdSymptomSeverityPlant2.value >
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
                          groupValue: editSurveyController.editPlant2Controller
                              .selectedCmdInfectionSourcePlant2.value,
                          onChanged: (value) {
                            editSurveyController.editPlant2Controller
                                .selectCMDInfectionSourcePlant2(value!);
                          },
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text("whitefly".tr),
                          value: "whitefly",
                          groupValue: editSurveyController.editPlant2Controller
                              .selectedCmdInfectionSourcePlant2.value,
                          onChanged: (value) {
                            editSurveyController.editPlant2Controller
                                .selectCMDInfectionSourcePlant2(value!);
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
                          visible: editSurveyController.editPlant2Controller
                                  .selectedCmdInfectionSourcePlant2.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('lower_leaves'.tr),
                            value: 'Only on lower leaves',
                            groupValue: editSurveyController
                                .editPlant2Controller
                                .selectedCmdLeafSymptomLocationPlant2
                                .value,
                            onChanged: (value) {
                              editSurveyController.editPlant2Controller
                                  .selectCMDLeafSymptomLocationPlant2(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: editSurveyController.editPlant2Controller
                                  .selectedCmdInfectionSourcePlant2.value ==
                              "whitefly",
                          child: RadioListTile<String>(
                            title: Text('upper_leaves'.tr),
                            value: "Only on upper leaves",
                            groupValue: editSurveyController
                                .editPlant2Controller
                                .selectedCmdLeafSymptomLocationPlant2
                                .value,
                            onChanged: (value) {
                              editSurveyController.editPlant2Controller
                                  .selectCMDLeafSymptomLocationPlant2(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: editSurveyController.editPlant2Controller
                                  .selectedCmdInfectionSourcePlant2.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('upper_lower_leaves'.tr),
                            value: "both",
                            groupValue: editSurveyController
                                .editPlant2Controller
                                .selectedCmdLeafSymptomLocationPlant2
                                .value,
                            onChanged: (value) {
                              editSurveyController.editPlant2Controller
                                  .selectCMDLeafSymptomLocationPlant2(value!);
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 15.0),
                      TextFormField(
                        controller: editSurveyController.editPlant2Controller
                            .cmdSystemicityNISControllerPlant2,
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
              controller: editSurveyController
                  .editPlant2Controller.cmdSystemicityTNSControllerPlant2,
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
                  visible: editSurveyController.editPlant2Controller
                          .selectedCmdSymptomSeverityPlant2.value >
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
                        value: editSurveyController.editPlant2Controller
                            .mosaicCMDSymptomsPlant2Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant2Controller
                              .toggleMosaicCMDSymptomsPlant2Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('leaf_distortion'.tr),
                        value: editSurveyController.editPlant2Controller
                            .leafDiscortionCMDSymptomsPlant2Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant2Controller
                              .toggleLeafDiscortionCMDSymptomsPlant2Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('vein_clearing'.tr),
                        value: editSurveyController.editPlant2Controller
                            .veinClearingCMDSymptomsPlant2Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant2Controller
                              .toggleVeinClearingCMDSymptomsPlant2Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('chlorotic_blotch'.tr),
                        value: editSurveyController.editPlant2Controller
                            .chloroticBlotchCMDSymptomsPlant2Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant2Controller
                              .toggleChloroticBlotchCMDSymptomsPlant2Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('filiforms'.tr),
                        value: editSurveyController.editPlant2Controller
                            .filiformsCMDSymptomsPlant2Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant2Controller
                              .toggleFiliformsCMDSymptomsPlant2Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('dieback'.tr),
                        value: editSurveyController.editPlant2Controller
                            .diebackCMDSymptomsPlant2Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant2Controller
                              .toggleDiebackCMDSymptomsPlant2Checkbox();
                        },
                      ),
                    ),
                  ])),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: editSurveyController
                  .editPlant2Controller.cmdAdditionalNotesPlant2Controller,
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
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDLeafSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDLeafSymptomSeverityPlant2(value!);
                      editSurveyController.editPlant2Controller
                          .selectCBSDLeafSymptomLocationPlant2.value = "";
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDLeafSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDLeafSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDLeafSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDLeafSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDLeafSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDLeafSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDLeafSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDLeafSymptomSeverityPlant2(value!);
                    },
                  ),
                ],
              ),
            ),
            Obx(() => Visibility(
                visible: editSurveyController.editPlant2Controller
                        .selectedCBSDLeafSymptomSeverityPlant2.value >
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
                              groupValue: editSurveyController
                                  .editPlant2Controller
                                  .selectCBSDLeafSymptomLocationPlant2
                                  .value,
                              onChanged: (value) {
                                editSurveyController.editPlant2Controller
                                    .selectedCBSDLeafSymptomLocationPlant2(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_leaves'.tr),
                              value: "Only on upper leaves",
                              groupValue: editSurveyController
                                  .editPlant2Controller
                                  .selectCBSDLeafSymptomLocationPlant2
                                  .value,
                              onChanged: (value) {
                                editSurveyController.editPlant2Controller
                                    .selectedCBSDLeafSymptomLocationPlant2(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_lower_leaves'.tr),
                              value: "Upper and lower leaves",
                              groupValue: editSurveyController
                                  .editPlant2Controller
                                  .selectCBSDLeafSymptomLocationPlant2
                                  .value,
                              onChanged: (value) {
                                editSurveyController.editPlant2Controller
                                    .selectedCBSDLeafSymptomLocationPlant2(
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
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDStemSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDStemSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDStemSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDStemSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDStemSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDStemSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDStemSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDStemSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDStemSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDStemSymptomSeverityPlant2(value!);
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
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDRootSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDRootSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDRootSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDRootSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDRootSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDRootSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDRootSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDRootSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDRootSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDRootSymptomSeverityPlant2(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: editSurveyController.editPlant2Controller
                        .selectedCBSDRootSymptomSeverityPlant2.value,
                    onChanged: (value) {
                      editSurveyController.editPlant2Controller
                          .selectCBSDRootSymptomSeverityPlant2(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              controller: editSurveyController
                  .editPlant2Controller.cbsdAdditionalNotesPlant2Controller,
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
                  editSurveyController.editPlant2Controller.sbnPlant2Controller,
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
                  editSurveyController.editPlant2Controller.msiPlant2Controller,
              enabled: true,
              decoration: InputDecoration(
                  labelText: 'manual_sample_hint'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'manual_sample_hint'.tr),
            ),
            SizedBox(height: 15.0),
            SizedBox(height: 25.0),
            Obx(() => editImagePickerPlant2Controller
                        .editSelectedImagePlant2Path.value ==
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
                    File(editImagePickerPlant2Controller
                        .editSelectedImagePlant2Path.value),
                    height: 200.0,
                    width: double.infinity,
                    fit: BoxFit.cover)),
            // SizedBox(height: 10.0),
            //        Obx(() => Text('Test ${editImagePickerPlant2Controller.editSelectedImagePlant2Path.value}')),

            SizedBox(height: 10.0),
            Obx(() => editImagePickerPlant2Controller
                        .editSelectedImagePlant2Path.value !=
                    ''
                ? Text(
                    'Image Size: ${editImagePickerPlant2Controller.editSelectedImagePlant2Size.value}',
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
                    editImagePickerPlant2Controller
                        .getImage(ImageSource.camera);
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
                    editImagePickerPlant2Controller
                        .getImage(ImageSource.gallery);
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

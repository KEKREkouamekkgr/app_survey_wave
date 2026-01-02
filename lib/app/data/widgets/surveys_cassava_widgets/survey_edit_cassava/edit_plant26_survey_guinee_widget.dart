import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/editSurveysCassava/controllers/edit_survey_controller.dart';

import '../../../databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant26.dart';

class EditPlant26SurveyGuineeWidget extends StatelessWidget {
  const EditPlant26SurveyGuineeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final EditSurveyController editSurveyController =
        Get.find<EditSurveyController>();
    final EditImagePickerPlant26Controller editImagePickerPlant26Controller =
        Get.put(EditImagePickerPlant26Controller());

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant26_page27'.tr,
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
                        .editPlant26Controller.selectedPlant26Cultivar.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectPlant26Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('second_most_dominant'.tr),
                    value: "SecondMostDominant",
                    groupValue: editSurveyController
                        .editPlant26Controller.selectedPlant26Cultivar.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectPlant26Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('third_most_dominant'.tr),
                    value: "ThirdMostDominant",
                    groupValue: editSurveyController
                        .editPlant26Controller.selectedPlant26Cultivar.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectPlant26Cultivar(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('other_cultivar'.tr),
                    value: "OtherCultivar",
                    groupValue: editSurveyController
                        .editPlant26Controller.selectedPlant26Cultivar.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectPlant26Cultivar(value!);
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
                        .editPlant26Controller.whiteflyCountChoicePlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectWhiteflyCountChoicePlant26(value!);
                    },
                  ),
                  RadioListTile<String>(
                    title: Text('no'.tr),
                    value: "No",
                    groupValue: editSurveyController
                        .editPlant26Controller.whiteflyCountChoicePlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectWhiteflyCountChoicePlant26(value!);
                      editSurveyController
                          .editPlant26Controller.tnawl1Plant26Controller
                          .clear();
                      editSurveyController
                          .editPlant26Controller.tnawl2Plant26Controller
                          .clear();
                      editSurveyController
                          .editPlant26Controller.tnawl3Plant26Controller
                          .clear();
                      editSurveyController
                          .editPlant26Controller.tnawl4Plant26Controller
                          .clear();
                      editSurveyController
                          .editPlant26Controller.tnawl5Plant26Controller
                          .clear();
                    },
                  ),
                  Visibility(
                    visible: editSurveyController.editPlant26Controller
                            .whiteflyCountChoicePlant26.value ==
                        "Yes",
                    child: Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: editSurveyController
                                  .editPlant26Controller
                                  .tnawl1Plant26Controller,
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
                                  .editPlant26Controller
                                  .tnawl2Plant26Controller,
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
                                  .editPlant26Controller
                                  .tnawl3Plant26Controller,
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
                                  .editPlant26Controller
                                  .tnawl4Plant26Controller,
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
                                  .editPlant26Controller
                                  .tnawl5Plant26Controller,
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
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCmdSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCMDSymptomSeverityPlant26(value!);
                      // Réinitialiser les champs associés
                      editSurveyController.editPlant26Controller
                          .selectedCmdInfectionSourcePlant26.value = '';
                      editSurveyController.editPlant26Controller
                          .selectedCmdLeafSymptomLocationPlant26.value = '';
                      editSurveyController.editPlant26Controller
                          .cmdSystemicityNISControllerPlant26
                          .clear(); // Pour TextEditingController
                      // Réinitialise les cases à cocher associées
                      editSurveyController.editPlant26Controller
                          .resetCmdSymptomsDescriptionPlant26Checkboxes();
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCmdSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCMDSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCmdSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCMDSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCmdSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCMDSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCmdSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCMDSymptomSeverityPlant26(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            Obx(
              () => Visibility(
                visible: editSurveyController.editPlant26Controller
                        .selectedCmdSymptomSeverityPlant26.value >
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
                          groupValue: editSurveyController.editPlant26Controller
                              .selectedCmdInfectionSourcePlant26.value,
                          onChanged: (value) {
                            editSurveyController.editPlant26Controller
                                .selectCMDInfectionSourcePlant26(value!);
                          },
                        ),
                      ),
                      Obx(
                        () => RadioListTile<String>(
                          title: Text("whitefly".tr),
                          value: "whitefly",
                          groupValue: editSurveyController.editPlant26Controller
                              .selectedCmdInfectionSourcePlant26.value,
                          onChanged: (value) {
                            editSurveyController.editPlant26Controller
                                .selectCMDInfectionSourcePlant26(value!);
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
                          visible: editSurveyController.editPlant26Controller
                                  .selectedCmdInfectionSourcePlant26.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('lower_leaves'.tr),
                            value: 'Only on lower leaves',
                            groupValue: editSurveyController
                                .editPlant26Controller
                                .selectedCmdLeafSymptomLocationPlant26
                                .value,
                            onChanged: (value) {
                              editSurveyController.editPlant26Controller
                                  .selectCMDLeafSymptomLocationPlant26(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: editSurveyController.editPlant26Controller
                                  .selectedCmdInfectionSourcePlant26.value ==
                              "whitefly",
                          child: RadioListTile<String>(
                            title: Text('upper_leaves'.tr),
                            value: "Only on upper leaves",
                            groupValue: editSurveyController
                                .editPlant26Controller
                                .selectedCmdLeafSymptomLocationPlant26
                                .value,
                            onChanged: (value) {
                              editSurveyController.editPlant26Controller
                                  .selectCMDLeafSymptomLocationPlant26(value!);
                            },
                          ),
                        ),
                      ),
                      Obx(
                        () => Visibility(
                          visible: editSurveyController.editPlant26Controller
                                  .selectedCmdInfectionSourcePlant26.value ==
                              "cutting",
                          child: RadioListTile<String>(
                            title: Text('upper_lower_leaves'.tr),
                            value: "both",
                            groupValue: editSurveyController
                                .editPlant26Controller
                                .selectedCmdLeafSymptomLocationPlant26
                                .value,
                            onChanged: (value) {
                              editSurveyController.editPlant26Controller
                                  .selectCMDLeafSymptomLocationPlant26(value!);
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: 15.0),
                      TextFormField(
                        controller: editSurveyController.editPlant26Controller
                            .cmdSystemicityNISControllerPlant26,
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
                  .editPlant26Controller.cmdSystemicityTNSControllerPlant26,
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
                  visible: editSurveyController.editPlant26Controller
                          .selectedCmdSymptomSeverityPlant26.value >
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
                        value: editSurveyController.editPlant26Controller
                            .mosaicCMDSymptomsPlant26Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant26Controller
                              .toggleMosaicCMDSymptomsPlant26Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('leaf_distortion'.tr),
                        value: editSurveyController.editPlant26Controller
                            .leafDiscortionCMDSymptomsPlant26Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant26Controller
                              .toggleLeafDiscortionCMDSymptomsPlant26Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('vein_clearing'.tr),
                        value: editSurveyController.editPlant26Controller
                            .veinClearingCMDSymptomsPlant26Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant26Controller
                              .toggleVeinClearingCMDSymptomsPlant26Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('chlorotic_blotch'.tr),
                        value: editSurveyController.editPlant26Controller
                            .chloroticBlotchCMDSymptomsPlant26Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant26Controller
                              .toggleChloroticBlotchCMDSymptomsPlant26Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('filiforms'.tr),
                        value: editSurveyController.editPlant26Controller
                            .filiformsCMDSymptomsPlant26Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant26Controller
                              .toggleFiliformsCMDSymptomsPlant26Checkbox();
                        },
                      ),
                    ),
                    Obx(
                      () => CheckboxListTile(
                        title: Text('dieback'.tr),
                        value: editSurveyController.editPlant26Controller
                            .diebackCMDSymptomsPlant26Checked.value,
                        onChanged: (newValue) {
                          editSurveyController.editPlant26Controller
                              .toggleDiebackCMDSymptomsPlant26Checkbox();
                        },
                      ),
                    ),
                  ])),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: editSurveyController
                  .editPlant26Controller.cmdAdditionalNotesPlant26Controller,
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
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDLeafSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDLeafSymptomSeverityPlant26(value!);
                      editSurveyController.editPlant26Controller
                          .selectCBSDLeafSymptomLocationPlant26.value = "";
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDLeafSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDLeafSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDLeafSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDLeafSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDLeafSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDLeafSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDLeafSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDLeafSymptomSeverityPlant26(value!);
                    },
                  ),
                ],
              ),
            ),
            Obx(() => Visibility(
                visible: editSurveyController.editPlant26Controller
                        .selectedCBSDLeafSymptomSeverityPlant26.value >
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
                                  .editPlant26Controller
                                  .selectCBSDLeafSymptomLocationPlant26
                                  .value,
                              onChanged: (value) {
                                editSurveyController.editPlant26Controller
                                    .selectedCBSDLeafSymptomLocationPlant26(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_leaves'.tr),
                              value: "Only on upper leaves",
                              groupValue: editSurveyController
                                  .editPlant26Controller
                                  .selectCBSDLeafSymptomLocationPlant26
                                  .value,
                              onChanged: (value) {
                                editSurveyController.editPlant26Controller
                                    .selectedCBSDLeafSymptomLocationPlant26(
                                        value!);
                              },
                            ),
                            RadioListTile<String>(
                              title: Text('upper_lower_leaves'.tr),
                              value: "Upper and lower leaves",
                              groupValue: editSurveyController
                                  .editPlant26Controller
                                  .selectCBSDLeafSymptomLocationPlant26
                                  .value,
                              onChanged: (value) {
                                editSurveyController.editPlant26Controller
                                    .selectedCBSDLeafSymptomLocationPlant26(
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
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDStemSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDStemSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDStemSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDStemSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDStemSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDStemSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDStemSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDStemSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDStemSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDStemSymptomSeverityPlant26(value!);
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
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDRootSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDRootSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text('healthy'.tr),
                    value: 1,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDRootSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDRootSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("2"),
                    value: 2,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDRootSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDRootSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("3"),
                    value: 3,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDRootSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDRootSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("4"),
                    value: 4,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDRootSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDRootSymptomSeverityPlant26(value!);
                    },
                  ),
                  RadioListTile<int>(
                    title: Text("5"),
                    value: 5,
                    groupValue: editSurveyController.editPlant26Controller
                        .selectedCBSDRootSymptomSeverityPlant26.value,
                    onChanged: (value) {
                      editSurveyController.editPlant26Controller
                          .selectCBSDRootSymptomSeverityPlant26(value!);
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.0),
            TextFormField(
              controller: editSurveyController
                  .editPlant26Controller.cbsdAdditionalNotesPlant26Controller,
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
              controller: editSurveyController
                  .editPlant26Controller.sbnPlant26Controller,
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
              controller: editSurveyController
                  .editPlant26Controller.msiPlant26Controller,
              enabled: true,
              decoration: InputDecoration(
                  labelText: 'manual_sample_hint'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                  border: OutlineInputBorder(),
                  hintText: 'manual_sample_hint'.tr),
            ),
            SizedBox(height: 15.0),
            SizedBox(height: 25.0),
            Obx(() => editImagePickerPlant26Controller
                        .editSelectedImagePlant26Path.value ==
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
                    File(editImagePickerPlant26Controller
                        .editSelectedImagePlant26Path.value),
                    height: 200.0,
                    width: double.infinity,
                    fit: BoxFit.cover)),
            // SizedBox(height: 10.0),
            //        Obx(() => Text('Test ${editImagePickerPlant26Controller.editSelectedImagePlant26Path.value}')),

            SizedBox(height: 10.0),
            Obx(() => editImagePickerPlant26Controller
                        .editSelectedImagePlant26Path.value !=
                    ''
                ? Text(
                    'Image Size: ${editImagePickerPlant26Controller.editSelectedImagePlant26Size.value}',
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
                    editImagePickerPlant26Controller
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
                    editImagePickerPlant26Controller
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

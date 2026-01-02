import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/databases/Helpers/ImagePath/AddImagePickers/image_picker_plant01.dart';
import '../../../../modules/surveys_banana_modules/singleViewGestionSurveysBanana/controllers/single_gestion_surveys_banana_controller.dart';

class SinglePlant01SurveyBananaWidget extends StatelessWidget {
  const SinglePlant01SurveyBananaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SingleGestionSurveysBananaController
        singleViewGestionSurveysBananaController =
        Get.put(SingleGestionSurveysBananaController());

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
              height: 20.0,
            ),
            TextFormField(
              enabled: true,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
              ],
              controller: singleViewGestionSurveysBananaController
                  .singlePlant1BananaController
                  .totalSuckerNumberPlant1Controller,
              decoration: InputDecoration(
                labelText: 't_Sucker_number'.tr,
                prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                border: OutlineInputBorder(),
                hintText: 't_Sucker_number'.tr,
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            TextFormField(
              enabled: true,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
              ],
              controller: singleViewGestionSurveysBananaController
                  .singlePlant1BananaController.surveyedSuckerPlant1Controller,
              decoration: InputDecoration(
                labelText: 's_sucker'.tr,
                prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                border: OutlineInputBorder(),
                hintText: 's_sucker'.tr,
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            Text(
              'disease_state'.tr,
              style: TextStyle(
                fontSize: 20.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(height: 10.0),
            Obx(
              () => RadioListTile<String>(
                title: Text("asymptomatic".tr),
                value: "Asymptomatic = A",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionDiseaseStatePlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectOptionDiseaseState(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("symptomatic".tr),
                value: "Symptomatic = S",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionDiseaseStatePlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectOptionDiseaseState(value);
                  }
                },
              ),
            ),
            SizedBox(height: 25),
            Text(
              'symptoms'.tr,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            SizedBox(
              height: 20.0,
            ),
            Obx(
              () => CheckboxListTile(
                title: Text('No symptoms'.tr),
                value: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController.no_symptomsPlant1.value,
                onChanged: (newValue) {
                  singleViewGestionSurveysBananaController
                      .singlePlant1BananaController
                      .toggleNoSymptomsPlant1Checkbox();
                },
              ),
            ),
            Obx(
              () => CheckboxListTile(
                title: Text('Bunching'.tr),
                value: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController.bunchingPlant1.value,
                onChanged: (newValue) {
                  singleViewGestionSurveysBananaController
                      .singlePlant1BananaController
                      .toggleBunchingSymptomsPlant1Checkbox();
                },
              ),
            ),
            Obx(
              () => CheckboxListTile(
                title: Text('Dot-dash symptoms on leaves'.tr),
                value: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .dotDashSymptomsOnLeavesPlant1
                    .value,
                onChanged: (newValue) {
                  singleViewGestionSurveysBananaController
                      .singlePlant1BananaController
                      .toggledotDashSymptomsOnLeavesSymptomsPlant1Checkbox();
                },
              ),
            ),
            Obx(
              () => CheckboxListTile(
                title: Text('Dot-dash symptoms on petioles or pseudostem'.tr),
                value: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked
                    .value,
                onChanged: (newValue) {
                  singleViewGestionSurveysBananaController
                      .singlePlant1BananaController
                      .toggledotDashSymptomsOnPetiolesOrPseudostemPlant1Checkbox();
                },
              ),
            ),
            SizedBox(height: 10.0),
            Text(
              'severity_score'.tr,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("1 = no symptoms".tr),
                value: "1 = no symptoms",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionSeverityScorePlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectOptionSeverityScore(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("2 = dark green streaks on leaf lamina".tr),
                value: "2 = dark green streaks on leaf lamina",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionSeverityScorePlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectOptionSeverityScore(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("3 = dark green streaks on the petiole".tr),
                value: "3 = dark green streaks on the petiole",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionSeverityScorePlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectOptionSeverityScore(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("4 = chlorosis of leaf margin".tr),
                value: "4 = chlorosis of leaf margin",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionSeverityScorePlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectOptionSeverityScore(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("5 = reduction in leaf size".tr),
                value: "5 = reduction in leaf size",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionSeverityScorePlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectOptionSeverityScore(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("6 = bunchy top appearance".tr),
                value: "6 = bunchy top appearance",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionSeverityScorePlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectOptionSeverityScore(value);
                  }
                },
              ),
            ),
            SizedBox(height: 25),
            Text(
              'variety'.tr,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("sweet bananas".tr),
                value: "sweet banana",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionVarietyPlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectVariety(value);
                    if (value != "local variety") {
                      singleViewGestionSurveysBananaController
                          .singlePlant1BananaController
                          .localVarietyOtherPlant1Controller
                          .clear();
                    }
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("banana plantain".tr),
                value: "banana plantain",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionVarietyPlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectVariety(value);
                    if (value != "local variety") {
                      singleViewGestionSurveysBananaController
                          .singlePlant1BananaController
                          .localVarietyOtherPlant1Controller
                          .clear();
                    }
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text('Local variety'.tr),
                value: "local variety",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionVarietyPlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectVariety(value);
                    // Rien à vider ici, car c'est le champ à remplir
                  }
                },
              ),
            ),
            Obx(
              () => Visibility(
                visible: singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectedOptionVarietyPlant1
                        .value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: TextFormField(
                    controller: singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .localVarietyOtherPlant1Controller,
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
            ),
            SizedBox(height: 30.0),
            Text(
              'aphid_numbers'.tr,
              style: TextStyle(
                fontSize: 19.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(height: 20.0),
            Text(
              'aphid_numbers_emerging_leaf_sheath_plant'.tr,
              style: TextStyle(
                fontSize: 16.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(height: 10.0),
            TextFormField(
              controller: singleViewGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWinglessColoniesLeafSheathPlant1,
              enabled: true,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
              ],
              decoration: InputDecoration(
                  labelText: 'number_of_Wingless_Colonies'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                  border: OutlineInputBorder(),
                  hintText: 'number_of_Wingless_Colonies'.tr),
            ),
            SizedBox(height: 20.0),
            TextFormField(
              controller: singleViewGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWingedColoniesLeafSheathPlant1,
              enabled: true,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
              ],
              decoration: InputDecoration(
                  labelText: 'number_of_winged_colonies'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                  border: OutlineInputBorder(),
                  hintText: 'number_of_winged_colonies'.tr),
            ),
            SizedBox(height: 20.0),
            Text(
              'aphid_numbers_neck_plant'.tr,
              style: TextStyle(
                fontSize: 16.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(height: 10.0),
            TextFormField(
              controller: singleViewGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWinglessColoniesNeckPlant1,
              enabled: true,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
              ],
              decoration: InputDecoration(
                  labelText: 'number_of_Wingless_Colonies'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                  border: OutlineInputBorder(),
                  hintText: 'number_of_Wingless_Coloniess'.tr),
            ),
            SizedBox(height: 20.0),
            TextFormField(
              controller: singleViewGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWingedColoniesNeckPlant1,
              enabled: true,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
              ],
              decoration: InputDecoration(
                  labelText: 'number_of_winged_colonies'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                  border: OutlineInputBorder(),
                  hintText: 'number_of_winged_colonies'.tr),
            ),
            SizedBox(height: 20.0),
            Text(
              'aphid_numbers_base_of_pseudostem_plant'.tr,
              style: TextStyle(
                fontSize: 16.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(height: 10.0),
            TextFormField(
              controller: singleViewGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant1,
              enabled: true,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
              ],
              decoration: InputDecoration(
                  labelText: 'number_of_Wingless_Colonies'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                  border: OutlineInputBorder(),
                  hintText: 'number_of_Wingless_Colonies'.tr),
            ),
            SizedBox(height: 20.0),
            TextFormField(
              controller: singleViewGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant1,
              enabled: true,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[\.,]?\d*')),
              ],
              decoration: InputDecoration(
                  labelText: 'number_of_winged_colonies'.tr,
                  prefixIcon: Icon(FontAwesomeIcons.listNumeric),
                  border: OutlineInputBorder(),
                  hintText: 'number_of_winged_colonies'.tr),
            ),
            SizedBox(height: 20.0),
            Text(
              'disease_monitoring'.tr,
              style: TextStyle(
                fontSize: 16.0, // Taille de police
                fontWeight: FontWeight.bold, // Style en gras
                color: AppColors.blueFormColor, // Couleur du texte
                letterSpacing: 1.1, // Espacement des lettres
              ),
            ),
            SizedBox(height: 15.0),
            Text(
              'CMV'.tr,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Present = 1".tr),
                value: "present = 1",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController.selectedOptionCMVPlant1.value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectedCMV(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Absent = 0".tr),
                value: "absent = 0",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController.selectedOptionCMVPlant1.value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectedCMV(value);
                  }
                },
              ),
            ),
            SizedBox(height: 20.0),
            Text(
              'BSV'.tr,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Present = 1".tr),
                value: "present = 1",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController.selectedOptionBSVPlant1.value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectBSV(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Absent = 0".tr),
                value: "absent = 0",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController.selectedOptionBSVPlant1.value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectBSV(value);
                  }
                },
              ),
            ),
            Text(
              'BXW'.tr,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Present = 1".tr),
                value: "present = 1",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController.selectedOptionBXWPlant1.value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectBXW(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Absent = 0".tr),
                value: "absent = 0",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController.selectedOptionBXWPlant1.value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectBXW(value);
                  }
                },
              ),
            ),
            Text(
              'Sigatoka'.tr,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Present = 1".tr),
                value: "present = 1",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionSigatokaPlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectSigatoka(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Absent = 0".tr),
                value: "absent = 0",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionSigatokaPlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectSigatoka(value);
                  }
                },
              ),
            ),
            Text(
              'Fusarium wilt'.tr,
              style: TextStyle(
                fontSize: 17.0,
                fontWeight: FontWeight.bold,
                color: AppColors.blackWaveColor,
                letterSpacing: 1.1,
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Present = 1".tr),
                value: "present = 1",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionFusariumWiltPlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectFusariumWilt(value);
                  }
                },
              ),
            ),
            Obx(
              () => RadioListTile<String>(
                title: Text("Absent = 0".tr),
                value: "absent = 0",
                groupValue: singleViewGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedOptionFusariumWiltPlant1
                    .value,
                onChanged: (value) {
                  if (value != null) {
                    singleViewGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectFusariumWilt(value);
                  }
                },
              ),
            ),
            SizedBox(height: 20.0),
            TextFormField(
              controller: singleViewGestionSurveysBananaController
                  .singlePlant1BananaController.sampleCollectedPlant1Controller,
              enabled: true,
              decoration: InputDecoration(
                labelText: 'Did you collect the sample ?'.tr,
                prefixIcon: Icon(FontAwesomeIcons.penToSquare),
                border: OutlineInputBorder(),
                hintText: 'Did you collect the sample ?'.tr,
              ),
            ),
            SizedBox(height: 30.0),
          ],
        ),
      ),
    );
  }
}

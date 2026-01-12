import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';

import '../../../../modules/surveys_banana_modules/singleViewGestionSurveysBanana/controllers/single_gestion_surveys_banana_controller.dart';
import '../widget_banana.dart';

class SinglePlant01SurveyBananaWidget extends StatelessWidget {
  const SinglePlant01SurveyBananaWidget({super.key});

  @override
  Widget build(BuildContext context) {
    SingleGestionSurveysBananaController singleGestionSurveysBananaController =
        Get.put(SingleGestionSurveysBananaController());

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
            WidgetBanana.customTextFormField(
              readOnly: true,
              enabled: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .totalSuckerNumberPlant1Controller,
              labelText: 't_Sucker_number'.tr,
              hintText: 't_Sucker_number'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*[\.,]?\d*'),
                ),
              ],
            ),
            SizedBox(
              height: 20.0,
            ),
            WidgetBanana.customTextFormField(
              readOnly: true,
              enabled: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant1BananaController.surveyedSuckerPlant1Controller,
              labelText: 's_sucker'.tr,
              hintText: 's_sucker'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*[\.,]?\d*'),
                ),
              ],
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
            WidgetBanana.customRadioTile(
              title: "asymptomatic".tr,
              value: "Asymptomatic = A",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionDiseaseStatePlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionDiseaseStatePlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectOptionDiseaseState,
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
            WidgetBanana.customCheckboxTile(
              title: 'No_symptoms'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant1BananaController.no_symptomsPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.toggleNoSymptomsPlant1Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant1BananaController.bunchingPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .toggleBunchingSymptomsPlant1Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant1BananaController.dotDashSymptomsOnLeavesPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .toggledotDashSymptomsOnLeavesSymptomsPlant1Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant1Checked,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant1Checkbox,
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
            WidgetBanana.customRadioTile(
              title: "1=no_symptoms".tr,
              value: "1 = no symptoms",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionSeverityScorePlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionSeverityScorePlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionSeverityScorePlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionSeverityScorePlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionSeverityScorePlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionSeverityScorePlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectOptionSeverityScore,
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
            WidgetBanana.customRadioTile(
              title: "sweet_bananas".tr,
              value: "sweet banana",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionVarietyPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionVarietyPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionVarietyPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: singleGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectedOptionVarietyPlant1
                        .value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    controller: singleGestionSurveysBananaController
                        .singlePlant1BananaController
                        .localVarietyOtherPlant1Controller,
                    labelText: 'other'.tr,
                    hintText: 'other'.tr,
                    prefixIcon: FontAwesomeIcons.penToSquare,
                    readOnly: true,
                    enabled: true,
                  ),
                ),
              ),
            ),
            Obx(() => singleGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectedImagePlant1Path
                        .value ==
                    ''
                ? Text(
                    'Select_image_from_Camera/Gallery'.tr,
                    style: TextStyle(
                      fontSize: 16.0, // Taille de police
                      fontWeight: FontWeight.bold, // Style en gras
                      color: AppColors.blackWaveColor, // Couleur du texte
                      letterSpacing: 1.1, // Espacement des lettres
                    ),
                  )
                : Image.file(File(singleGestionSurveysBananaController
                    .singlePlant1BananaController
                    .selectedImagePlant1Path
                    .value))),
            SizedBox(height: 10.0),
            Obx(() => singleGestionSurveysBananaController
                        .singlePlant1BananaController
                        .selectedImagePlant1Path
                        .value !=
                    ''
                ? Text(
                    'Image Size/Taille de l\'image: ${singleGestionSurveysBananaController.singlePlant1BananaController.selectedImagePlant1Size.value}',
                    style: TextStyle(
                      fontSize: 14.0, // Taille de police
                      color: AppColors.blackWaveColor, // Couleur du texte
                    ),
                  )
                : SizedBox.shrink()),
            SizedBox(height: 10.0),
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
            WidgetBanana.customTextFormField(
              readOnly: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWinglessColoniesLeafSheathPlant1,
              labelText: 'number_of_Wingless_Colonies'.tr,
              hintText: 'number_of_Wingless_Colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
              enabled: true,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*[\.,]?\d*'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            WidgetBanana.customTextFormField(
              readOnly: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWingedColoniesLeafSheathPlant1,
              labelText: 'number_of_winged_colonies'.tr,
              hintText: 'number_of_winged_colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
              enabled: true,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*[\.,]?\d*'),
                ),
              ],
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
            WidgetBanana.customTextFormField(
              readOnly: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWinglessColoniesNeckPlant1,
              labelText: 'number_of_Wingless_Colonies'.tr,
              hintText: 'number_of_Wingless_Coloniess'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
              enabled: true,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*[\.,]?\d*'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            WidgetBanana.customTextFormField(
              readOnly: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWingedColoniesNeckPlant1,
              labelText: 'number_of_winged_colonies'.tr,
              hintText: 'number_of_winged_colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
              enabled: true,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*[\.,]?\d*'),
                ),
              ],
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
            WidgetBanana.customTextFormField(
              readOnly: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant1,
              labelText: 'number_of_Wingless_Colonies'.tr,
              hintText: 'number_of_Wingless_Colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
              enabled: true,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*[\.,]?\d*'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            WidgetBanana.customTextFormField(
              readOnly: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant1,
              labelText: 'number_of_winged_colonies'.tr,
              hintText: 'number_of_winged_colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
              enabled: true,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [
                FilteringTextInputFormatter.allow(
                  RegExp(r'^\d*[\.,]?\d*'),
                ),
              ],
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
            WidgetBanana.customRadioTile(
              title: "Present = 1".tr,
              value: "present = 1",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionCMVPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionCMVPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedCMV,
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
            WidgetBanana.customRadioTile(
              title: "Present = 1".tr,
              value: "present = 1",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionBSVPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionBSVPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectBSV,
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
            WidgetBanana.customRadioTile(
              title: "Present = 1".tr,
              value: "present = 1",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionBXWPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionBXWPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectBXW,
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
            WidgetBanana.customRadioTile(
              title: "Present = 1".tr,
              value: "present = 1",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionSigatokaPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectedOptionSigatokaPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectSigatoka,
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
            WidgetBanana.customRadioTile(
              title: "Present = 1".tr,
              value: "present = 1",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionFusariumWiltPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant1BananaController
                  .selectedOptionFusariumWiltPlant1,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant1BananaController.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              readOnly: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant1BananaController.sampleCollectedPlant1Controller,
              enabled: true,
              labelText: 'Did you collect the sample ?'.tr,
              hintText: 'Did you collect the sample ?'.tr,
              prefixIcon: FontAwesomeIcons.penToSquare,
            ),
            SizedBox(height: 30.0),
          ],
        ),
      ),
    );
  }
}

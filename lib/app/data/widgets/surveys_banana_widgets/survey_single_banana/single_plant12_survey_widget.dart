import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';

import '../../../../modules/surveys_banana_modules/singleViewGestionSurveysBanana/controllers/single_gestion_surveys_banana_controller.dart';
import '../widget_banana.dart';

class SinglePlant12SurveyBananaWidget extends StatelessWidget {
  const SinglePlant12SurveyBananaWidget({super.key});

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
              'plant12_page13'.tr,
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
                  .singlePlant12BananaController
                  .totalSuckerNumberPlant12Controller,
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
                  .singlePlant12BananaController
                  .surveyedSuckerPlant12Controller,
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
                  .singlePlant12BananaController
                  .selectedOptionDiseaseStatePlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .selectedOptionDiseaseStatePlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectOptionDiseaseState,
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
                  .singlePlant12BananaController.no_symptomsPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .toggleNoSymptomsPlant12Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant12BananaController.bunchingPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .toggleBunchingSymptomsPlant12Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant12BananaController.dotDashSymptomsOnLeavesPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .toggledotDashSymptomsOnLeavesSymptomsPlant12Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant12Checked,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant12Checkbox,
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
                  .singlePlant12BananaController
                  .selectedOptionSeverityScorePlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .selectedOptionSeverityScorePlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .selectedOptionSeverityScorePlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .selectedOptionSeverityScorePlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .selectedOptionSeverityScorePlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .selectedOptionSeverityScorePlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectOptionSeverityScore,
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
                  .singlePlant12BananaController.selectedOptionVarietyPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectedOptionVarietyPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectedOptionVarietyPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: singleGestionSurveysBananaController
                        .singlePlant12BananaController
                        .selectedOptionVarietyPlant12
                        .value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    controller: singleGestionSurveysBananaController
                        .singlePlant12BananaController
                        .localVarietyOtherPlant12Controller,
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
                        .singlePlant12BananaController
                        .selectedImagePlant12Path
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
                    .singlePlant12BananaController
                    .selectedImagePlant12Path
                    .value))),
            SizedBox(height: 10.0),
            Obx(() => singleGestionSurveysBananaController
                        .singlePlant12BananaController
                        .selectedImagePlant12Path
                        .value !=
                    ''
                ? Text(
                    'Image Size/Taille de l\'image: ${singleGestionSurveysBananaController.singlePlant12BananaController.selectedImagePlant12Size.value}',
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
                  .singlePlant12BananaController
                  .numberOfWinglessColoniesLeafSheathPlant12,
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
                  .singlePlant12BananaController
                  .numberOfWingedColoniesLeafSheathPlant12,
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
                  .singlePlant12BananaController
                  .numberOfWinglessColoniesNeckPlant12,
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
                  .singlePlant12BananaController
                  .numberOfWingedColoniesNeckPlant12,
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
                  .singlePlant12BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant12,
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
                  .singlePlant12BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant12,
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
                  .singlePlant12BananaController.selectedOptionCMVPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectedOptionCMVPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectedCMV,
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
                  .singlePlant12BananaController.selectedOptionBSVPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectedOptionBSVPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectBSV,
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
                  .singlePlant12BananaController.selectedOptionBXWPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectedOptionBXWPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectBXW,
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
                  .singlePlant12BananaController.selectedOptionSigatokaPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectedOptionSigatokaPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectSigatoka,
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
                  .singlePlant12BananaController
                  .selectedOptionFusariumWiltPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .selectedOptionFusariumWiltPlant12,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant12BananaController.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              readOnly: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant12BananaController
                  .sampleCollectedPlant12Controller,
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

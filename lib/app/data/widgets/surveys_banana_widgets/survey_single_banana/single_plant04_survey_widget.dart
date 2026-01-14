import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';

import '../../../../modules/surveys_banana_modules/singleViewGestionSurveysBanana/controllers/single_gestion_surveys_banana_controller.dart';
import '../widget_banana.dart';

class SinglePlant04SurveyBananaWidget extends StatelessWidget {
  const SinglePlant04SurveyBananaWidget({super.key});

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
              'plant4_page5'.tr,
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
                  .singlePlant4BananaController
                  .totalSuckerNumberPlant4Controller,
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
                  .singlePlant4BananaController.surveyedSuckerPlant4Controller,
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
                  .singlePlant4BananaController
                  .selectedOptionDiseaseStatePlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .selectedOptionDiseaseStatePlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectOptionDiseaseState,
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
                  .singlePlant4BananaController.no_symptomsPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.toggleNoSymptomsPlant4Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant4BananaController.bunchingPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .toggleBunchingSymptomsPlant4Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant4BananaController.dotDashSymptomsOnLeavesPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .toggledotDashSymptomsOnLeavesSymptomsPlant4Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant4Checked,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant4Checkbox,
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
                  .singlePlant4BananaController
                  .selectedOptionSeverityScorePlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .selectedOptionSeverityScorePlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .selectedOptionSeverityScorePlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .selectedOptionSeverityScorePlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .selectedOptionSeverityScorePlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .selectedOptionSeverityScorePlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectOptionSeverityScore,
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
                  .singlePlant4BananaController.selectedOptionVarietyPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectedOptionVarietyPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectedOptionVarietyPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: singleGestionSurveysBananaController
                        .singlePlant4BananaController
                        .selectedOptionVarietyPlant4
                        .value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    controller: singleGestionSurveysBananaController
                        .singlePlant4BananaController
                        .localVarietyOtherPlant4Controller,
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
                        .singlePlant4BananaController
                        .selectedImagePlant4Path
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
                    .singlePlant4BananaController
                    .selectedImagePlant4Path
                    .value))),
            SizedBox(height: 10.0),
            Obx(() => singleGestionSurveysBananaController
                        .singlePlant4BananaController
                        .selectedImagePlant4Path
                        .value !=
                    ''
                ? Text(
                    'Image Size/Taille de l\'image: ${singleGestionSurveysBananaController.singlePlant4BananaController.selectedImagePlant4Size.value}',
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
                  .singlePlant4BananaController
                  .numberOfWinglessColoniesLeafSheathPlant4,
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
                  .singlePlant4BananaController
                  .numberOfWingedColoniesLeafSheathPlant4,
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
                  .singlePlant4BananaController
                  .numberOfWinglessColoniesNeckPlant4,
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
                  .singlePlant4BananaController
                  .numberOfWingedColoniesNeckPlant4,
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
                  .singlePlant4BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant4,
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
                  .singlePlant4BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant4,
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
                  .singlePlant4BananaController.selectedOptionCMVPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectedOptionCMVPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectedCMV,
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
                  .singlePlant4BananaController.selectedOptionBSVPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectedOptionBSVPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectBSV,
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
                  .singlePlant4BananaController.selectedOptionBXWPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectedOptionBXWPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectBXW,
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
                  .singlePlant4BananaController.selectedOptionSigatokaPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectedOptionSigatokaPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectSigatoka,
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
                  .singlePlant4BananaController
                  .selectedOptionFusariumWiltPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: singleGestionSurveysBananaController
                  .singlePlant4BananaController
                  .selectedOptionFusariumWiltPlant4,
              onChanged: singleGestionSurveysBananaController
                  .singlePlant4BananaController.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              readOnly: true,
              controller: singleGestionSurveysBananaController
                  .singlePlant4BananaController.sampleCollectedPlant4Controller,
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

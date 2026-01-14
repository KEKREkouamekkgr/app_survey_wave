import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/widget_banana.dart';
import 'package:wave_center/app/modules/surveys_banana_modules/addSurveysBanana/controllers/add_surveys_banana_controller.dart';

import '../../../databases/Helpers/ImagePath/AddImagePickers/image_picker_plant13.dart';

class Plant13SurveyBananaWidget extends StatefulWidget {
  const Plant13SurveyBananaWidget({super.key});

  @override
  State<Plant13SurveyBananaWidget> createState() =>
      _Plant13SurveyBananaWidgetState();
}

class _Plant13SurveyBananaWidgetState extends State<Plant13SurveyBananaWidget> {
  final FocusNode _focusNodePlant13_106 = FocusNode();
  final FocusNode _focusNodePlant13_107 = FocusNode();
  final FocusNode _focusNodePlant13_108 = FocusNode();
  final FocusNode _focusNodePlant13_109 = FocusNode();
  final FocusNode _focusNodePlant13_110 = FocusNode();
  final FocusNode _focusNodePlant13_111 = FocusNode();
  final FocusNode _focusNodePlant13_112 = FocusNode();
  final FocusNode _focusNodePlant13_113 = FocusNode();
  final FocusNode _focusNodePlant13_114 = FocusNode();
  final FocusNode _focusNodePlant13_115 = FocusNode();

  @override
  void dispose() {
    _focusNodePlant13_106.dispose();
    _focusNodePlant13_107.dispose();
    _focusNodePlant13_108.dispose();
    _focusNodePlant13_109.dispose();
    _focusNodePlant13_110.dispose();
    _focusNodePlant13_111.dispose();
    _focusNodePlant13_112.dispose();
    _focusNodePlant13_113.dispose();
    _focusNodePlant13_114.dispose();
    _focusNodePlant13_115.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AddSurveyControllerBanana addSurveyControllerBanana =
        Get.find<AddSurveyControllerBanana>();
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
              height: 20.0,
            ),
            WidgetBanana.customTextFormField(
              focusNode: _focusNodePlant13_106,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNodePlant13_107);
              },
              controller: addSurveyControllerBanana
                  .plant13ControllerBanana.totalSuckerNumberPlant13Controller,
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
              focusNode: _focusNodePlant13_107,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNodePlant13_108);
              },
              controller: addSurveyControllerBanana
                  .plant13ControllerBanana.surveyedSuckerPlant13Controller,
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
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionDiseaseStatePlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionDiseaseStatePlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectOptionDiseaseState,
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
            const SizedBox(height: 20),
            WidgetBanana.customCheckboxTile(
              title: 'No_symptoms'.tr,
              value: addSurveyControllerBanana
                  .plant13ControllerBanana.no_symptomsPlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.toggleNoSymptomsPlant13Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: addSurveyControllerBanana
                  .plant13ControllerBanana.bunchingPlant13,
              onChanged: addSurveyControllerBanana.plant13ControllerBanana
                  .toggleBunchingSymptomsPlant13Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: addSurveyControllerBanana
                  .plant13ControllerBanana.dotDashSymptomsOnLeavesPlant13,
              onChanged: addSurveyControllerBanana.plant13ControllerBanana
                  .toggledotDashSymptomsOnLeavesSymptomsPlant13Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: addSurveyControllerBanana.plant13ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant13Checked,
              onChanged: addSurveyControllerBanana.plant13ControllerBanana
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant13Checkbox,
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
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionSeverityScorePlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionSeverityScorePlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionSeverityScorePlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionSeverityScorePlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionSeverityScorePlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionSeverityScorePlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectOptionSeverityScore,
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
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionVarietyPlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionVarietyPlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionVarietyPlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: addSurveyControllerBanana.plant13ControllerBanana
                        .selectedOptionVarietyPlant13.value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    focusNode: _focusNodePlant13_108,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context)
                          .requestFocus(_focusNodePlant13_109);
                    },
                    controller: addSurveyControllerBanana
                        .plant13ControllerBanana
                        .localVarietyOtherPlant13Controller,
                    labelText: 'other'.tr,
                    hintText: 'other'.tr,
                    prefixIcon: FontAwesomeIcons.penToSquare,
                    validator: (value) {
                      if (addSurveyControllerBanana.plant13ControllerBanana
                              .selectedOptionVarietyPlant13.value ==
                          "local variety") {
                        if (value == null || value.isEmpty) {
                          return 'other'.tr;
                        }
                      }
                      return null;
                    },
                  ),
                ),
              ),
            ),
            SizedBox(height: 25.0),
            Obx(() =>
                imagePickerPlant13Controller.selectedImagePlant13Path.value ==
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
                    : Image.file(File(imagePickerPlant13Controller
                        .selectedImagePlant13Path.value))),
            SizedBox(height: 10.0),
            Obx(() =>
                imagePickerPlant13Controller.selectedImagePlant13Path.value !=
                        ''
                    ? Text(
                        'Image Size/Taille de l\'image: ${imagePickerPlant13Controller.selectedImagePlant13Size.value}',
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
            WidgetBanana.customTextFormField(
              focusNode: _focusNodePlant13_109,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNodePlant13_110);
              },
              controller: addSurveyControllerBanana.plant13ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant13,
              labelText: 'number_of_Wingless_Colonies'.tr,
              hintText: 'number_of_Wingless_Colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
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
              focusNode: _focusNodePlant13_110,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNodePlant13_111);
              },
              controller: addSurveyControllerBanana.plant13ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant13,
              labelText: 'number_of_winged_colonies'.tr,
              hintText: 'number_of_winged_colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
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
              focusNode: _focusNodePlant13_111,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNodePlant13_112);
              },
              controller: addSurveyControllerBanana
                  .plant13ControllerBanana.numberOfWinglessColoniesNeckPlant13,
              labelText: 'number_of_Wingless_Colonies'.tr,
              hintText: 'number_of_Wingless_Colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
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
              focusNode: _focusNodePlant13_112,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNodePlant13_113);
              },
              controller: addSurveyControllerBanana
                  .plant13ControllerBanana.numberOfWingedColoniesNeckPlant13,
              labelText: 'number_of_winged_colonies'.tr,
              hintText: 'number_of_winged_colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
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
              focusNode: _focusNodePlant13_113,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNodePlant13_114);
              },
              controller: addSurveyControllerBanana.plant13ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant13,
              labelText: 'number_of_Wingless_Colonies'.tr,
              hintText: 'number_of_Wingless_Colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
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
              focusNode: _focusNodePlant13_114,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNodePlant13_115);
              },
              controller: addSurveyControllerBanana.plant13ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant13,
              labelText: 'number_of_winged_colonies'.tr,
              hintText: 'number_of_winged_colonies'.tr,
              prefixIcon: FontAwesomeIcons.listNumeric,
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
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionCMVPlant13,
              onChanged:
                  addSurveyControllerBanana.plant13ControllerBanana.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionCMVPlant13,
              onChanged:
                  addSurveyControllerBanana.plant13ControllerBanana.selectedCMV,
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
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionBSVPlant13,
              onChanged:
                  addSurveyControllerBanana.plant13ControllerBanana.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionBSVPlant13,
              onChanged:
                  addSurveyControllerBanana.plant13ControllerBanana.selectBSV,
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
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionBXWPlant13,
              onChanged:
                  addSurveyControllerBanana.plant13ControllerBanana.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionBXWPlant13,
              onChanged:
                  addSurveyControllerBanana.plant13ControllerBanana.selectBXW,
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
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionSigatokaPlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionSigatokaPlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectSigatoka,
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
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionFusariumWiltPlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant13ControllerBanana.selectedOptionFusariumWiltPlant13,
              onChanged: addSurveyControllerBanana
                  .plant13ControllerBanana.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              focusNode: _focusNodePlant13_115,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNodePlant13_115);
              },
              controller: addSurveyControllerBanana
                  .plant13ControllerBanana.sampleCollectedPlant13Controller,
              labelText: 'collect_sample'.tr,
              hintText: 'collect_sample'.tr,
              prefixIcon: FontAwesomeIcons.penToSquare,
            ),
            SizedBox(height: 30.0),
          ],
        ),
      ),
    );
  }
}

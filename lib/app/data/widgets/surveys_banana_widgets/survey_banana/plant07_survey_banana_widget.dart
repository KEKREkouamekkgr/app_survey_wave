import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/widget_banana.dart';
import 'package:wave_center/app/modules/surveys_banana_modules/addSurveysBanana/controllers/add_surveys_banana_controller.dart';

import '../../../databases/Helpers/ImagePath/AddImagePickers/image_picker_plant07.dart';

class Plant07SurveyBananaWidget extends StatefulWidget {
  const Plant07SurveyBananaWidget({super.key});

  @override
  State<Plant07SurveyBananaWidget> createState() =>
      _Plant07SurveyBananaWidgetState();
}

class _Plant07SurveyBananaWidgetState extends State<Plant07SurveyBananaWidget> {
  final FocusNode _focusNode76 = FocusNode();
  final FocusNode _focusNode77 = FocusNode();
  final FocusNode _focusNode78 = FocusNode();
  final FocusNode _focusNode79 = FocusNode();
  final FocusNode _focusNode80 = FocusNode();
  final FocusNode _focusNode81 = FocusNode();
  final FocusNode _focusNode82 = FocusNode();
  final FocusNode _focusNode83 = FocusNode();
  final FocusNode _focusNode84 = FocusNode();
  final FocusNode _focusNode85 = FocusNode();

  @override
  void dispose() {
    _focusNode76.dispose();
    _focusNode77.dispose();
    _focusNode78.dispose();
    _focusNode79.dispose();
    _focusNode80.dispose();
    _focusNode81.dispose();
    _focusNode82.dispose();
    _focusNode83.dispose();
    _focusNode84.dispose();
    _focusNode85.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AddSurveyControllerBanana addSurveyControllerBanana =
        Get.find<AddSurveyControllerBanana>();
    ImagePickerPlant7Controller imagePickerPlant7Controller =
        Get.find<ImagePickerPlant7Controller>();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant7_page8'.tr,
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
              focusNode: _focusNode76,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode77);
              },
              controller: addSurveyControllerBanana
                  .plant7ControllerBanana.totalSuckerNumberPlant7Controller,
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
              focusNode: _focusNode77,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode78);
              },
              controller: addSurveyControllerBanana
                  .plant7ControllerBanana.surveyedSuckerPlant7Controller,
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
                  .plant7ControllerBanana.selectedOptionDiseaseStatePlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionDiseaseStatePlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectOptionDiseaseState,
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
                  .plant7ControllerBanana.no_symptomsPlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.toggleNoSymptomsPlant7Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: addSurveyControllerBanana
                  .plant7ControllerBanana.bunchingPlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.toggleBunchingSymptomsPlant7Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: addSurveyControllerBanana
                  .plant7ControllerBanana.dotDashSymptomsOnLeavesPlant7,
              onChanged: addSurveyControllerBanana.plant7ControllerBanana
                  .toggledotDashSymptomsOnLeavesSymptomsPlant7Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: addSurveyControllerBanana.plant7ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked,
              onChanged: addSurveyControllerBanana.plant7ControllerBanana
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant7Checkbox,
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
                  .plant7ControllerBanana.selectedOptionSeverityScorePlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionSeverityScorePlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionSeverityScorePlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionSeverityScorePlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionSeverityScorePlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionSeverityScorePlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectOptionSeverityScore,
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
                  .plant7ControllerBanana.selectedOptionVarietyPlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionVarietyPlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionVarietyPlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: addSurveyControllerBanana.plant7ControllerBanana
                        .selectedOptionVarietyPlant7.value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    focusNode: _focusNode78,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusNode79);
                    },
                    controller: addSurveyControllerBanana.plant7ControllerBanana
                        .localVarietyOtherPlant7Controller,
                    labelText: 'other'.tr,
                    hintText: 'other'.tr,
                    prefixIcon: FontAwesomeIcons.penToSquare,
                    validator: (value) {
                      if (addSurveyControllerBanana.plant7ControllerBanana
                              .selectedOptionVarietyPlant7.value ==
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
                imagePickerPlant7Controller.selectedImagePlant7Path.value == ''
                    ? Text(
                        'Select_image_from_Camera/Gallery'.tr,
                        style: TextStyle(
                          fontSize: 16.0, // Taille de police
                          fontWeight: FontWeight.bold, // Style en gras
                          color: AppColors.blackWaveColor, // Couleur du texte
                          letterSpacing: 1.1, // Espacement des lettres
                        ),
                      )
                    : Image.file(File(imagePickerPlant7Controller
                        .selectedImagePlant7Path.value))),
            SizedBox(height: 10.0),
            Obx(() =>
                imagePickerPlant7Controller.selectedImagePlant7Path.value != ''
                    ? Text(
                        'Image Size/Taille de l\'image: ${imagePickerPlant7Controller.selectedImagePlant7Size.value}',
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
                    imagePickerPlant7Controller.getImage(ImageSource.camera);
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
                    imagePickerPlant7Controller.getImage(ImageSource.gallery);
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
              focusNode: _focusNode79,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode80);
              },
              controller: addSurveyControllerBanana.plant7ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant7,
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
              focusNode: _focusNode80,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode81);
              },
              controller: addSurveyControllerBanana.plant7ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant7,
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
              focusNode: _focusNode81,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode82);
              },
              controller: addSurveyControllerBanana
                  .plant7ControllerBanana.numberOfWinglessColoniesNeckPlant7,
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
              focusNode: _focusNode82,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode83);
              },
              controller: addSurveyControllerBanana
                  .plant7ControllerBanana.numberOfWingedColoniesNeckPlant7,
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
              focusNode: _focusNode83,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode84);
              },
              controller: addSurveyControllerBanana.plant7ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant7,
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
              focusNode: _focusNode84,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode85);
              },
              controller: addSurveyControllerBanana.plant7ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant7,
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
                  .plant7ControllerBanana.selectedOptionCMVPlant7,
              onChanged:
                  addSurveyControllerBanana.plant7ControllerBanana.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionCMVPlant7,
              onChanged:
                  addSurveyControllerBanana.plant7ControllerBanana.selectedCMV,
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
                  .plant7ControllerBanana.selectedOptionBSVPlant7,
              onChanged:
                  addSurveyControllerBanana.plant7ControllerBanana.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionBSVPlant7,
              onChanged:
                  addSurveyControllerBanana.plant7ControllerBanana.selectBSV,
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
                  .plant7ControllerBanana.selectedOptionBXWPlant7,
              onChanged:
                  addSurveyControllerBanana.plant7ControllerBanana.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionBXWPlant7,
              onChanged:
                  addSurveyControllerBanana.plant7ControllerBanana.selectBXW,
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
                  .plant7ControllerBanana.selectedOptionSigatokaPlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionSigatokaPlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectSigatoka,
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
                  .plant7ControllerBanana.selectedOptionFusariumWiltPlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant7ControllerBanana.selectedOptionFusariumWiltPlant7,
              onChanged: addSurveyControllerBanana
                  .plant7ControllerBanana.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              focusNode: _focusNode85,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode85);
              },
              controller: addSurveyControllerBanana
                  .plant7ControllerBanana.sampleCollectedPlant7Controller,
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

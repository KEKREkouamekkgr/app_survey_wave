import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/widget_banana.dart';
import 'package:wave_center/app/modules/surveys_banana_modules/addSurveysBanana/controllers/add_surveys_banana_controller.dart';
import '../../../databases/Helpers/ImagePath/AddImagePickers/image_picker_plant03.dart';

class Plant03SurveyBananaWidget extends StatefulWidget {
  const Plant03SurveyBananaWidget({super.key});

  @override
  State<Plant03SurveyBananaWidget> createState() =>
      _Plant03SurveyBananaWidgetState();
}

class _Plant03SurveyBananaWidgetState extends State<Plant03SurveyBananaWidget> {
  final FocusNode _focusNode36 = FocusNode();
  final FocusNode _focusNode37 = FocusNode();
  final FocusNode _focusNode38 = FocusNode();
  final FocusNode _focusNode39 = FocusNode();
  final FocusNode _focusNode40 = FocusNode();
  final FocusNode _focusNode41 = FocusNode();
  final FocusNode _focusNode42 = FocusNode();
  final FocusNode _focusNode43 = FocusNode();
  final FocusNode _focusNode44 = FocusNode();
  final FocusNode _focusNode45 = FocusNode();
  @override
  void dispose() {
    _focusNode36.dispose();
    _focusNode37.dispose();
    _focusNode38.dispose();
    _focusNode39.dispose();
    _focusNode40.dispose();
    _focusNode41.dispose();
    _focusNode42.dispose();
    _focusNode43.dispose();
    _focusNode44.dispose();
    _focusNode45.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AddSurveyControllerBanana addSurveyControllerBanana =
        Get.find<AddSurveyControllerBanana>();
    ImagePickerPlant3Controller imagePickerPlant3Controller =
        Get.find<ImagePickerPlant3Controller>();

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant3_page4'.tr,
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
              focusNode: _focusNode36,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode37);
              },
              controller: addSurveyControllerBanana
                  .plant3ControllerBanana.totalSuckerNumberPlant3Controller,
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
              focusNode: _focusNode37,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode38);
              },
              controller: addSurveyControllerBanana
                  .plant3ControllerBanana.surveyedSuckerPlant3Controller,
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
                  .plant3ControllerBanana.selectedOptionDiseaseStatePlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionDiseaseStatePlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectOptionDiseaseState,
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
                  .plant3ControllerBanana.no_symptomsPlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.toggleNoSymptomsPlant3Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: addSurveyControllerBanana
                  .plant3ControllerBanana.bunchingPlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.toggleBunchingSymptomsPlant3Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: addSurveyControllerBanana
                  .plant3ControllerBanana.dotDashSymptomsOnLeavesPlant3,
              onChanged: addSurveyControllerBanana.plant3ControllerBanana
                  .toggledotDashSymptomsOnLeavesSymptomsPlant3Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: addSurveyControllerBanana.plant3ControllerBanana
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant3Checked,
              onChanged: addSurveyControllerBanana.plant3ControllerBanana
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant3Checkbox,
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
                  .plant3ControllerBanana.selectedOptionSeverityScorePlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionSeverityScorePlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionSeverityScorePlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionSeverityScorePlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionSeverityScorePlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionSeverityScorePlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectOptionSeverityScore,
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
                  .plant3ControllerBanana.selectedOptionVarietyPlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionVarietyPlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionVarietyPlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: addSurveyControllerBanana.plant3ControllerBanana
                        .selectedOptionVarietyPlant3.value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    focusNode: _focusNode38,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusNode39);
                    },
                    controller: addSurveyControllerBanana.plant3ControllerBanana
                        .localVarietyOtherPlant3Controller,
                    labelText: 'other'.tr,
                    hintText: 'other'.tr,
                    prefixIcon: FontAwesomeIcons.penToSquare,
                    validator: (value) {
                      if (addSurveyControllerBanana.plant3ControllerBanana
                              .selectedOptionVarietyPlant3.value ==
                          "local variety") {
                        if (value == null || value.isEmpty) {
                          return 'field_invalid'.tr;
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
                imagePickerPlant3Controller.selectedImagePlant3Path.value == ''
                    ? Text(
                        'Select_image_from_Camera/Gallery'.tr,
                        style: TextStyle(
                          fontSize: 16.0, // Taille de police
                          fontWeight: FontWeight.bold, // Style en gras
                          color: AppColors.blackWaveColor, // Couleur du texte
                          letterSpacing: 1.1, // Espacement des lettres
                        ),
                      )
                    : Image.file(File(imagePickerPlant3Controller
                        .selectedImagePlant3Path.value))),
            SizedBox(height: 10.0),
            Obx(() =>
                imagePickerPlant3Controller.selectedImagePlant3Path.value != ''
                    ? Text(
                        'Image Size/Taille de l\'image: ${imagePickerPlant3Controller.selectedImagePlant3Size.value}',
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
                    imagePickerPlant3Controller.getImage(ImageSource.camera);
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
                    imagePickerPlant3Controller.getImage(ImageSource.gallery);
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
              focusNode: _focusNode39,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode40);
              },
              controller: addSurveyControllerBanana.plant3ControllerBanana
                  .numberOfWinglessColoniesLeafSheathPlant3,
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
              focusNode: _focusNode40,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode41);
              },
              controller: addSurveyControllerBanana.plant3ControllerBanana
                  .numberOfWingedColoniesLeafSheathPlant3,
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
              focusNode: _focusNode41,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode42);
              },
              controller: addSurveyControllerBanana
                  .plant3ControllerBanana.numberOfWinglessColoniesNeckPlant3,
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
              focusNode: _focusNode42,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode43);
              },
              controller: addSurveyControllerBanana
                  .plant3ControllerBanana.numberOfWingedColoniesNeckPlant3,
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
              focusNode: _focusNode43,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode44);
              },
              controller: addSurveyControllerBanana.plant3ControllerBanana
                  .numberOfWinglessColoniesBaseOfPseudostemPlant3,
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
              focusNode: _focusNode44,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusNode45);
              },
              controller: addSurveyControllerBanana.plant3ControllerBanana
                  .numberOfWingedColoniesBaseOfPseudostemPlant3,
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
                  .plant3ControllerBanana.selectedOptionCMVPlant3,
              onChanged:
                  addSurveyControllerBanana.plant3ControllerBanana.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionCMVPlant3,
              onChanged:
                  addSurveyControllerBanana.plant3ControllerBanana.selectedCMV,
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
                  .plant3ControllerBanana.selectedOptionBSVPlant3,
              onChanged:
                  addSurveyControllerBanana.plant3ControllerBanana.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionBSVPlant3,
              onChanged:
                  addSurveyControllerBanana.plant3ControllerBanana.selectBSV,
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
                  .plant3ControllerBanana.selectedOptionBXWPlant3,
              onChanged:
                  addSurveyControllerBanana.plant3ControllerBanana.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionBXWPlant3,
              onChanged:
                  addSurveyControllerBanana.plant3ControllerBanana.selectBXW,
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
                  .plant3ControllerBanana.selectedOptionSigatokaPlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionSigatokaPlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectSigatoka,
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
                  .plant3ControllerBanana.selectedOptionFusariumWiltPlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: addSurveyControllerBanana
                  .plant3ControllerBanana.selectedOptionFusariumWiltPlant3,
              onChanged: addSurveyControllerBanana
                  .plant3ControllerBanana.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              focusNode: _focusNode45,
              onFieldSubmitted: (_) {
                _focusNode45.unfocus();
              },
              controller: addSurveyControllerBanana
                  .plant3ControllerBanana.sampleCollectedPlant3Controller,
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

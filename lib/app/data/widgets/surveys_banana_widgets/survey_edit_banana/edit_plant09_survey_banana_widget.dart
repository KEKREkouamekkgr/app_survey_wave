import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/widget_banana.dart';
import '../../../../modules/surveys_banana_modules/editSurveysBanana/controllers/edit_gestion_surveys_banana_controller.dart';
import '../../../databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant09.dart';

class EditPlant09SurveyBananaWidget extends StatefulWidget {
  const EditPlant09SurveyBananaWidget({super.key});

  @override
  State<EditPlant09SurveyBananaWidget> createState() =>
      _EditPlant09SurveyBananaWidgetState();
}

class _EditPlant09SurveyBananaWidgetState
    extends State<EditPlant09SurveyBananaWidget> {
  final FocusNode _focusPlant9Node96 = FocusNode();
  final FocusNode _focusPlant9Node97 = FocusNode();
  final FocusNode _focusPlant9Node98 = FocusNode();
  final FocusNode _focusPlant9Node99 = FocusNode();
  final FocusNode _focusPlant9Node100 = FocusNode();
  final FocusNode _focusPlant9Node101 = FocusNode();
  final FocusNode _focusPlant9Node102 = FocusNode();
  final FocusNode _focusPlant9Node103 = FocusNode();
  final FocusNode _focusPlant9Node104 = FocusNode();
  final FocusNode _focusPlant9Node105 = FocusNode();

  @override
  void dispose() {
    _focusPlant9Node96.dispose();
    _focusPlant9Node97.dispose();
    _focusPlant9Node98.dispose();
    _focusPlant9Node99.dispose();
    _focusPlant9Node100.dispose();
    _focusPlant9Node101.dispose();
    _focusPlant9Node102.dispose();
    _focusPlant9Node103.dispose();
    _focusPlant9Node104.dispose();
    _focusPlant9Node105.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    EditGestionSurveysBananaController editGestionSurveysBananaController =
        Get.put(EditGestionSurveysBananaController());

    final EditImagePickerPlant9Controller editImagePickerPlant9Controller =
        Get.put(
      EditImagePickerPlant9Controller(),
    );

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant9_page10'.tr,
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
              focusNode: _focusPlant9Node96,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant9Node97);
              },
              controller: editGestionSurveysBananaController
                  .editPlant9BananaController.totalSuckerNumberPlant9Controller,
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
              focusNode: _focusPlant9Node97,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant9Node98);
              },
              controller: editGestionSurveysBananaController
                  .editPlant9BananaController.surveyedSuckerPlant9Controller,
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
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionDiseaseStatePlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionDiseaseStatePlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectOptionDiseaseState,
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
              value: editGestionSurveysBananaController
                  .editPlant9BananaController.no_symptomsPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.toggleNoSymptomsPlant9Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: editGestionSurveysBananaController
                  .editPlant9BananaController.bunchingPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController
                  .toggleBunchingSymptomsPlant9Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: editGestionSurveysBananaController
                  .editPlant9BananaController.dotDashSymptomsOnLeavesPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController
                  .toggledotDashSymptomsOnLeavesSymptomsPlant9Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: editGestionSurveysBananaController
                  .editPlant9BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant9Checked,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant9Checkbox,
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
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionSeverityScorePlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionSeverityScorePlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionSeverityScorePlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionSeverityScorePlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionSeverityScorePlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionSeverityScorePlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectOptionSeverityScore,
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
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionVarietyPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionVarietyPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionVarietyPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: editGestionSurveysBananaController
                        .editPlant9BananaController
                        .selectedOptionVarietyPlant9
                        .value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    focusNode: _focusPlant9Node98,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusPlant9Node99);
                    },
                    controller: editGestionSurveysBananaController
                        .editPlant9BananaController
                        .localVarietyOtherPlant9Controller,
                    labelText: 'other'.tr,
                    hintText: 'other'.tr,
                    prefixIcon: FontAwesomeIcons.penToSquare,
                    validator: (value) {
                      if (editGestionSurveysBananaController
                              .editPlant9BananaController
                              .selectedOptionVarietyPlant9
                              .value ==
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
            Obx(() => editImagePickerPlant9Controller
                        .editSelectedImagePlant9Path.value ==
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
                : Image.file(File(editImagePickerPlant9Controller
                    .editSelectedImagePlant9Path.value))),
            SizedBox(height: 10.0),
            Obx(() => editImagePickerPlant9Controller
                        .editSelectedImagePlant9Path.value !=
                    ''
                ? Text(
                    'Image Size/Taille de l\'image: ${editImagePickerPlant9Controller.editSelectedImagePlant9Size.value}',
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
                    editImagePickerPlant9Controller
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
                    editImagePickerPlant9Controller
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
              focusNode: _focusPlant9Node99,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant9Node100);
              },
              controller: editGestionSurveysBananaController
                  .editPlant9BananaController
                  .numberOfWinglessColoniesLeafSheathPlant9,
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
              focusNode: _focusPlant9Node100,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant9Node101);
              },
              controller: editGestionSurveysBananaController
                  .editPlant9BananaController
                  .numberOfWingedColoniesLeafSheathPlant9,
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
              focusNode: _focusPlant9Node101,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant9Node102);
              },
              controller: editGestionSurveysBananaController
                  .editPlant9BananaController
                  .numberOfWinglessColoniesNeckPlant9,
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
              focusNode: _focusPlant9Node102,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant9Node103);
              },
              controller: editGestionSurveysBananaController
                  .editPlant9BananaController.numberOfWingedColoniesNeckPlant9,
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
              focusNode: _focusPlant9Node103,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant9Node104);
              },
              controller: editGestionSurveysBananaController
                  .editPlant9BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant9,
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
              focusNode: _focusPlant9Node104,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant9Node105);
              },
              controller: editGestionSurveysBananaController
                  .editPlant9BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant9,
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
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionCMVPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionCMVPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedCMV,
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
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionBSVPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionBSVPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectBSV,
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
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionBXWPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionBXWPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectBXW,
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
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionSigatokaPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionSigatokaPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectSigatoka,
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
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionFusariumWiltPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant9BananaController.selectedOptionFusariumWiltPlant9,
              onChanged: editGestionSurveysBananaController
                  .editPlant9BananaController.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              focusNode: _focusPlant9Node105,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant9Node105);
              },
              controller: editGestionSurveysBananaController
                  .editPlant9BananaController.sampleCollectedPlant9Controller,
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

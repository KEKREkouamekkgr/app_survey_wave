import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/widget_banana.dart';
import '../../../../modules/surveys_banana_modules/editSurveysBanana/controllers/edit_gestion_surveys_banana_controller.dart';
import '../../../databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant02.dart';

class EditPlant02SurveyBananaWidget extends StatefulWidget {
  const EditPlant02SurveyBananaWidget({super.key});

  @override
  State<EditPlant02SurveyBananaWidget> createState() =>
      _EditPlant02SurveyBananaWidgetState();
}

class _EditPlant02SurveyBananaWidgetState
    extends State<EditPlant02SurveyBananaWidget> {
  final FocusNode _focusPlant2Node26 = FocusNode();
  final FocusNode _focusPlant2Node27 = FocusNode();
  final FocusNode _focusPlant2Node28 = FocusNode();
  final FocusNode _focusPlant2Node29 = FocusNode();
  final FocusNode _focusPlant2Node30 = FocusNode();
  final FocusNode _focusPlant2Node31 = FocusNode();
  final FocusNode _focusPlant2Node32 = FocusNode();
  final FocusNode _focusPlant2Node33 = FocusNode();
  final FocusNode _focusPlant2Node34 = FocusNode();
  final FocusNode _focusPlant2Node35 = FocusNode();

  @override
  void dispose() {
    _focusPlant2Node26.dispose();
    _focusPlant2Node27.dispose();
    _focusPlant2Node28.dispose();
    _focusPlant2Node29.dispose();
    _focusPlant2Node30.dispose();
    _focusPlant2Node31.dispose();
    _focusPlant2Node32.dispose();
    _focusPlant2Node33.dispose();
    _focusPlant2Node34.dispose();
    _focusPlant2Node35.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    EditGestionSurveysBananaController editGestionSurveysBananaController =
        Get.put(EditGestionSurveysBananaController());

    final EditImagePickerPlant2Controller editImagePickerPlant2Controller =
        Get.put(
      EditImagePickerPlant2Controller(),
    );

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
              height: 20.0,
            ),
            WidgetBanana.customTextFormField(
              focusNode: _focusPlant2Node26,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant2Node27);
              },
              controller: editGestionSurveysBananaController
                  .editPlant2BananaController.totalSuckerNumberPlant2Controller,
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
              focusNode: _focusPlant2Node27,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant2Node28);
              },
              controller: editGestionSurveysBananaController
                  .editPlant2BananaController.surveyedSuckerPlant2Controller,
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
                  .editPlant2BananaController.selectedOptionDiseaseStatePlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionDiseaseStatePlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectOptionDiseaseState,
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
                  .editPlant2BananaController.no_symptomsPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.toggleNoSymptomsPlant2Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: editGestionSurveysBananaController
                  .editPlant2BananaController.bunchingPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController
                  .toggleBunchingSymptomsPlant2Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: editGestionSurveysBananaController
                  .editPlant2BananaController.dotDashSymptomsOnLeavesPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController
                  .toggledotDashSymptomsOnLeavesSymptomsPlant2Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: editGestionSurveysBananaController
                  .editPlant2BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant2Checked,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant2Checkbox,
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
                  .editPlant2BananaController.selectedOptionSeverityScorePlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionSeverityScorePlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionSeverityScorePlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionSeverityScorePlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionSeverityScorePlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionSeverityScorePlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectOptionSeverityScore,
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
                  .editPlant2BananaController.selectedOptionVarietyPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionVarietyPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionVarietyPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: editGestionSurveysBananaController
                        .editPlant2BananaController
                        .selectedOptionVarietyPlant2
                        .value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    focusNode: _focusPlant2Node28,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusPlant2Node29);
                    },
                    controller: editGestionSurveysBananaController
                        .editPlant2BananaController
                        .localVarietyOtherPlant2Controller,
                    labelText: 'other'.tr,
                    hintText: 'other'.tr,
                    prefixIcon: FontAwesomeIcons.penToSquare,
                    validator: (value) {
                      if (editGestionSurveysBananaController
                              .editPlant2BananaController
                              .selectedOptionVarietyPlant2
                              .value ==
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
            Obx(() => editImagePickerPlant2Controller
                        .editSelectedImagePlant2Path.value ==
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
                : Image.file(File(editImagePickerPlant2Controller
                    .editSelectedImagePlant2Path.value))),
            SizedBox(height: 10.0),
            Obx(() => editImagePickerPlant2Controller
                        .editSelectedImagePlant2Path.value !=
                    ''
                ? Text(
                    'Image Size/Taille de l\'image: ${editImagePickerPlant2Controller.editSelectedImagePlant2Size.value}',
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
              focusNode: _focusPlant2Node29,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant2Node30);
              },
              controller: editGestionSurveysBananaController
                  .editPlant2BananaController
                  .numberOfWinglessColoniesLeafSheathPlant2,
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
              focusNode: _focusPlant2Node30,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant2Node31);
              },
              controller: editGestionSurveysBananaController
                  .editPlant2BananaController
                  .numberOfWingedColoniesLeafSheathPlant2,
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
              focusNode: _focusPlant2Node31,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant2Node32);
              },
              controller: editGestionSurveysBananaController
                  .editPlant2BananaController
                  .numberOfWinglessColoniesNeckPlant2,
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
              focusNode: _focusPlant2Node32,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant2Node33);
              },
              controller: editGestionSurveysBananaController
                  .editPlant2BananaController.numberOfWingedColoniesNeckPlant2,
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
              focusNode: _focusPlant2Node33,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant2Node34);
              },
              controller: editGestionSurveysBananaController
                  .editPlant2BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant2,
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
              focusNode: _focusPlant2Node34,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant2Node35);
              },
              controller: editGestionSurveysBananaController
                  .editPlant2BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant2,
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
                  .editPlant2BananaController.selectedOptionCMVPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionCMVPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedCMV,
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
                  .editPlant2BananaController.selectedOptionBSVPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionBSVPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectBSV,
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
                  .editPlant2BananaController.selectedOptionBXWPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionBXWPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectBXW,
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
                  .editPlant2BananaController.selectedOptionSigatokaPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionSigatokaPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectSigatoka,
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
                  .editPlant2BananaController.selectedOptionFusariumWiltPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant2BananaController.selectedOptionFusariumWiltPlant2,
              onChanged: editGestionSurveysBananaController
                  .editPlant2BananaController.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              focusNode: _focusPlant2Node35,
              onFieldSubmitted: (_) {
                _focusPlant2Node35.unfocus();
              },
              controller: editGestionSurveysBananaController
                  .editPlant2BananaController.sampleCollectedPlant2Controller,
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

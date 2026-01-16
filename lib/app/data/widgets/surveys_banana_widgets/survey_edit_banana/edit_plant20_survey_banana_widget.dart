import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/widget_banana.dart';
import '../../../../modules/surveys_banana_modules/editSurveysBanana/controllers/edit_gestion_surveys_banana_controller.dart';
import '../../../databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant20.dart';

class EditPlant20SurveyBananaWidget extends StatefulWidget {
  const EditPlant20SurveyBananaWidget({super.key});

  @override
  State<EditPlant20SurveyBananaWidget> createState() =>
      _EditPlant20SurveyBananaWidgetState();
}

class _EditPlant20SurveyBananaWidgetState
    extends State<EditPlant20SurveyBananaWidget> {
  final FocusNode _focusPlant20Node106 = FocusNode();
  final FocusNode _focusPlant20Node107 = FocusNode();
  final FocusNode _focusPlant20Node108 = FocusNode();
  final FocusNode _focusPlant20Node109 = FocusNode();
  final FocusNode _focusPlant20Node110 = FocusNode();
  final FocusNode _focusPlant20Node111 = FocusNode();
  final FocusNode _focusPlant20Node112 = FocusNode();
  final FocusNode _focusPlant20Node113 = FocusNode();
  final FocusNode _focusPlant20Node114 = FocusNode();
  final FocusNode _focusPlant20Node115 = FocusNode();

  @override
  void dispose() {
    _focusPlant20Node106.dispose();
    _focusPlant20Node107.dispose();
    _focusPlant20Node108.dispose();
    _focusPlant20Node109.dispose();
    _focusPlant20Node110.dispose();
    _focusPlant20Node111.dispose();
    _focusPlant20Node112.dispose();
    _focusPlant20Node113.dispose();
    _focusPlant20Node114.dispose();
    _focusPlant20Node115.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    EditGestionSurveysBananaController editGestionSurveysBananaController =
        Get.put(EditGestionSurveysBananaController());

    final EditImagePickerPlant20Controller editImagePickerPlant20Controller =
        Get.put(
      EditImagePickerPlant20Controller(),
    );

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant20_page21'.tr,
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
              focusNode: _focusPlant20Node106,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant20Node107);
              },
              controller: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .totalSuckerNumberPlant20Controller,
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
              focusNode: _focusPlant20Node107,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant20Node108);
              },
              controller: editGestionSurveysBananaController
                  .editPlant20BananaController.surveyedSuckerPlant20Controller,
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
                  .editPlant20BananaController
                  .selectedOptionDiseaseStatePlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .selectedOptionDiseaseStatePlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectOptionDiseaseState,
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
                  .editPlant20BananaController.no_symptomsPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.toggleNoSymptomsPlant20Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: editGestionSurveysBananaController
                  .editPlant20BananaController.bunchingPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .toggleBunchingSymptomsPlant20Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: editGestionSurveysBananaController
                  .editPlant20BananaController.dotDashSymptomsOnLeavesPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .toggledotDashSymptomsOnLeavesSymptomsPlant20Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant20Checked,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant20Checkbox,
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
                  .editPlant20BananaController
                  .selectedOptionSeverityScorePlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .selectedOptionSeverityScorePlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .selectedOptionSeverityScorePlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .selectedOptionSeverityScorePlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .selectedOptionSeverityScorePlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .selectedOptionSeverityScorePlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectOptionSeverityScore,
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
                  .editPlant20BananaController.selectedOptionVarietyPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController.selectedOptionVarietyPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController.selectedOptionVarietyPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: editGestionSurveysBananaController
                        .editPlant20BananaController
                        .selectedOptionVarietyPlant20
                        .value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    focusNode: _focusPlant20Node108,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusPlant20Node109);
                    },
                    controller: editGestionSurveysBananaController
                        .editPlant20BananaController
                        .localVarietyOtherPlant20Controller,
                    labelText: 'other'.tr,
                    hintText: 'other'.tr,
                    prefixIcon: FontAwesomeIcons.penToSquare,
                    validator: (value) {
                      if (editGestionSurveysBananaController
                              .editPlant20BananaController
                              .selectedOptionVarietyPlant20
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
            Obx(() => editImagePickerPlant20Controller
                        .editSelectedImagePlant20Path.value ==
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
                : Image.file(File(editImagePickerPlant20Controller
                    .editSelectedImagePlant20Path.value))),
            SizedBox(height: 10.0),
            Obx(() => editImagePickerPlant20Controller
                        .editSelectedImagePlant20Path.value !=
                    ''
                ? Text(
                    'Image Size/Taille de l\'image: ${editImagePickerPlant20Controller.editSelectedImagePlant20Size.value}',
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
                    editImagePickerPlant20Controller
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
                    editImagePickerPlant20Controller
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
              focusNode: _focusPlant20Node109,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant20Node110);
              },
              controller: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .numberOfWinglessColoniesLeafSheathPlant20,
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
              focusNode: _focusPlant20Node110,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant20Node111);
              },
              controller: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .numberOfWingedColoniesLeafSheathPlant20,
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
              focusNode: _focusPlant20Node111,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant20Node112);
              },
              controller: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .numberOfWinglessColoniesNeckPlant20,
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
              focusNode: _focusPlant20Node112,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant20Node113);
              },
              controller: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .numberOfWingedColoniesNeckPlant20,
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
              focusNode: _focusPlant20Node113,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant20Node114);
              },
              controller: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant20,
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
              focusNode: _focusPlant20Node114,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant20Node115);
              },
              controller: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant20,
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
                  .editPlant20BananaController.selectedOptionCMVPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController.selectedOptionCMVPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectedCMV,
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
                  .editPlant20BananaController.selectedOptionBSVPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController.selectedOptionBSVPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectBSV,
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
                  .editPlant20BananaController.selectedOptionBXWPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController.selectedOptionBXWPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectBXW,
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
                  .editPlant20BananaController.selectedOptionSigatokaPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController.selectedOptionSigatokaPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectSigatoka,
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
                  .editPlant20BananaController
                  .selectedOptionFusariumWiltPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant20BananaController
                  .selectedOptionFusariumWiltPlant20,
              onChanged: editGestionSurveysBananaController
                  .editPlant20BananaController.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              focusNode: _focusPlant20Node115,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant20Node115);
              },
              controller: editGestionSurveysBananaController
                  .editPlant20BananaController.sampleCollectedPlant20Controller,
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

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/widget_banana.dart';
import '../../../../modules/surveys_banana_modules/editSurveysBanana/controllers/edit_gestion_surveys_banana_controller.dart';
import '../../../databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant22.dart';

class EditPlant22SurveyBananaWidget extends StatefulWidget {
  const EditPlant22SurveyBananaWidget({super.key});

  @override
  State<EditPlant22SurveyBananaWidget> createState() =>
      _EditPlant22SurveyBananaWidgetState();
}

class _EditPlant22SurveyBananaWidgetState
    extends State<EditPlant22SurveyBananaWidget> {
  final FocusNode _focusPlant22Node106 = FocusNode();
  final FocusNode _focusPlant22Node107 = FocusNode();
  final FocusNode _focusPlant22Node108 = FocusNode();
  final FocusNode _focusPlant22Node109 = FocusNode();
  final FocusNode _focusPlant22Node110 = FocusNode();
  final FocusNode _focusPlant22Node111 = FocusNode();
  final FocusNode _focusPlant22Node112 = FocusNode();
  final FocusNode _focusPlant22Node113 = FocusNode();
  final FocusNode _focusPlant22Node114 = FocusNode();
  final FocusNode _focusPlant22Node115 = FocusNode();

  @override
  void dispose() {
    _focusPlant22Node106.dispose();
    _focusPlant22Node107.dispose();
    _focusPlant22Node108.dispose();
    _focusPlant22Node109.dispose();
    _focusPlant22Node110.dispose();
    _focusPlant22Node111.dispose();
    _focusPlant22Node112.dispose();
    _focusPlant22Node113.dispose();
    _focusPlant22Node114.dispose();
    _focusPlant22Node115.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    EditGestionSurveysBananaController editGestionSurveysBananaController =
        Get.put(EditGestionSurveysBananaController());

    final EditImagePickerPlant22Controller editImagePickerPlant22Controller =
        Get.put(
      EditImagePickerPlant22Controller(),
    );

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              'plant22_page23'.tr,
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
              focusNode: _focusPlant22Node106,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant22Node107);
              },
              controller: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .totalSuckerNumberPlant22Controller,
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
              focusNode: _focusPlant22Node107,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant22Node108);
              },
              controller: editGestionSurveysBananaController
                  .editPlant22BananaController.surveyedSuckerPlant22Controller,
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
                  .editPlant22BananaController
                  .selectedOptionDiseaseStatePlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .selectedOptionDiseaseStatePlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectOptionDiseaseState,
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
                  .editPlant22BananaController.no_symptomsPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.toggleNoSymptomsPlant22Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: editGestionSurveysBananaController
                  .editPlant22BananaController.bunchingPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .toggleBunchingSymptomsPlant22Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: editGestionSurveysBananaController
                  .editPlant22BananaController.dotDashSymptomsOnLeavesPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .toggledotDashSymptomsOnLeavesSymptomsPlant22Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant22Checked,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .toggledotDashSymptomsOnPetiolesOrPseudostemPlant22Checkbox,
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
                  .editPlant22BananaController
                  .selectedOptionSeverityScorePlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .selectedOptionSeverityScorePlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .selectedOptionSeverityScorePlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .selectedOptionSeverityScorePlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .selectedOptionSeverityScorePlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .selectedOptionSeverityScorePlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectOptionSeverityScore,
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
                  .editPlant22BananaController.selectedOptionVarietyPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController.selectedOptionVarietyPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController.selectedOptionVarietyPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: editGestionSurveysBananaController
                        .editPlant22BananaController
                        .selectedOptionVarietyPlant22
                        .value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    focusNode: _focusPlant22Node108,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusPlant22Node109);
                    },
                    controller: editGestionSurveysBananaController
                        .editPlant22BananaController
                        .localVarietyOtherPlant22Controller,
                    labelText: 'other'.tr,
                    hintText: 'other'.tr,
                    prefixIcon: FontAwesomeIcons.penToSquare,
                    validator: (value) {
                      if (editGestionSurveysBananaController
                              .editPlant22BananaController
                              .selectedOptionVarietyPlant22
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
            Obx(() => editImagePickerPlant22Controller
                        .editSelectedImagePlant22Path.value ==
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
                : Image.file(File(editImagePickerPlant22Controller
                    .editSelectedImagePlant22Path.value))),
            SizedBox(height: 10.0),
            Obx(() => editImagePickerPlant22Controller
                        .editSelectedImagePlant22Path.value !=
                    ''
                ? Text(
                    'Image Size/Taille de l\'image: ${editImagePickerPlant22Controller.editSelectedImagePlant22Size.value}',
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
                    editImagePickerPlant22Controller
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
                    editImagePickerPlant22Controller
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
              focusNode: _focusPlant22Node109,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant22Node110);
              },
              controller: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .numberOfWinglessColoniesLeafSheathPlant22,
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
              focusNode: _focusPlant22Node110,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant22Node111);
              },
              controller: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .numberOfWingedColoniesLeafSheathPlant22,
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
              focusNode: _focusPlant22Node111,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant22Node112);
              },
              controller: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .numberOfWinglessColoniesNeckPlant22,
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
              focusNode: _focusPlant22Node112,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant22Node113);
              },
              controller: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .numberOfWingedColoniesNeckPlant22,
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
              focusNode: _focusPlant22Node113,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant22Node114);
              },
              controller: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .numberOfWinglessColoniesBaseOfPseudostemPlant22,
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
              focusNode: _focusPlant22Node114,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant22Node115);
              },
              controller: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .numberOfWingedColoniesBaseOfPseudostemPlant22,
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
                  .editPlant22BananaController.selectedOptionCMVPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController.selectedOptionCMVPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectedCMV,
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
                  .editPlant22BananaController.selectedOptionBSVPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController.selectedOptionBSVPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectBSV,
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
                  .editPlant22BananaController.selectedOptionBXWPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController.selectedOptionBXWPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectBXW,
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
                  .editPlant22BananaController.selectedOptionSigatokaPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController.selectedOptionSigatokaPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectSigatoka,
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
                  .editPlant22BananaController
                  .selectedOptionFusariumWiltPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant22BananaController
                  .selectedOptionFusariumWiltPlant22,
              onChanged: editGestionSurveysBananaController
                  .editPlant22BananaController.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              focusNode: _focusPlant22Node115,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant22Node115);
              },
              controller: editGestionSurveysBananaController
                  .editPlant22BananaController.sampleCollectedPlant22Controller,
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

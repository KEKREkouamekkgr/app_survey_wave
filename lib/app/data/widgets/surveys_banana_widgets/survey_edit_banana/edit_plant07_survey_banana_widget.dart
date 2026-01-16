import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/widget_banana.dart';
import '../../../../modules/surveys_banana_modules/editSurveysBanana/controllers/edit_gestion_surveys_banana_controller.dart';
import '../../../databases/Helpers/ImagePath/EditImagePickers/edit_image_picker_plant07.dart';

class EditPlant07SurveyBananaWidget extends StatefulWidget {
  const EditPlant07SurveyBananaWidget({super.key});

  @override
  State<EditPlant07SurveyBananaWidget> createState() =>
      _EditPlant07SurveyBananaWidgetState();
}

class _EditPlant07SurveyBananaWidgetState
    extends State<EditPlant07SurveyBananaWidget> {
  final FocusNode _focusPlant7Node76 = FocusNode();
  final FocusNode _focusPlant7Node77 = FocusNode();
  final FocusNode _focusPlant7Node78 = FocusNode();
  final FocusNode _focusPlant7Node79 = FocusNode();
  final FocusNode _focusPlant7Node80 = FocusNode();
  final FocusNode _focusPlant7Node81 = FocusNode();
  final FocusNode _focusPlant7Node82 = FocusNode();
  final FocusNode _focusPlant7Node83 = FocusNode();
  final FocusNode _focusPlant7Node84 = FocusNode();
  final FocusNode _focusPlant7Node85 = FocusNode();

  @override
  void dispose() {
    _focusPlant7Node76.dispose();
    _focusPlant7Node77.dispose();
    _focusPlant7Node78.dispose();
    _focusPlant7Node79.dispose();
    _focusPlant7Node80.dispose();
    _focusPlant7Node81.dispose();
    _focusPlant7Node82.dispose();
    _focusPlant7Node83.dispose();
    _focusPlant7Node84.dispose();
    _focusPlant7Node85.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    EditGestionSurveysBananaController editGestionSurveysBananaController =
        Get.put(EditGestionSurveysBananaController());

    final EditImagePickerPlant7Controller editImagePickerPlant7Controller =
        Get.put(
      EditImagePickerPlant7Controller(),
    );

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
              focusNode: _focusPlant7Node76,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant7Node77);
              },
              controller: editGestionSurveysBananaController
                  .editPlant7BananaController.totalSuckerNumberPlant7Controller,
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
              focusNode: _focusPlant7Node77,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant7Node78);
              },
              controller: editGestionSurveysBananaController
                  .editPlant7BananaController.surveyedSuckerPlant7Controller,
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
                  .editPlant7BananaController.selectedOptionDiseaseStatePlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectOptionDiseaseState,
            ),
            WidgetBanana.customRadioTile(
              title: "symptomatic".tr,
              value: "Symptomatic = S",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionDiseaseStatePlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectOptionDiseaseState,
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
                  .editPlant7BananaController.no_symptomsPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.toggleNoSymptomsPlant7Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Bunching'.tr,
              value: editGestionSurveysBananaController
                  .editPlant7BananaController.bunchingPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController
                  .toggleBunchingSymptomsPlant7Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_leaves'.tr,
              value: editGestionSurveysBananaController
                  .editPlant7BananaController.dotDashSymptomsOnLeavesPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController
                  .toggledotDashSymptomsOnLeavesSymptomsPlant7Checkbox,
            ),
            WidgetBanana.customCheckboxTile(
              title: 'Dot-dash_symptoms_on_petioles_or_pseudostem'.tr,
              value: editGestionSurveysBananaController
                  .editPlant7BananaController
                  .dotDashSymptomsOnPetiolesOrPseudostemPlant7Checked,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController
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
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionSeverityScorePlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "2=dark_green_streaks_on_leaf_lamina".tr,
              value: "2 = dark green streaks on leaf lamina",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionSeverityScorePlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "3=dark_green_streaks_on_the_petiole".tr,
              value: "3 = dark green streaks on the petiole",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionSeverityScorePlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "4=chlorosis_of_leaf_margin".tr,
              value: "4 = chlorosis of leaf margin",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionSeverityScorePlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "5=reduction_in_leaf_size".tr,
              value: "5 = reduction in leaf size",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionSeverityScorePlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectOptionSeverityScore,
            ),
            WidgetBanana.customRadioTile(
              title: "6=bunchy_top_appearance".tr,
              value: "6 = bunchy top appearance",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionSeverityScorePlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectOptionSeverityScore,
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
                  .editPlant7BananaController.selectedOptionVarietyPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "banana_plantain".tr,
              value: "banana plantain",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionVarietyPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectVariety,
            ),
            WidgetBanana.customRadioTile(
              title: "Local_variety".tr,
              value: "local variety",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionVarietyPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectVariety,
            ),
            const SizedBox(height: 25),
            Obx(
              () => Visibility(
                visible: editGestionSurveysBananaController
                        .editPlant7BananaController
                        .selectedOptionVarietyPlant7
                        .value ==
                    "local variety",
                child: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: WidgetBanana.customTextFormField(
                    focusNode: _focusPlant7Node78,
                    onFieldSubmitted: (_) {
                      FocusScope.of(context).requestFocus(_focusPlant7Node79);
                    },
                    controller: editGestionSurveysBananaController
                        .editPlant7BananaController
                        .localVarietyOtherPlant7Controller,
                    labelText: 'other'.tr,
                    hintText: 'other'.tr,
                    prefixIcon: FontAwesomeIcons.penToSquare,
                    validator: (value) {
                      if (editGestionSurveysBananaController
                              .editPlant7BananaController
                              .selectedOptionVarietyPlant7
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
            Obx(() => editImagePickerPlant7Controller
                        .editSelectedImagePlant7Path.value ==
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
                : Image.file(File(editImagePickerPlant7Controller
                    .editSelectedImagePlant7Path.value))),
            SizedBox(height: 10.0),
            Obx(() => editImagePickerPlant7Controller
                        .editSelectedImagePlant7Path.value !=
                    ''
                ? Text(
                    'Image Size/Taille de l\'image: ${editImagePickerPlant7Controller.editSelectedImagePlant7Size.value}',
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
                    editImagePickerPlant7Controller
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
                    editImagePickerPlant7Controller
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
              focusNode: _focusPlant7Node79,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant7Node80);
              },
              controller: editGestionSurveysBananaController
                  .editPlant7BananaController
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
              focusNode: _focusPlant7Node80,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant7Node81);
              },
              controller: editGestionSurveysBananaController
                  .editPlant7BananaController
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
              focusNode: _focusPlant7Node81,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant7Node82);
              },
              controller: editGestionSurveysBananaController
                  .editPlant7BananaController
                  .numberOfWinglessColoniesNeckPlant7,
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
              focusNode: _focusPlant7Node82,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant7Node83);
              },
              controller: editGestionSurveysBananaController
                  .editPlant7BananaController.numberOfWingedColoniesNeckPlant7,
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
              focusNode: _focusPlant7Node83,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant7Node84);
              },
              controller: editGestionSurveysBananaController
                  .editPlant7BananaController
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
              focusNode: _focusPlant7Node84,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant7Node85);
              },
              controller: editGestionSurveysBananaController
                  .editPlant7BananaController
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
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionCMVPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedCMV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionCMVPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedCMV,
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
                  .editPlant7BananaController.selectedOptionBSVPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectBSV,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionBSVPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectBSV,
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
                  .editPlant7BananaController.selectedOptionBXWPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectBXW,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionBXWPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectBXW,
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
                  .editPlant7BananaController.selectedOptionSigatokaPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectSigatoka,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionSigatokaPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectSigatoka,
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
                  .editPlant7BananaController.selectedOptionFusariumWiltPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectFusariumWilt,
            ),
            WidgetBanana.customRadioTile(
              title: "Absent = 0".tr,
              value: "absent = 0",
              groupValue: editGestionSurveysBananaController
                  .editPlant7BananaController.selectedOptionFusariumWiltPlant7,
              onChanged: editGestionSurveysBananaController
                  .editPlant7BananaController.selectFusariumWilt,
            ),
            SizedBox(height: 20.0),
            WidgetBanana.customTextFormField(
              focusNode: _focusPlant7Node85,
              onFieldSubmitted: (_) {
                FocusScope.of(context).requestFocus(_focusPlant7Node85);
              },
              controller: editGestionSurveysBananaController
                  .editPlant7BananaController.sampleCollectedPlant7Controller,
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

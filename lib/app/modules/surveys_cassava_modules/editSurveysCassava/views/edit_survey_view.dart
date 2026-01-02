import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/models/cassava/survey_cassava_model.dart';
import 'package:wave_center/app/data/partials/surveys_cassava_partials/edit_formulaire_cassava.dart';

import '../controllers/edit_survey_controller.dart';

class EditSurveyView extends GetView<EditSurveyController> {
  const EditSurveyView({super.key});

  @override
  Widget build(BuildContext context) {
    final int? surveyId = Get.arguments?['edit_survey_id'];

    if (surveyId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Erreur")),
        body: const Center(child: Text("Aucun sondage trouvé")),
      );
    }

    final EditSurveyController editSurveyController =
        Get.find<EditSurveyController>();

    return FutureBuilder<SurveyModel?>(
      future: editSurveyController.getSurveyById(surveyId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
                child:
                    CircularProgressIndicator()), // 🔹 Ajout d'un retour explicite
          );
        } else if (snapshot.hasError || snapshot.data == null) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    "Edit Snapshot.data: ${snapshot.data}",
                    style: TextStyle(color: Colors.red),
                  ),
                  Center(child: Text("Erreur de chargement du sondage")),
                  SizedBox(height: 10),
                  ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text('retourner'))
                ],
              ),
            ), // 🔹 Ajout d'un retour explicite
          );
        }

        SurveyModel currentSurvey = snapshot.data!;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'EDIT SURVEY',
            ),
            // centerTitle: true,
            backgroundColor: AppColors.waveGreenColor,
            foregroundColor: AppColors.waveWhiteColor,
            actions: [
              DropdownButton(
                  iconSize: 35,
                  hint: Text(
                    'language'.tr,
                    style: TextStyle(color: AppColors.waveWhiteColor),
                  ),
                  items: [
                    buildDropItem('English', 'en'),
                    buildDropItem('Français', 'fr'),
                  ],
                  onChanged: (value) {
                    Get.updateLocale(Locale(value));
                  })
            ],
          ),
          body: EditSurveyPagination(editCurrentSurvey: currentSurvey),
        );
      },
    );
  }

  DropdownMenuItem buildDropItem(String langue, String value) {
    return DropdownMenuItem(
      value: value,
      child: Text(
        langue,
        style: const TextStyle(fontSize: 20, color: Colors.black),
      ),
    );
  }
}

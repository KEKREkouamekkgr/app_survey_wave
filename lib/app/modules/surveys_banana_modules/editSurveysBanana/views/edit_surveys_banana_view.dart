import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../../../data/constants/app_colors.dart';
import '../../../../data/models/banana/survey_banana_model.dart';
import '../../../../data/partials/surveys_banana_partials/edit_formulaire_banana.dart';
import '../controllers/edit_gestion_surveys_banana_controller.dart';

class EditSurveysBananaView
    extends GetView<EditGestionSurveysBananaController> {
  const EditSurveysBananaView({super.key});
  @override
  Widget build(BuildContext context) {
    final int? surveyId = Get.arguments?['edit_survey_id'];

    if (surveyId == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Erreur")),
        body: const Center(child: Text("Aucun sondage trouvé")),
      );
    }
    final EditGestionSurveysBananaController editSurveyController =
        Get.find<EditGestionSurveysBananaController>();
    return FutureBuilder<SurveyBananaModel?>(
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

        SurveyBananaModel currentSurvey = snapshot.data!;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'Information sur le survey',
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
          body:
              EditViewSurveyBananaPagination(editCurrentSurvey: currentSurvey),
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

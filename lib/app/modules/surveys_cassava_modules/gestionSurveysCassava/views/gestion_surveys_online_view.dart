import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/models/cassava/survey_cassava_model.dart';
import 'package:wave_center/app/services/survey_cassava_service.dart';
import '../../addSurveysCassava/controllers/survey_controller.dart';
import '../controllers/gestion_surveys_controller.dart';

class GestionSurveysOnlineView extends GetView<GestionSurveysController> {
  GestionSurveysOnlineView({super.key});
  final SurveyController surveyController = Get.put(SurveyController());
  // final SurveyController surveyController = Get.find<SurveyController>();
  // final SurveyCassavaServices surveyCassavaServices = Get.find<SurveyCassavaServices>();
  final SurveyCassavaServices surveyCassavaServices =
      Get.put(SurveyCassavaServices());
  final RxBool isLoading = false.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.waveGreenColor,
        title: Text(
          "lists_surveys_online".tr,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
      body: Obx(() {
        // 👇 On filtre la liste avant l'affichage
        final List<SurveyModel> isSyncedSurveys = surveyController.surveys
            .where((survey) => survey.isSynced == true)
            .toList();
        if (isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (isSyncedSurveys.isEmpty) {
          return Center(child: Text("one_surveys".tr));
        }
        return ListView.builder(
          itemCount: isSyncedSurveys.length,
          itemBuilder: (context, index) {
            final SurveyModel survey = isSyncedSurveys[index];

            return Card(
              key: ValueKey(survey.id),
              margin: EdgeInsets.all(10),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              elevation: 5,
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      survey.fnController ?? "Sans titre",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(
                      survey.lfssController ?? "Sans titre",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text(survey.formattedDatePage1 ?? "Pas de description"),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment
                          .spaceBetween, // Espacement entre les widgets
                      children: [
                        // Partie Start (Gauche)
                        Row(
                          children: [],
                        ),

                        // Partie End (Droite)
                        Row(
                          children: [
                            IconButton(
                                icon: Icon(Icons.remove_red_eye_outlined,
                                    color: Colors.blue),
                                onPressed: () {
                                  Get.toNamed('/single-view-gestion-surveys',
                                      arguments: {"edit_survey_id": survey.id});
                                }),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () {
                                if (survey.id != null) {
                                  _confirmDelete(context, survey.id!);
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }

  // Boîte de confirmation pour la suppression
  void _confirmDelete(BuildContext context, int id) {
    Get.defaultDialog(
      title: "Supprimer",
      middleText:
          "Nous précisons que la suppression est uniquement que sur l'appareil pas en ligne.",
      textConfirm: "Oui",
      textCancel: "Non",
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () async {
        // Affiche un loading pendant l'exécution
        Get.back(); // Ferme le dialog de confirmation

        Get.dialog(
          Center(child: CircularProgressIndicator()),
          barrierDismissible: false,
        );

        try {
          final SurveyController surveyController = Get.find();
          await surveyController.deleteSurvey(id);

          // Recharge les surveys après suppression
          await surveyController.fetchedSurveys();

          Get.back(); // Ferme le loader
          Get.snackbar(
            "Succès",
            "Survey supprimé avec succès !",
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } catch (e) {
          Get.back(); // Ferme le loader même en cas d'erreur
          Get.snackbar(
            "Erreur",
            "La suppression a échoué.",
            backgroundColor: Colors.red,
            colorText: Colors.white,
          );
        }
      },
    );
  }
}

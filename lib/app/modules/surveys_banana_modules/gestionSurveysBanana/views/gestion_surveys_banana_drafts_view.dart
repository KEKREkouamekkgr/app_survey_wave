import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/models/banana/survey_banana_model.dart';
import 'package:wave_center/app/services/survey_banana_service.dart';
import '../../addSurveysBanana/controllers/add_surveys_banana_controller.dart';
import '../controllers/gestion_surveys_banana_controller.dart';

class GestionSurveysBananaView extends GetView<GestionSurveysBananaController> {
  GestionSurveysBananaView({super.key});

  final AddSurveyControllerBanana addSurveyControllerBanana =
      Get.put(AddSurveyControllerBanana());
  // final addSurveyControllerBanana addSurveyControllerBanana = Get.find<addSurveyControllerBanana>();
  // final surveyBananaServices surveyBananaServices = Get.find<surveyBananaServices>();
  final SurveyBananaServices surveyBananaServices =
      Get.put(SurveyBananaServices());
  final RxBool isLoading = false.obs;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Text("lists_surveys_drafts".tr),
        actions: [
          IconButton(
            icon: Icon(Icons.cloud_upload, color: Colors.white),
            onPressed: () async {
              await _confirmSendAll();
            },
          ),
        ],
      ),
      body: Obx(() {
        // 👇 On filtre la liste avant l'affichage
        final List<SurveyBananaModel> isSyncedSurveys =
            addSurveyControllerBanana.surveys
                .where((survey) => survey.isSynced == false)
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
            final SurveyBananaModel survey = isSyncedSurveys[index];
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
                          children: [
                            IconButton(
                              icon: Icon(Icons.send_and_archive,
                                  color: AppColors.waveGreenColor),
                              onPressed: () async {
                                if (survey.id != null) {
                                  // Affiche le loader personnalisé
                                  Get.dialog(
                                    Dialog(
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(20),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            CircularProgressIndicator(
                                              color: AppColors.waveGreenColor,
                                            ),
                                            SizedBox(height: 20),
                                            Text(
                                              "Envoi en cours...",
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: AppColors.waveGreenColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    barrierDismissible: false,
                                  );

                                  try {
                                    await surveyBananaServices
                                        .submitSingleSurvey(survey.id!);
                                    await addSurveyControllerBanana
                                        .fetchedSurveys();
                                    Get.back(); // Ferme le loader

                                    Get.snackbar(
                                      "Succès",
                                      "Survey envoyé avec succès !",
                                      backgroundColor: Colors.green,
                                      colorText: Colors.white,
                                    );
                                  } catch (e) {
                                    Get.back(); // Ferme le loader
                                    Get.snackbar(
                                      "Erreur",
                                      "L'envoi a échoué",
                                      backgroundColor: Colors.red,
                                      colorText: Colors.white,
                                    );
                                  }
                                }
                              },
                            )
                          ],
                        ),

                        // Partie End (Droite)
                        Row(
                          children: [
                            IconButton(
                                icon: Icon(Icons.remove_red_eye_outlined,
                                    color: Colors.blue),
                                onPressed: () {
                                  Get.toNamed(
                                      '/single-view-gestion-surveys-banana',
                                      arguments: {"edit_survey_id": survey.id});
                                }),
                            IconButton(
                              icon: Icon(Icons.edit, color: Colors.yellow),
                              onPressed: () {
                                Get.toNamed('/edit-surveys-banana',
                                    arguments: {"edit_survey_id": survey.id});
                              },
                            ),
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
      floatingActionButton: Obx(() {
        final List<SurveyBananaModel> isSyncedSurveys =
            addSurveyControllerBanana.surveys
                .where((survey) => survey.isSynced == false)
                .toList();

        return Visibility(
          visible: isSyncedSurveys.isNotEmpty,
          child: FloatingActionButton.extended(
            backgroundColor: AppColors.waveGreenColor,
            icon: Icon(Icons.cloud_upload),
            label: Text('Envoyer tout'),
            onPressed: () async {
              await _confirmSendAll();
            },
          ),
        );
      }),
    );
  }

  Future<void> _confirmSendAll() async {
    Get.defaultDialog(
      title: "Confirmer l'envoi",
      middleText: "Voulez-vous vraiment envoyer tous les surveys en ligne ?",
      textConfirm: "Oui",
      textCancel: "Non",
      confirmTextColor: Colors.white,
      buttonColor: AppColors.waveGreenColor,
      onConfirm: () async {
        Get.back(); // Fermer le dialogue
        isLoading.value = true;

        await surveyBananaServices.submitAllSurveys();

        // Rafraîchir la liste après envoi
        await addSurveyControllerBanana.fetchedSurveys();

        isLoading.value = false;

        Get.snackbar(
          "Succès",
          "Surveys envoyés avec succès !",
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      },
    );
  }

  // Boîte de confirmation pour la suppression
  void _confirmDelete(BuildContext context, int id) {
    Get.defaultDialog(
      title: "Supprimer",
      middleText: "Voulez-vous vraiment supprimer ce survey ?",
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
          final AddSurveyControllerBanana addSurveyControllerBanana =
              Get.find();
          await addSurveyControllerBanana.deleteSurvey(id);

          // Recharge les surveys après suppression
          await addSurveyControllerBanana.fetchedSurveys();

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

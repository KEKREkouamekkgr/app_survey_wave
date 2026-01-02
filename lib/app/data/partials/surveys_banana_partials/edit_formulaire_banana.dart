import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:wave_center/app/modules/surveys_cassava_modules/editSurveysCassava/controllers/edit_survey_controller.dart';

import '../../models/banana/survey_banana_model.dart';

class EditViewSurveyBananaPagination extends StatelessWidget {
  final SurveyBananaModel editCurrentSurvey;
  EditViewSurveyBananaPagination({super.key, required this.editCurrentSurvey});
  final EditSurveyController editSurveyController =
      Get.put(EditSurveyController());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: editSurveyController.pageController,
                onPageChanged: (index) {
                  editSurveyController.currentPage.value = index;
                },
                children: [
                  //Page 1

                  // Page 2
                ],
              ),
            ),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (editSurveyController.currentPage.value > 0)
                    ElevatedButton(
                      onPressed: editSurveyController.previousPage,
                      child: Text("previous".tr),
                    ),
                  if (editSurveyController.currentPage.value <
                      editSurveyController.pageTotal.value)
                    ElevatedButton(
                      onPressed: editSurveyController.nextPage,
                      child: Text("next".tr),
                    ),
                  if (editSurveyController.currentPage.value ==
                      editSurveyController.pageTotal.value)
                    ElevatedButton(
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          // Valider le formulaire
                          editSurveyController.editSubmitForm();
                          // surveyController.editSubmitForm;
                        }
                      },
                      child: Text("send".tr),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

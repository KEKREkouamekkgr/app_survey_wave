import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../modules/surveys_banana_modules/editSurveysBanana/controllers/edit_gestion_surveys_banana_controller.dart';
import '../../models/banana/survey_banana_model.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_general_information_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant01_survey_widget.dart';

class EditViewSurveyBananaPagination extends StatelessWidget {
  final SurveyBananaModel editCurrentSurvey;
  EditViewSurveyBananaPagination({super.key, required this.editCurrentSurvey});
  final EditGestionSurveysBananaController editSurveyController =
      Get.put(EditGestionSurveysBananaController());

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
                  EditGeneralInformationWidgetBanana(),
                  // Page 2
                  EditPlant01SurveyBananaWidget(),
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

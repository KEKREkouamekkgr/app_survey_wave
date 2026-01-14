import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../modules/surveys_banana_modules/editSurveysBanana/controllers/edit_gestion_surveys_banana_controller.dart';
import '../../models/banana/survey_banana_model.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_general_information_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant01_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant02_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant03_survey_banana_widget .dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant04_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant05_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant06_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant07_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant08_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant09_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant10_survey_banana_widget.dart';

class EditViewSurveyBananaPagination extends StatefulWidget {
  final SurveyBananaModel editCurrentSurvey;
  EditViewSurveyBananaPagination({super.key, required this.editCurrentSurvey});

  @override
  State<EditViewSurveyBananaPagination> createState() =>
      _EditViewSurveyBananaPaginationState();
}

class _EditViewSurveyBananaPaginationState
    extends State<EditViewSurveyBananaPagination> {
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
                  // Page 3
                  EditPlant02SurveyBananaWidget(),
                  // Page 4
                  EditPlant03SurveyBananaWidget(),
                  // Page 5
                  EditPlant04SurveyBananaWidget(),
                  // Page 6
                  EditPlant05SurveyBananaWidget(),
                  // Page 7
                  EditPlant06SurveyBananaWidget(),
                  // Page 8
                  EditPlant07SurveyBananaWidget(),
                  // Page 9
                  EditPlant08SurveyBananaWidget(),
                  // Page 10
                  EditPlant09SurveyBananaWidget(),
                  // Page 11
                  EditPlant10SurveyBananaWidget(),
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

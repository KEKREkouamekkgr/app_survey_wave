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
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant11_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant12_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant13_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant14_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant15_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant16_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant17_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant18_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant19_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant20_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant21_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant22_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant23_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant24_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant25_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant26_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant27_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant28_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant29_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_edit_banana/edit_plant30_survey_banana_widget.dart';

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
      Get.put(EditGestionSurveysBananaController(), permanent: true);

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
                  // Page 12
                  EditPlant11SurveyBananaWidget(),
                  // Page 13
                  EditPlant12SurveyBananaWidget(),
                  // Page 14
                  EditPlant13SurveyBananaWidget(),
                  // Page 15
                  EditPlant14SurveyBananaWidget(),
                  // Page 16
                  EditPlant15SurveyBananaWidget(),
                  // Page 17
                  EditPlant16SurveyBananaWidget(),
                  // Page 18
                  EditPlant17SurveyBananaWidget(),
                  // Page 19
                  EditPlant18SurveyBananaWidget(),
                  // Page 20
                  EditPlant19SurveyBananaWidget(),
                  // Page 21
                  EditPlant20SurveyBananaWidget(),
                  // Page 22
                  EditPlant21SurveyBananaWidget(),
                  // Page 23
                  EditPlant22SurveyBananaWidget(),
                  // Page 24
                  EditPlant23SurveyBananaWidget(),
                  // Page 25
                  EditPlant24SurveyBananaWidget(),
                  // Page 26
                  EditPlant25SurveyBananaWidget(),
                  // Page 27
                  EditPlant26SurveyBananaWidget(),
                  // Page 28
                  EditPlant27SurveyBananaWidget(),
                  // Page 29
                  EditPlant28SurveyBananaWidget(),
                  // Page 30
                  EditPlant29SurveyBananaWidget(),
                  // Page 31
                  EditPlant30SurveyBananaWidget(),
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

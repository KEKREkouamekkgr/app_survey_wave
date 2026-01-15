import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/models/cassava/survey_cassava_model.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_general_information_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant01_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant02_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant03_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant04_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant05_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant06_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant07_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant08_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant09_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant10_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant11_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant12_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant13_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant14_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant15_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant16_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant17_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant18_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant19_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant20_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant21_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant22_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant23_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant24_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant25_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant26_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant27_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant28_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant29_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_edit_cassava/edit_plant30_survey_guinee_widget.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/editSurveysCassava/controllers/edit_survey_controller.dart';

class EditSurveyPagination extends StatefulWidget {
  final SurveyModel editCurrentSurvey;
  EditSurveyPagination({super.key, required this.editCurrentSurvey});

  @override
  State<EditSurveyPagination> createState() => _EditSurveyPaginationState();
}

class _EditSurveyPaginationState extends State<EditSurveyPagination> {
  final EditSurveyController editSurveyController =
      Get.put(EditSurveyController(), permanent: true);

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
                  EditGeneralInformationWidget(),

                  // Page 2
                  EditPlant01SurveyGuineeWidget(),

                  // Page 3
                  EditPlant02SurveyGuineeWidget(),

                  // Page 4
                  EditPlant03SurveyGuineeWidget(),

                  // Page 5
                  EditPlant04SurveyGuineeWidget(),

                  // Page 6
                  EditPlant05SurveyGuineeWidget(),

                  // Page 7
                  EditPlant06SurveyGuineeWidget(),

                  // Page 8
                  EditPlant07SurveyGuineeWidget(),

                  // Page 9
                  EditPlant08SurveyGuineeWidget(),

                  // Page 10
                  EditPlant09SurveyGuineeWidget(),

                  // Page 11
                  EditPlant10SurveyGuineeWidget(),

                  // Page 12
                  EditPlant11SurveyGuineeWidget(),

                  // Page 13
                  EditPlant12SurveyGuineeWidget(),

                  // Page 14
                  EditPlant13SurveyGuineeWidget(),

                  // Page 15
                  EditPlant14SurveyGuineeWidget(),

                  // Page 16
                  EditPlant15SurveyGuineeWidget(),

                  // Page 17
                  EditPlant16SurveyGuineeWidget(),

                  // Page 18
                  EditPlant17SurveyGuineeWidget(),

                  // Page 19
                  EditPlant18SurveyGuineeWidget(),

                  // Page 20
                  EditPlant19SurveyGuineeWidget(),

                  // Page 21
                  EditPlant20SurveyGuineeWidget(),

                  // Page 22
                  EditPlant21SurveyGuineeWidget(),

                  // Page 23
                  EditPlant22SurveyGuineeWidget(),

                  // Page 24
                  EditPlant23SurveyGuineeWidget(),

                  // Page 25
                  EditPlant24SurveyGuineeWidget(),

                  // Page 26
                  EditPlant25SurveyGuineeWidget(),

                  // Page 27
                  EditPlant26SurveyGuineeWidget(),

                  // Page 28
                  EditPlant27SurveyGuineeWidget(),

                  // Page 29
                  EditPlant28SurveyGuineeWidget(),

                  // Page 30
                  EditPlant29SurveyGuineeWidget(),

                  // Page 31
                  EditPlant30SurveyGuineeWidget(),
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

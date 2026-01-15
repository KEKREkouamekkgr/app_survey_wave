import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/general_information_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant01_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant02_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant03_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant04_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant05_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant06_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant07_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant08_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant09_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant10_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant11_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant12_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant13_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant14_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant15_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant16_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant17_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant18_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant19_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant20_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant21_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant22_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant23_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant24_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant25_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant26_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant27_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant28_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant29_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_cassava/plant30_survey_guinee_widget.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/addSurveysCassava/controllers/survey_controller.dart';

class SurveyPagination extends StatefulWidget {
  @override
  State<SurveyPagination> createState() => _SurveyPaginationState();
}

class _SurveyPaginationState extends State<SurveyPagination> {
  final SurveyController surveyController =
      Get.put(SurveyController(), permanent: true);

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
                controller: surveyController.pageController,
                onPageChanged: (index) {
                  surveyController.currentPage.value = index;
                },
                children: [
                  //Page 1
                  GeneralInformationWidget(),

                  // Page 2
                  Plant01SurveyGuineeWidget(),

                  // Page 3
                  Plant02SurveyGuineeWidget(),

                  // Page 4
                  Plant03SurveyGuineeWidget(),

                  // Page 5
                  Plant04SurveyGuineeWidget(),

                  // Page 6
                  Plant05SurveyGuineeWidget(),

                  // Page 7
                  Plant06SurveyGuineeWidget(),

                  // Page 8
                  Plant07SurveyGuineeWidget(),

                  // Page 9
                  Plant08SurveyGuineeWidget(),

                  // Page 10
                  Plant09SurveyGuineeWidget(),

                  // Page 11
                  Plant10SurveyGuineeWidget(),

                  // Page 12
                  Plant11SurveyGuineeWidget(),

                  // Page 13
                  Plant12SurveyGuineeWidget(),

                  // Page 14
                  Plant13SurveyGuineeWidget(),

                  // Page 15
                  Plant14SurveyGuineeWidget(),

                  // Page 16
                  Plant15SurveyGuineeWidget(),

                  // Page 17
                  Plant16SurveyGuineeWidget(),

                  // Page 18
                  Plant17SurveyGuineeWidget(),

                  // Page 19
                  Plant18SurveyGuineeWidget(),

                  // Page 20
                  Plant19SurveyGuineeWidget(),

                  // Page 21
                  Plant20SurveyGuineeWidget(),

                  // Page 22
                  Plant21SurveyGuineeWidget(),

                  // Page 23
                  Plant22SurveyGuineeWidget(),

                  // Page 24
                  Plant23SurveyGuineeWidget(),

                  // Page 25
                  Plant24SurveyGuineeWidget(),

                  // Page 26
                  Plant25SurveyGuineeWidget(),

                  // Page 27
                  Plant26SurveyGuineeWidget(),

                  // Page 28
                  Plant27SurveyGuineeWidget(),

                  // Page 29
                  Plant28SurveyGuineeWidget(),

                  // Page 30
                  Plant29SurveyGuineeWidget(),

                  // Page 31
                  Plant30SurveyGuineeWidget(),
                ],
              ),
            ),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (surveyController.currentPage.value > 0)
                    ElevatedButton(
                      onPressed: surveyController.previousPage,
                      child: Text("previous".tr),
                    ),
                  if (surveyController.currentPage.value <
                      surveyController.pageTotal.value)
                    ElevatedButton(
                      onPressed: surveyController.nextPage,
                      child: Text("next".tr),
                    ),
                  if (surveyController.currentPage.value ==
                      surveyController.pageTotal.value)
                    Obx(() => ElevatedButton(
                          onPressed: surveyController.isSubmitting.value
                              ? null
                              : () async {
                                  if (formKey.currentState!.validate()) {
                                    surveyController.isSubmitting.value = true;
                                    await surveyController.submitForm();
                                    surveyController.isSubmitting.value = false;
                                  }
                                },
                          child: surveyController.isSubmitting.value
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text("send".tr),
                        ))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

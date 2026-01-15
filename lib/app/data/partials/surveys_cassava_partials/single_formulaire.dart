import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/models/cassava/survey_cassava_model.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_general_information_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant01_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant02_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant03_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant04_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant05_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant06_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant07_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant08_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant09_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant10_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant11_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant12_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant13_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant14_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant15_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant16_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant17_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant18_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant19_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant20_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant21_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant22_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant23_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant24_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant25_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant26_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant27_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant28_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant29_survey_guinee_widget.dart';
import 'package:wave_center/app/data/widgets/surveys_cassava_widgets/survey_single_cassava/single_plant30_survey_guinee_widget.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/singleViewGestionSurveysCassava/controllers/single_view_survey_controller.dart';

class SingleViewSurveyPagination extends StatefulWidget {
  final SurveyModel singleViewCurrentSurvey;
  SingleViewSurveyPagination(
      {super.key, required this.singleViewCurrentSurvey});

  @override
  State<SingleViewSurveyPagination> createState() =>
      _SingleViewSurveyPaginationState();
}

class _SingleViewSurveyPaginationState
    extends State<SingleViewSurveyPagination> {
  final SingleViewGestionSurveyController singleViewSurveyController =
      Get.put(SingleViewGestionSurveyController(), permanent: true);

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
                controller: singleViewSurveyController.pageController,
                onPageChanged: (index) {
                  singleViewSurveyController.currentPage.value = index;
                },
                children: [
                  //Page 1
                  SingleGeneralInformationWidget(),

                  // Page 2
                  SinglePlant01SurveyGuineeWidget(),

                  // Page 3
                  SinglePlant02SurveyGuineeWidget(),

                  // Page 4
                  SinglePlant03SurveyGuineeWidget(),

                  // Page 5
                  SinglePlant04SurveyGuineeWidget(),

                  // Page 6
                  SinglePlant05SurveyGuineeWidget(),

                  // Page 7
                  SinglePlant06SurveyGuineeWidget(),

                  // Page 8
                  SinglePlant07SurveyGuineeWidget(),

                  // Page 9
                  SinglePlant08SurveyGuineeWidget(),

                  // Page 10
                  SinglePlant09SurveyGuineeWidget(),

                  // Page 11
                  SinglePlant10SurveyGuineeWidget(),

                  // Page 12
                  SinglePlant11SurveyGuineeWidget(),

                  // Page 13
                  SinglePlant12SurveyGuineeWidget(),

                  // Page 14
                  SinglePlant13SurveyGuineeWidget(),

                  // Page 15
                  SinglePlant14SurveyGuineeWidget(),

                  // Page 16
                  SinglePlant15SurveyGuineeWidget(),

                  // Page 17
                  SinglePlant16SurveyGuineeWidget(),

                  // Page 18
                  SinglePlant17SurveyGuineeWidget(),

                  // Page 19
                  SinglePlant18SurveyGuineeWidget(),

                  // Page 20
                  SinglePlant19SurveyGuineeWidget(),

                  // Page 21
                  SinglePlant20SurveyGuineeWidget(),

                  // Page 22
                  SinglePlant21SurveyGuineeWidget(),

                  // Page 23
                  SinglePlant22SurveyGuineeWidget(),

                  // Page 24
                  SinglePlant23SurveyGuineeWidget(),

                  // Page 25
                  SinglePlant24SurveyGuineeWidget(),

                  // Page 26
                  SinglePlant25SurveyGuineeWidget(),

                  // Page 27
                  SinglePlant26SurveyGuineeWidget(),

                  // Page 28
                  SinglePlant27SurveyGuineeWidget(),

                  // Page 29
                  SinglePlant28SurveyGuineeWidget(),

                  // Page 30
                  SinglePlant29SurveyGuineeWidget(),

                  // Page 31
                  SinglePlant30SurveyGuineeWidget(),
                ],
              ),
            ),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (singleViewSurveyController.currentPage.value > 0)
                    ElevatedButton(
                      onPressed: singleViewSurveyController.previousPage,
                      child: Text("previous".tr),
                    ),
                  if (singleViewSurveyController.currentPage.value <
                      singleViewSurveyController.pageTotal.value)
                    ElevatedButton(
                      onPressed: singleViewSurveyController.nextPage,
                      child: Text("next".tr),
                    ),
                  if (singleViewSurveyController.currentPage.value ==
                      singleViewSurveyController.pageTotal.value)
                    ElevatedButton(
                      onPressed: () {
                        Get.back();
                      },
                      child: Text("Retouner"),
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

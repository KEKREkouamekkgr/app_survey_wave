import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/survey_single_banana/single_plant01_survey_widget.dart';
import '../../../modules/surveys_banana_modules/singleViewGestionSurveysBanana/controllers/single_gestion_surveys_banana_controller.dart';
import '../../models/banana/survey_banana_model.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_general_information_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant02_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant03_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant04_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant05_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant06_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant07_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant08_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant09_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant10_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant11_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant12_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant13_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant14_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant15_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant16_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant17_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant18_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant19_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant20_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant21_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant22_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant23_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant24_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant25_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant26_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant27_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant28_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant29_survey_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_plant30_survey_widget.dart';

class SingleViewSurveyBananaPagination extends StatefulWidget {
  final SurveyBananaModel singleViewCurrentSurvey;
  SingleViewSurveyBananaPagination(
      {super.key, required this.singleViewCurrentSurvey});

  @override
  State<SingleViewSurveyBananaPagination> createState() =>
      _SingleViewSurveyBananaPaginationState();
}

class _SingleViewSurveyBananaPaginationState
    extends State<SingleViewSurveyBananaPagination> {
  @override
  Widget build(BuildContext context) {
    final SingleGestionSurveysBananaController
        singleViewSurveyBananaController =
        Get.put(SingleGestionSurveysBananaController(), permanent: true);
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: singleViewSurveyBananaController.pageController,
                onPageChanged: (index) {
                  singleViewSurveyBananaController.currentPage.value = index;
                },
                children: [
                  // Page 0
                  SingleGeneralInformationWidgetBanana(),
                  // Page 1
                  SinglePlant01SurveyBananaWidget(),
                  // Page 2
                  SinglePlant02SurveyBananaWidget(),
                  // Page 3
                  SinglePlant03SurveyBananaWidget(),
                  // Page 4
                  SinglePlant04SurveyBananaWidget(),
                  // Page 5
                  SinglePlant05SurveyBananaWidget(),
                  // Page 6
                  SinglePlant06SurveyBananaWidget(),
                  // Page 7
                  SinglePlant07SurveyBananaWidget(),
                  // Page 8
                  SinglePlant08SurveyBananaWidget(),
                  // Page 9
                  SinglePlant09SurveyBananaWidget(),
                  // Page 10
                  SinglePlant10SurveyBananaWidget(),
                  // Page 11
                  SinglePlant11SurveyBananaWidget(),
                  // Page 12
                  SinglePlant12SurveyBananaWidget(),
                  // Page 13
                  SinglePlant13SurveyBananaWidget(),
                  // Page 14
                  SinglePlant14SurveyBananaWidget(),
                  // Page 15
                  SinglePlant15SurveyBananaWidget(),
                  // Page 16
                  SinglePlant16SurveyBananaWidget(),
                  // Page 17
                  SinglePlant17SurveyBananaWidget(),
                  // Page 18
                  SinglePlant18SurveyBananaWidget(),
                  // Page 19
                  SinglePlant19SurveyBananaWidget(),
                  // Page 20
                  SinglePlant20SurveyBananaWidget(),
                  // Page 21
                  SinglePlant21SurveyBananaWidget(),
                  // Page 22
                  SinglePlant22SurveyBananaWidget(),
                  // Page 23
                  SinglePlant23SurveyBananaWidget(),
                  // Page 24
                  SinglePlant24SurveyBananaWidget(),
                  // Page 25
                  SinglePlant25SurveyBananaWidget(),
                  // Page 26
                  SinglePlant26SurveyBananaWidget(),
                  // Page 27
                  SinglePlant27SurveyBananaWidget(),
                  // Page 28
                  SinglePlant28SurveyBananaWidget(),
                  // Page 29
                  SinglePlant29SurveyBananaWidget(),
                  // Page 30
                  SinglePlant30SurveyBananaWidget(),
                ],
              ),
            ),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (singleViewSurveyBananaController.currentPage.value > 0)
                    ElevatedButton(
                      onPressed: singleViewSurveyBananaController.previousPage,
                      child: Text("previous".tr),
                    ),
                  if (singleViewSurveyBananaController.currentPage.value <
                      singleViewSurveyBananaController.pageTotal.value)
                    ElevatedButton(
                      onPressed: singleViewSurveyBananaController.nextPage,
                      child: Text("next".tr),
                    ),
                  if (singleViewSurveyBananaController.currentPage.value ==
                      singleViewSurveyBananaController.pageTotal.value)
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

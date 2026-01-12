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

class SingleViewSurveyBananaPagination extends StatelessWidget {
  final SurveyBananaModel singleViewCurrentSurvey;
  SingleViewSurveyBananaPagination(
      {super.key, required this.singleViewCurrentSurvey});

  @override
  Widget build(BuildContext context) {
    final SingleGestionSurveysBananaController
        singleViewSurveyBananaController =
        Get.find<SingleGestionSurveysBananaController>();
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

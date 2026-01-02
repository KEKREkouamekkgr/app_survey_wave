import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/survey_single_banana/single_plant01_survey_widget.dart';
import '../../../modules/surveys_banana_modules/singleViewGestionSurveysBanana/controllers/single_gestion_surveys_banana_controller.dart';
import '../../models/banana/survey_banana_model.dart';
import '../../widgets/surveys_banana_widgets/survey_single_banana/single_general_information_widget.dart';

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
                  //Page 1
                  SingleGeneralInformationWidgetBanana(),
                  // Page 2
                  SinglePlant01SurveyBananaWidget(),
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

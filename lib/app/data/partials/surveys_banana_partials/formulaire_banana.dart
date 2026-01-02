import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/survey_banana/plant01_survey_banana_widget.dart';
import '../../../modules/surveys_banana_modules/addSurveysBanana/controllers/surveys_banana_controller.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/general_information_banana_widget.dart';

class SurveyPaginationBanana extends StatelessWidget {
  final SurveyControllerBanana surveyControllerBanana =
      Get.put(SurveyControllerBanana());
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
                controller: surveyControllerBanana.pageController,
                onPageChanged: (index) {
                  surveyControllerBanana.currentPage.value = index;
                },
                children: [
                  //Page 1
                  GeneralInformationWidgetBanana(),
                  Plant01SurveyBananaWidget(),
                ],
              ),
            ),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (surveyControllerBanana.currentPage.value > 0)
                    ElevatedButton(
                      onPressed: surveyControllerBanana.previousPage,
                      child: Text("previous".tr),
                    ),
                  if (surveyControllerBanana.currentPage.value <
                      surveyControllerBanana.pageTotal.value)
                    ElevatedButton(
                      onPressed: surveyControllerBanana.nextPage,
                      child: Text("next".tr),
                    ),
                  if (surveyControllerBanana.currentPage.value ==
                      surveyControllerBanana.pageTotal.value)
                    Obx(() => ElevatedButton(
                          onPressed: surveyControllerBanana.isSubmitting.value
                              ? null
                              : () async {
                                  if (formKey.currentState!.validate()) {
                                    surveyControllerBanana.isSubmitting.value =
                                        true;
                                    await surveyControllerBanana.submitForm();
                                    surveyControllerBanana.isSubmitting.value =
                                        false;
                                  }
                                },
                          child: surveyControllerBanana.isSubmitting.value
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

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/survey_banana/plant01_survey_banana_widget.dart';
import '../../../modules/surveys_banana_modules/addSurveysBanana/controllers/add_surveys_banana_controller.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/general_information_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant02_survey_banna_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant03_survey_banana_widget .dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant04_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant05_survey_banana_widget.dart';

class SurveyPaginationBanana extends StatelessWidget {
  final AddSurveyControllerBanana addSurveyControllerBanana =
      Get.put(AddSurveyControllerBanana());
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
                controller: addSurveyControllerBanana.pageController,
                onPageChanged: (index) {
                  addSurveyControllerBanana.currentPage.value = index;
                },
                children: [
                  //Page 1
                  GeneralInformationWidgetBanana(),
                  Plant01SurveyBananaWidget(),
                  Plant02SurveyBananaWidget(),
                  Plant03SurveyBananaWidget(),
                  Plant04SurveyBananaWidget(),
                  Plant05SurveyBananaWidget(),
                ],
              ),
            ),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (addSurveyControllerBanana.currentPage.value > 0)
                    ElevatedButton(
                      onPressed: addSurveyControllerBanana.previousPage,
                      child: Text("previous".tr),
                    ),
                  if (addSurveyControllerBanana.currentPage.value <
                      addSurveyControllerBanana.pageTotal.value)
                    ElevatedButton(
                      onPressed: addSurveyControllerBanana.nextPage,
                      child: Text("next".tr),
                    ),
                  if (addSurveyControllerBanana.currentPage.value ==
                      addSurveyControllerBanana.pageTotal.value)
                    Obx(() => ElevatedButton(
                          onPressed:
                              addSurveyControllerBanana.isSubmitting.value
                                  ? null
                                  : () async {
                                      if (formKey.currentState!.validate()) {
                                        addSurveyControllerBanana
                                            .isSubmitting.value = true;
                                        await addSurveyControllerBanana
                                            .submitForm();
                                        addSurveyControllerBanana
                                            .isSubmitting.value = false;
                                      }
                                    },
                          child: addSurveyControllerBanana.isSubmitting.value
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

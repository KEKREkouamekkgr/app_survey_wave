import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/widgets/surveys_banana_widgets/survey_banana/plant01_survey_banana_widget.dart';
import '../../../modules/surveys_banana_modules/addSurveysBanana/controllers/add_surveys_banana_controller.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/general_information_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant02_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant03_survey_banana_widget .dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant04_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant05_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant06_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant07_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant08_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant09_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant10_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant11_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant12_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant13_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant14_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant15_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant16_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant17_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant18_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant19_survey_banana_widget.dart';
import '../../widgets/surveys_banana_widgets/survey_banana/plant20_survey_banana_widget.dart';

class SurveyPaginationBanana extends StatelessWidget {
  final AddSurveyControllerBanana addSurveyControllerBanana =
      Get.put(AddSurveyControllerBanana());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: addSurveyControllerBanana.pageController,
              onPageChanged: (index) {
                addSurveyControllerBanana.currentPage.value = index;
              },
              children: [
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[0],
                  child: GeneralInformationWidgetBanana(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[1],
                  child: Plant01SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[2],
                  child: Plant02SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[3],
                  child: Plant03SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[4],
                  child: Plant04SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[5],
                  child: Plant05SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[6],
                  child: Plant06SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[7],
                  child: Plant07SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[8],
                  child: Plant08SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[9],
                  child: Plant09SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[10],
                  child: Plant10SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[11],
                  child: Plant11SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[12],
                  child: Plant12SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[13],
                  child: Plant13SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[14],
                  child: Plant14SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[15],
                  child: Plant15SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[16],
                  child: Plant16SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[17],
                  child: Plant17SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[18],
                  child: Plant18SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[19],
                  child: Plant19SurveyBananaWidget(),
                ),
                Form(
                  key: addSurveyControllerBanana.pageFormKeys[20],
                  child: Plant20SurveyBananaWidget(),
                ),
              ],
            ),
          ),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // ⬅️ PREVIOUS
                if (addSurveyControllerBanana.currentPage.value > 0)
                  ElevatedButton(
                    onPressed: addSurveyControllerBanana.previousPage,
                    child: Text("previous".tr),
                  ),

                // ➡️ NEXT ou SUBMIT
                ElevatedButton(
                  onPressed: () {
                    final index = addSurveyControllerBanana.currentPage.value;

                    final isValid = addSurveyControllerBanana
                            .pageFormKeys[index].currentState
                            ?.validate() ??
                        true;

                    if (!isValid) {
                      Get.snackbar(
                        'Erreur',
                        'Veuillez corriger les champs obligatoires',
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );
                      return;
                    }

                    // 🔚 DERNIÈRE PAGE → SUBMIT
                    if (index == addSurveyControllerBanana.pageTotal.value) {
                      addSurveyControllerBanana.submitForm();
                    }
                    // ➡️ PAGE SUIVANTE
                    else {
                      addSurveyControllerBanana.nextPage();
                    }
                  },
                  child: Text(
                    addSurveyControllerBanana.currentPage.value ==
                            addSurveyControllerBanana.pageTotal.value
                        ? "send".tr
                        : "next".tr,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

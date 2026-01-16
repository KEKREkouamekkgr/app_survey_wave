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
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: editSurveyController.pageController,
              onPageChanged: (index) {
                editSurveyController.currentPage.value = index;
              },
              children: [
                //Page 1
                Form(
                    key: editSurveyController.pageFormKeys[0],
                    child: EditGeneralInformationWidgetBanana()),

                // Page 2
                Form(
                    key: editSurveyController.pageFormKeys[1],
                    child: EditPlant01SurveyBananaWidget()),
                // Page 3
                Form(
                    key: editSurveyController.pageFormKeys[2],
                    child: EditPlant02SurveyBananaWidget()),
                // Page 4
                Form(
                    key: editSurveyController.pageFormKeys[3],
                    child: EditPlant03SurveyBananaWidget()),
                // Page 5
                Form(
                    key: editSurveyController.pageFormKeys[4],
                    child: EditPlant04SurveyBananaWidget()),
                // Page 6
                Form(
                    key: editSurveyController.pageFormKeys[5],
                    child: EditPlant05SurveyBananaWidget()),
                // Page 7
                Form(
                    key: editSurveyController.pageFormKeys[6],
                    child: EditPlant06SurveyBananaWidget()),
                // Page 8
                Form(
                    key: editSurveyController.pageFormKeys[7],
                    child: EditPlant07SurveyBananaWidget()),
                // Page 9
                Form(
                    key: editSurveyController.pageFormKeys[8],
                    child: EditPlant08SurveyBananaWidget()),
                // Page 10
                Form(
                    key: editSurveyController.pageFormKeys[9],
                    child: EditPlant09SurveyBananaWidget()),
                // Page 11
                Form(
                    key: editSurveyController.pageFormKeys[10],
                    child: EditPlant10SurveyBananaWidget()),
                // Page 12
                Form(
                    key: editSurveyController.pageFormKeys[11],
                    child: EditPlant11SurveyBananaWidget()),
                // Page 13
                Form(
                    key: editSurveyController.pageFormKeys[12],
                    child: EditPlant12SurveyBananaWidget()),
                // Page 14
                Form(
                    key: editSurveyController.pageFormKeys[13],
                    child: EditPlant13SurveyBananaWidget()),

                // Page 15
                Form(
                    key: editSurveyController.pageFormKeys[14],
                    child: EditPlant14SurveyBananaWidget()),
                // Page 16
                Form(
                    key: editSurveyController.pageFormKeys[15],
                    child: EditPlant15SurveyBananaWidget()),
                // Page 17
                Form(
                    key: editSurveyController.pageFormKeys[16],
                    child: EditPlant16SurveyBananaWidget()),
                // Page 18
                Form(
                    key: editSurveyController.pageFormKeys[17],
                    child: EditPlant17SurveyBananaWidget()),
                // Page 19
                Form(
                    key: editSurveyController.pageFormKeys[18],
                    child: EditPlant18SurveyBananaWidget()),
                // Page 20
                Form(
                    key: editSurveyController.pageFormKeys[19],
                    child: EditPlant19SurveyBananaWidget()),
                // Page 21
                Form(
                    key: editSurveyController.pageFormKeys[20],
                    child: EditPlant20SurveyBananaWidget()),
                // Page 22
                Form(
                    key: editSurveyController.pageFormKeys[21],
                    child: EditPlant21SurveyBananaWidget()),
                // Page 23
                Form(
                    key: editSurveyController.pageFormKeys[22],
                    child: EditPlant22SurveyBananaWidget()),
                // Page 24
                Form(
                    key: editSurveyController.pageFormKeys[23],
                    child: EditPlant23SurveyBananaWidget()),
                // Page 25
                Form(
                    key: editSurveyController.pageFormKeys[24],
                    child: EditPlant24SurveyBananaWidget()),
                // Page 26
                Form(
                    key: editSurveyController.pageFormKeys[25],
                    child: EditPlant25SurveyBananaWidget()),
                // Page 27
                Form(
                    key: editSurveyController.pageFormKeys[26],
                    child: EditPlant26SurveyBananaWidget()),
                // Page 28
                Form(
                    key: editSurveyController.pageFormKeys[27],
                    child: EditPlant27SurveyBananaWidget()),
                // Page 29
                Form(
                    key: editSurveyController.pageFormKeys[28],
                    child: EditPlant28SurveyBananaWidget()),
                // Page 30
                Form(
                    key: editSurveyController.pageFormKeys[29],
                    child: EditPlant29SurveyBananaWidget()),
                // Page 31
                Form(
                    key: editSurveyController.pageFormKeys[30],
                    child: EditPlant30SurveyBananaWidget()),
              ],
            ),
          ),
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // ⬅️ PREVIOUS
                if (editSurveyController.currentPage.value > 0)
                  ElevatedButton(
                    onPressed: editSurveyController.previousPage,
                    child: Text("previous".tr),
                  ),

                // ➡️ NEXT ou SEND
                ElevatedButton(
                  onPressed: () {
                    final index = editSurveyController.currentPage.value;

                    final isValid = editSurveyController
                            .pageFormKeys[index].currentState
                            ?.validate() ??
                        true;

                    // ❌ BLOQUER SI ERREUR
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
                    if (index == editSurveyController.pageTotal) {
                      editSurveyController.editSubmitForm();
                    }
                    // ➡️ PAGE SUIVANTE
                    else {
                      editSurveyController.nextPage();
                    }
                  },
                  child: Text(
                    editSurveyController.currentPage.value ==
                            editSurveyController.pageTotal
                        ? "send".tr
                        : "next".tr,
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

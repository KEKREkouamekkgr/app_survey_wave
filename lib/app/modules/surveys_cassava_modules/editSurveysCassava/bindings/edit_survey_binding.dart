import 'package:get/get.dart';

import '../controllers/edit_survey_controller.dart';

class EditSurveyBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditSurveyController>(
      () => EditSurveyController(),
    );
  }
}

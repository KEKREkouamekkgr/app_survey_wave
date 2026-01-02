import 'package:get/get.dart';

import '../controllers/edit_surveys_banana_controller.dart';

class EditSurveysBananaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditSurveysBananaController>(
      () => EditSurveysBananaController(),
    );
  }
}

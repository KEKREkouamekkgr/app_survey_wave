import 'package:get/get.dart';

import '../controllers/edit_gestion_surveys_banana_controller.dart';

class EditSurveysBananaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditGestionSurveysBananaController>(
      () => EditGestionSurveysBananaController(),
    );
  }
}

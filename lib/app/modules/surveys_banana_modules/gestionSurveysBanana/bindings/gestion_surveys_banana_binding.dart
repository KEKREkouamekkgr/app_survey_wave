import 'package:get/get.dart';

import '../controllers/gestion_surveys_banana_controller.dart';

class GestionSurveysBananaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GestionSurveysBananaController>(
      () => GestionSurveysBananaController(),
    );
  }
}

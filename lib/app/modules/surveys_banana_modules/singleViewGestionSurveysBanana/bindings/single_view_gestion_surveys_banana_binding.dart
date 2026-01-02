import 'package:get/get.dart';

import '../controllers/single_gestion_surveys_banana_controller.dart';

class SingleViewGestionSurveysBananaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SingleGestionSurveysBananaController>(
      () => SingleGestionSurveysBananaController(),
    );
  }
}

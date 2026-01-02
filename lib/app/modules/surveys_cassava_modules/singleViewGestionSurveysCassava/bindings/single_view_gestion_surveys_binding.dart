import 'package:get/get.dart';

import '../controllers/single_view_survey_controller.dart';

class SingleViewGestionSurveysBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SingleViewGestionSurveyController>(
      () => SingleViewGestionSurveyController(),
    );
  }
}

import 'package:get/get.dart';

import '../controllers/add_surveys_banana_controller.dart';

class AddSurveysBananaBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddSurveysBananaController>(
      () => AddSurveysBananaController(),
    );
  }
}

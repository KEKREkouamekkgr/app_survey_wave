import 'package:get/get.dart';

import '../controllers/gestion_surveys_controller.dart';

class GestionSurveysOnlineBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GestionSurveysController>(
      () => GestionSurveysController(),
    );
  }
}

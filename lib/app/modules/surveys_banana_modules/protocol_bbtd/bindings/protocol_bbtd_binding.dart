import 'package:get/get.dart';

import '../controllers/protocol_bbtd_controller.dart';

class ProtocolBbtdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProtocolBbtdController>(
      () => ProtocolBbtdController(),
    );
  }
}

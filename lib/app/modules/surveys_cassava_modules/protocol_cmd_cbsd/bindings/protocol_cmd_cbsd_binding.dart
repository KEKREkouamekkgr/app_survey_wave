import 'package:get/get.dart';

import '../controllers/protocol_cmd_cbsd_controller.dart';

class ProtocolCmdCbsdBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProtocolCmdCbsdController>(
      () => ProtocolCmdCbsdController(),
    );
  }
}

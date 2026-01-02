import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:wave_center/app/routes/app_pages.dart';

import '../controllers/protocol_cmd_cbsd_controller.dart';

class ProtocolCmdCbsdView extends GetView<ProtocolCmdCbsdController> {
  const ProtocolCmdCbsdView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 0.0),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Image.asset('assets/images/logo_wave.png'),
                SizedBox(height: 15),
                Text(
                  "protocole_cmd_cbsd".tr,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                SizedBox(height: 5),
                ElevatedButton.icon(
                  onPressed: () {
                    Get.toNamed(Routes.SURVEY);
                  },
                  icon: const Icon(Icons.edit_document),
                  label: Text(
                    "auf".tr,
                    style: TextStyle(fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 100),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
